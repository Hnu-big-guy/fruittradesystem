package com.js.fruit_trade_system.service.impl;

import com.js.fruit_trade_system.dto.PaymentDTO;
import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.*;
import com.js.fruit_trade_system.pojo.*;
import com.js.fruit_trade_system.service.PaymentService;
import com.js.fruit_trade_system.util.*;
import com.js.fruit_trade_system.vo.PaymentVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.js.fruit_trade_system.dto.PaymentDTO;
import com.js.fruit_trade_system.mapper.FruitMapper;
import com.js.fruit_trade_system.mapper.OrderItemMapper;
import com.js.fruit_trade_system.mapper.OrderMapper;
import com.js.fruit_trade_system.mapper.OrderStatusLogMapper;
import com.js.fruit_trade_system.mapper.PaymentMapper;
import com.js.fruit_trade_system.mapper.PaymentOrderMapper;
import com.js.fruit_trade_system.pojo.Order;
import com.js.fruit_trade_system.pojo.OrderItem;
import com.js.fruit_trade_system.pojo.OrderStatusLog;
import com.js.fruit_trade_system.pojo.Payment;
import com.js.fruit_trade_system.pojo.PaymentOrder;
import com.js.fruit_trade_system.service.PaymentService;
import com.js.fruit_trade_system.util.QRCodeUtil;
import com.js.fruit_trade_system.vo.PaymentVO;

import lombok.extern.slf4j.Slf4j;

import static com.js.fruit_trade_system.util.RedisConstants.*;

@Slf4j
@Service
public class PaymentServiceImpl implements PaymentService {

    @Autowired
    private PaymentMapper paymentMapper;

    @Autowired
    private PaymentOrderMapper paymentOrderMapper;

    @Autowired
    private OrderMapper orderMapper;

    @Autowired
    private OrderStatusLogMapper orderStatusLogMapper;

    @Autowired
    private OrderItemMapper orderItemMapper;

    @Autowired
    private FruitMapper fruitMapper;

    @Autowired
    private OrderDelayQueue orderDelayQueue;

    @Autowired
    private PaymentDelayQueue paymentDelayQueue;

    @Autowired
    private StringRedisTemplate redisTemplate;

    @Autowired
    private CacheClient cacheClient;

    /**
     * 创建支付（支持多订单合并支付） -- Redis设置锁防止重复点击创建
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public PaymentVO createPayment(PaymentDTO dto) {

        // 防重复提交：同一用户3秒内不能重复创建支付
        String lockKey = PAYMENT_LOCK_KEY + dto.getUserId();
        Boolean acquired = redisTemplate.opsForValue()
                .setIfAbsent(lockKey, "1", 3, TimeUnit.SECONDS);

        if (Boolean.FALSE.equals(acquired)) {
            throw new BusinessException("操作太频繁，请稍后再试");
        }

        try {
            List<String> orderNos = dto.getOrderNos();
            List<Order> orders = new ArrayList<>();
            BigDecimal totalAmount = BigDecimal.ZERO;

            // 1. 校验所有订单
            for (String orderNo : orderNos) {
                Order order = orderMapper.selectByOrderNo(orderNo);
                if (order == null) {
                    throw new BusinessException("订单不存在：" + orderNo);
                }
                if (!order.getCustomerId().equals(dto.getUserId())) {
                    throw new BusinessException("无权操作订单：" + orderNo);
                }
                if (order.getOrderStatus() != 1) {
                    throw new BusinessException("订单状态不允许支付：" + orderNo);
                }
                if (order.getPayStatus() == 1) {
                    throw new BusinessException("订单已支付：" + orderNo);
                }
                // 检查订单是否过期
                if (order.getExpireTime() != null && LocalDateTime.now().isAfter(order.getExpireTime())) {
                    throw new BusinessException("订单已过期：" + orderNo);
                }

                // 检查该订单是否已有待支付的支付记录
                PaymentOrder existPO = paymentOrderMapper.selectByOrderNo(orderNo);
                if (existPO != null) {
                    Payment existPayment = paymentMapper.selectById(existPO.getPaymentId());
                    if (existPayment != null && existPayment.getStatus() == 0) {
                        // 已有待支付记录，检查是否过期
                        if (LocalDateTime.now().isBefore(existPayment.getExpireTime())) {
                            // 未过期，返回已有的支付记录
                            return buildPaymentVO(existPayment);
                        } else {
                            // 已过期，取消旧支付记录
                            paymentMapper.cancelPayment(existPayment.getPaymentNo());
                            paymentOrderMapper.deleteByPaymentId(existPayment.getId());
                        }
                    }
                }

                totalAmount = totalAmount.add(order.getPayAmount());
                orders.add(order);
            }

            // 2. 创建支付记录
            Payment payment = new Payment();
            payment.setPaymentNo(generatePaymentNo());
            payment.setUserId(dto.getUserId());
            payment.setPayWay(dto.getPayWay());
            payment.setAmount(totalAmount);
            payment.setStatus(0); // 待支付
            payment.setExpireTime(LocalDateTime.now().plusMinutes(15));
            payment.setCreatedAt(LocalDateTime.now());
            payment.setUpdatedAt(LocalDateTime.now());

            paymentMapper.insert(payment);

            // 加入延迟队列
            paymentDelayQueue.addPaymentToDelayQueue(payment.getPaymentNo(), payment.getExpireTime());

            // 3. 创建支付-订单关联
            for (Order order : orders) {
                PaymentOrder po = new PaymentOrder();
                po.setPaymentId(payment.getId());
                po.setOrderId(order.getId());
                po.setOrderNo(order.getOrderNo());
                po.setAmount(order.getPayAmount());
                paymentOrderMapper.insert(po);
            }

            log.info("创建合并支付：{}，订单数：{}，总金额：{}",
                    payment.getPaymentNo(), orders.size(), totalAmount);

            return buildPaymentVO(payment);
        } finally {
            redisTemplate.delete(lockKey);
        }

    }

    /**
     * 查询支付状态
     */
    @Override
    public PaymentVO getPaymentStatus(String paymentNo) {
        PaymentVO paymentVO = cacheClient.queryWithPassThrough(
                PAYMENT_STATUS_KEY,
                paymentNo,
                PaymentVO.class,
                this::loadPaymentFromDB,
                5L,  // 缓存时间短一些，支付状态变化快
                TimeUnit.MINUTES
        );

        if (paymentVO == null) {
            throw new BusinessException("支付记录不存在");
        }

        // 重新计算剩余时间
        recalculateRemainingTime(paymentVO);
        return paymentVO;
    }

    /**
     *  从数据库加载支付记录
     */
    private PaymentVO loadPaymentFromDB(String paymentNo) {
        Payment payment = paymentMapper.selectByPaymentNo(paymentNo);
        if (payment == null) {
            return null;
        }
        return buildPaymentVO(payment);
    }

    /**
     * 重新计算剩余时间
     */
    private void recalculateRemainingTime(PaymentVO vo) {
        if (vo.getStatus() == 0 && vo.getExpireTime() != null) {
            LocalDateTime now = LocalDateTime.now();
            if (now.isBefore(vo.getExpireTime())) {
                vo.setRemainingSeconds(Duration.between(now, vo.getExpireTime()).getSeconds());
                vo.setExpired(false);
            } else {
                vo.setRemainingSeconds(0L);
                vo.setExpired(true);
            }
        }
    }

    /**
     * 刪除支付记录缓存
     */
    private void invalidatePaymentCache(String paymentNo) {
        redisTemplate.delete(PAYMENT_STATUS_KEY + paymentNo);
    }

    /**
     * 模拟支付回调（支付成功）
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void mockPayCallback(String paymentNo) {
        Payment payment = paymentMapper.selectByPaymentNo(paymentNo);
        if (payment == null) {
            throw new BusinessException("支付记录不存在");
        }

        if (payment.getStatus() == 1) {
            throw new BusinessException("该支付已完成");
        }

        if (LocalDateTime.now().isAfter(payment.getExpireTime())) {
            throw new BusinessException("支付已过期");
        }

        // 更新支付状态
        String thirdPartyNo = "MOCK" + System.currentTimeMillis();
        paymentMapper.updatePaymentStatus(
                paymentNo,
                1,
                thirdPartyNo,
                LocalDateTime.now()
        );

        // 查询关联的所有订单，逐个更新
        List<PaymentOrder> paymentOrders = paymentOrderMapper.selectByPaymentId(payment.getId());

        for (PaymentOrder po : paymentOrders) {
            Order order = orderMapper.selectById(po.getOrderId());
            Integer oldStatus = order.getOrderStatus();

            // 更新订单支付状态
            orderMapper.updatePayStatus(
                    order.getId(),
                    1,
                    payment.getPayWay(),
                    LocalDateTime.now(),
                    thirdPartyNo
            );

            // 记录订单状态变更
            OrderStatusLog statusLog = new OrderStatusLog();
            statusLog.setOrderId(order.getId());
            statusLog.setFromStatus(oldStatus);
            statusLog.setToStatus(2);
            statusLog.setRemark("支付完成，支付方式：" + getPayWayText(payment.getPayWay()));
            statusLog.setOperatorType(3);
            statusLog.setOperatorId(0L);
            statusLog.setCreatedAt(LocalDateTime.now());
            orderStatusLogMapper.insert(statusLog);

            // 增加商品销量
            List<OrderItem> orderItems = orderItemMapper.selectByOrderId(order.getId());
            for (OrderItem item : orderItems) {
                fruitMapper.increaseSaleCount(item.getProductId(), item.getQuantity());
                log.info("商品ID: {} 销量增加 {}", item.getProductId(), item.getQuantity());
            }

            log.info("订单{}支付成功", order.getOrderNo());
        }

        paymentDelayQueue.removePaymentFromDelayQueue(paymentNo);

        for (PaymentOrder po : paymentOrders) {
            orderDelayQueue.removeOrderFromDelayQueue(po.getOrderNo());
            redisTemplate.delete(ORDER_DETAIL_KEY + po.getOrderNo());
        }

        invalidatePaymentCache(paymentNo);

        log.info("合并支付成功：{}，更新{}个订单", paymentNo, paymentOrders.size());
    }

    /**
     * 取消支付
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void cancelPayment(String paymentNo) {
        Payment payment = paymentMapper.selectByPaymentNo(paymentNo);
        if (payment == null) {
            throw new BusinessException("支付记录不存在");
        }

        if (payment.getStatus() == 1) {
            throw new BusinessException("支付已完成，无法取消");
        }

        // 取消支付记录
        paymentMapper.cancelPayment(paymentNo);

        // 从延迟队列移除
        paymentDelayQueue.removePayment(paymentNo);

        // 删除支付-订单关联记录
        paymentOrderMapper.deleteByPaymentId(payment.getId());

        invalidatePaymentCache(paymentNo);

        log.info("取消支付：{}，并删除关联记录", paymentNo);
    }

    /**
     * 取消超时支付
     */
    @Override
    public void cancelExpiredPayment(String paymentNo) {
        paymentMapper.cancelPayment(paymentNo);
        invalidatePaymentCache(paymentNo);
        log.info("系统自动取消超时支付：{}", paymentNo);
    }

    /**
     * 构建支付VO
     */
    private PaymentVO buildPaymentVO(Payment payment) {
        PaymentVO vo = new PaymentVO();
        vo.setPaymentNo(payment.getPaymentNo());
        vo.setPayWay(payment.getPayWay());
        vo.setPayWayText(getPayWayText(payment.getPayWay()));
        vo.setAmount(payment.getAmount());
        vo.setStatus(payment.getStatus());
        vo.setPaymentTime(payment.getPaymentTime());
        vo.setExpireTime(payment.getExpireTime());

        // 查询关联的订单号
        List<PaymentOrder> paymentOrders = paymentOrderMapper.selectByPaymentId(payment.getId());
        List<String> orderNos = paymentOrders.stream()
                .map(PaymentOrder::getOrderNo)
                .collect(Collectors.toList());
        vo.setOrderNos(orderNos);

        // 计算剩余支付时间
        if (payment.getStatus() == 0 && payment.getExpireTime() != null) {
            LocalDateTime now = LocalDateTime.now();
            if (now.isBefore(payment.getExpireTime())) {
                long seconds = java.time.Duration.between(now, payment.getExpireTime()).getSeconds();
                vo.setRemainingSeconds(seconds);
                vo.setExpired(false);
            } else {
                vo.setRemainingSeconds(0L);
                vo.setExpired(true);
            }
        } else {
            vo.setExpired(payment.getStatus() != 0);
            vo.setRemainingSeconds(null);
        }

        // 未过期且待支付，生成二维码
        if (payment.getStatus() == 0 && (vo.getExpired() == null || !vo.getExpired())) {
            String payUrl = "http://localhost:8080/mock-pay.html?paymentNo=" + payment.getPaymentNo();
            vo.setPayUrl(payUrl);
            vo.setQrCode(QRCodeUtil.generateQRCode(payUrl, 300, 300));
        }

        return vo;
    }

    /**
     * 生成支付流水号
     */


    private String generatePaymentNo() {
        String date = LocalDate.now().format(DateTimeFormatter.BASIC_ISO_DATE);
        String key = PAYMENT_SEQ_KEY + date;

        Long seq = redisTemplate.opsForValue().increment(key);
        if (seq == 1) {
            redisTemplate.expire(key, 2, TimeUnit.DAYS);
        }
        return "PAY" + date + String.format("%06d", seq);
    }

    /**
     * 获取支付方式文本
     */
    private String getPayWayText(Integer payWay) {
        if (payWay == null) return "未知方式";
        switch (payWay) {
            case 1: return "支付宝";
            case 2: return "微信支付";
            case 3: return "余额支付";
            default: return "未知方式";
        }
    }
}