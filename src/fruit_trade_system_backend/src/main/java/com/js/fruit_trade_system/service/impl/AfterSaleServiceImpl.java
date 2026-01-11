package com.js.fruit_trade_system.service.impl;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

import com.js.fruit_trade_system.util.RedisConstants;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.js.fruit_trade_system.dto.AdminAuditDTO;
import com.js.fruit_trade_system.dto.CreateAfterSaleDTO;
import com.js.fruit_trade_system.dto.SellerHandleDTO;
import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.AfterSaleLogMapper;
import com.js.fruit_trade_system.mapper.AfterSaleMapper;
import com.js.fruit_trade_system.mapper.FruitMapper;
import com.js.fruit_trade_system.mapper.OrderItemMapper;
import com.js.fruit_trade_system.mapper.OrderMapper;
import com.js.fruit_trade_system.pojo.AfterSale;
import com.js.fruit_trade_system.pojo.AfterSaleLog;
import com.js.fruit_trade_system.pojo.Fruit;
import com.js.fruit_trade_system.pojo.Order;
import com.js.fruit_trade_system.pojo.OrderItem;
import com.js.fruit_trade_system.service.AfterSaleService;
import com.js.fruit_trade_system.service.CouponService;
import com.js.fruit_trade_system.util.RedisUtils;
import com.js.fruit_trade_system.vo.AfterSaleVO;

import lombok.extern.slf4j.Slf4j;

/**
 * 售后Service实现类
 * 新流程说明：
 * 1. 用户提交申请 -> 商家审核
 * 2. 商家同意 -> 执行退款，完成
 * 3. 商家拒绝 -> 管理员仲裁
 * 4. 管理员支持商家 -> 售后驳回，用户可重新申请
 * 5. 管理员支持用户 -> 商家重新审核
 * 6. 商家连续拒绝3次且都被管理员驳回 -> 强制执行退款
 * 状态定义：
 * 1: 待商家审核
 * 2: 待管理员仲裁（商家已拒绝）
 * 3: 商家同意，退款处理中
 * 4: 已完成
 * 5: 已驳回（管理员支持商家）
 * 6: 已取消
 * 7: 强制退款
 */
@Slf4j
@Service
public class AfterSaleServiceImpl implements AfterSaleService {

    @Autowired
    private AfterSaleMapper afterSaleMapper;

    @Autowired
    private AfterSaleLogMapper afterSaleLogMapper;

    @Autowired
    private OrderItemMapper orderItemMapper;

    @Autowired
    private OrderMapper orderMapper;

    @Autowired
    private FruitMapper fruitMapper;

    @Autowired
    private CouponService couponService;

    @Autowired
    private RedisUtils redisUtils;

    // 商家拒绝次数阈值
    private static final int MAX_SELLER_REJECT_COUNT = 3;

    /**
     * 创建售后申请
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public String createAfterSale(CreateAfterSaleDTO dto) {
        // 1. 查询订单商品信息
        OrderItem orderItem = orderItemMapper.selectByItemId(dto.getOrderItemId());
        if (orderItem == null) {
            throw new BusinessException("订单商品不存在");
        }

        // 2. 查询订单信息
        Order order = orderMapper.selectById(orderItem.getOrderId());
        if (order == null) {
            throw new BusinessException("订单不存在");
        }

        // 3. 验证权限
        if (!order.getCustomerId().equals(dto.getUserId())) {
            throw new BusinessException("无权操作此订单");
        }

        // 4. 验证订单状态（只有已收货、待评价的订单才能申请售后）
        if (order.getOrderStatus() < 4 || order.getOrderStatus() > 5) {
            throw new BusinessException("当前订单状态不允许申请售后");
        }

        // 5. 检查是否已有进行中的售后（不允许重复申请）
        List<AfterSale> existingAfterSales = afterSaleMapper.selectByOrderItemId(dto.getOrderItemId());
        boolean hasActiveAfterSale = existingAfterSales.stream()
                .anyMatch(as -> {
                    // status: 1-待商家审核, 2-待管理员仲裁, 3-退款处理中, 4-已完成, 7-强制执行中
                    // 只有这些状态不允许再次申请
                    // status: 5-已驳回, 6-已取消 可以重新申请
                    int status = as.getStatus();
                    return status == 1 || status == 2 || status == 3 || status == 4 || status == 7;
                });
        if (hasActiveAfterSale) {
            throw new BusinessException("该商品已有进行中或已完成的售后申请，不允许重复申请");
        }

        // 6. 验证退款数量
        if (dto.getQuantity() > orderItem.getQuantity()) {
            throw new BusinessException("退款数量不能超过购买数量");
        }

        // 7. 计算退款金额
        BigDecimal refundAmount;
        if (dto.getAfterSaleType() == 3) {
            // 部分退款，使用用户输入的金额
            if (dto.getRefundAmount() == null || dto.getRefundAmount().compareTo(BigDecimal.ZERO) <= 0) {
                throw new BusinessException("部分退款金额必须大于0");
            }
            if (dto.getRefundAmount().compareTo(orderItem.getSubtotal()) > 0) {
                throw new BusinessException("退款金额不能超过商品总价");
            }
            refundAmount = dto.getRefundAmount();
        } else {
            // 仅退款或退货退款，计算全额或按比例退款
            BigDecimal unitPrice = orderItem.getPrice();
            refundAmount = unitPrice.multiply(new BigDecimal(dto.getQuantity()));
        }

        // 8. 创建售后申请
        AfterSale afterSale = new AfterSale();
        afterSale.setAfterSaleNo(generateAfterSaleNo());
        afterSale.setOrderId(order.getId());
        afterSale.setOrderNo(order.getOrderNo());
        afterSale.setOrderItemId(orderItem.getId());
        afterSale.setCustomerId(dto.getUserId());
        afterSale.setSellerId(order.getSellerId());
        afterSale.setProductId(orderItem.getProductId());
        afterSale.setProductName(orderItem.getProductName());
        afterSale.setProductImage(orderItem.getProductImage());
        afterSale.setQuantity(dto.getQuantity());
        afterSale.setRefundAmount(refundAmount);
        afterSale.setAfterSaleType(dto.getAfterSaleType());
        afterSale.setReason(dto.getReason());
        afterSale.setDescription(dto.getDescription());
        afterSale.setProofImages(dto.getProofImages());
        afterSale.setStatus(1); // 待商家审核
        afterSale.setSellerRejectCount(0); // 初始化拒绝次数

        afterSaleMapper.insert(afterSale);

        // 9. 更新订单商品售后状态
        orderItemMapper.updateAfterSaleStatus(orderItem.getId(), 1);

        // 10. 记录日志
        logAfterSaleStatusChange(afterSale.getId(), null, 1,
                "买家申请售后：" + dto.getReason(), 1, dto.getUserId());

        log.info("创建售后申请成功：{}, 类型：{}, 金额：{}",
                afterSale.getAfterSaleNo(), dto.getAfterSaleType(), refundAmount);

        // 删除相关缓存
        // 删除卖家的售后列表缓存（所有状态）
        redisUtils.delete(RedisConstants.AFTER_SALE_SELLER_LIST_KEY + order.getSellerId() + ":all");
        // 删除卖家的待审核售后列表缓存
        redisUtils.delete(RedisConstants.AFTER_SALE_SELLER_LIST_KEY + order.getSellerId() + ":1");
        // 删除买家的售后列表缓存（所有状态）
        redisUtils.delete(RedisConstants.AFTER_SALE_USER_LIST_KEY + dto.getUserId() + ":all");

        return afterSale.getAfterSaleNo();
    }

    /**
     * 商家处理售后
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void sellerHandle(SellerHandleDTO dto) {
        AfterSale afterSale = afterSaleMapper.selectById(dto.getAfterSaleId());
        if (afterSale == null) {
            throw new BusinessException("售后申请不存在");
        }

        if (!afterSale.getSellerId().equals(dto.getSellerId())) {
            throw new RuntimeException("无权处理此售后");
        }

        // 只有状态1（待商家审核）可以处理
        if (afterSale.getStatus() != 1) {
            throw new BusinessException("当前状态不允许处理");
        }

        Integer oldStatus = afterSale.getStatus();

        if (dto.getApproved()) {
            // 商家同意售后
            handleSellerApprove(afterSale, dto.getRemark(), oldStatus);
        } else {
            // 商家拒绝售后 -> 转入管理员仲裁
            handleSellerReject(afterSale, dto.getRemark(), oldStatus);
        }

        log.info("商家处理售后：{}, 结果：{}", afterSale.getAfterSaleNo(),
                dto.getApproved() ? "同意" : "拒绝");

        // 删除相关缓存
        // 删除售后详情缓存
        redisUtils.delete(RedisConstants.AFTER_SALE_DETAIL_KEY + afterSale.getAfterSaleNo());
        // 删除卖家的售后列表缓存（所有状态和当前状态）
        redisUtils.delete(RedisConstants.AFTER_SALE_SELLER_LIST_KEY + afterSale.getSellerId() + ":all");
        redisUtils.delete(RedisConstants.AFTER_SALE_SELLER_LIST_KEY + afterSale.getSellerId() + ":" + afterSale.getStatus());
        // 删除买家的售后列表缓存（所有状态）
        redisUtils.delete(RedisConstants.AFTER_SALE_USER_LIST_KEY + afterSale.getCustomerId() + ":all");
        // 删除管理员的所有售后列表缓存（所有状态和当前状态）
        redisUtils.delete(RedisConstants.AFTER_SALE_ALL_LIST_KEY + "all");
        redisUtils.delete(RedisConstants.AFTER_SALE_ALL_LIST_KEY + ":" + afterSale.getStatus());
    }

    /**
     * 商家同意售后的处理逻辑
     */
    private void handleSellerApprove(AfterSale afterSale, String remark, Integer oldStatus) {
        LocalDateTime now = LocalDateTime.now();

        // 更新状态为退款处理中
        afterSaleMapper.updateStatusBySeller(afterSale.getId(), 3, remark, now, now);

        // 执行退款逻辑
        executeRefund(afterSale);

        // 完成售后
        afterSaleMapper.updateStatusBySeller(afterSale.getId(), 4, "退款完成", now, now);

        // 更新订单商品售后状态
        orderItemMapper.updateAfterSaleStatus(afterSale.getOrderItemId(), 3);

        // 记录日志
        logAfterSaleStatusChange(afterSale.getId(), oldStatus, 4,
                "商家同意售后：" + (remark != null ? remark : ""), 2, afterSale.getSellerId());
    }

    /**
     * 商家拒绝售后的处理逻辑
     */
    private void handleSellerReject(AfterSale afterSale, String remark, Integer oldStatus) {
        LocalDateTime now = LocalDateTime.now();

        // 增加商家拒绝次数
        int newRejectCount = afterSale.getSellerRejectCount() + 1;
        afterSaleMapper.updateSellerRejectCount(afterSale.getId(), newRejectCount);

        // 更新状态为待管理员仲裁
        afterSaleMapper.updateStatusBySeller(afterSale.getId(), 2, remark, now, now);

        // 更新订单商品售后状态
        orderItemMapper.updateAfterSaleStatus(afterSale.getOrderItemId(), 2);

        // 记录日志
        logAfterSaleStatusChange(afterSale.getId(), oldStatus, 2,
                String.format("商家拒绝售后（第%d次）：%s", newRejectCount, remark != null ? remark : ""),
                2, afterSale.getSellerId());
    }

    /**
     * 管理员仲裁
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void adminAudit(AdminAuditDTO dto) {
        AfterSale afterSale = afterSaleMapper.selectById(dto.getAfterSaleId());
        if (afterSale == null) {
            throw new BusinessException("售后申请不存在");
        }

        // 只有状态2（待管理员仲裁）可以仲裁
        if (afterSale.getStatus() != 2) {
            throw new BusinessException("当前状态不允许仲裁");
        }

        Integer oldStatus = afterSale.getStatus();

        if (dto.getApproved()) {
            // 管理员支持用户（驳回商家拒绝）
            handleAdminSupportCustomer(afterSale, dto.getRemark(), oldStatus);
        } else {
            // 管理员支持商家（售后驳回）
            handleAdminSupportSeller(afterSale, dto.getRemark(), oldStatus);
        }

        log.info("管理员仲裁售后：{}, 结果：{}, 商家已拒绝{}",
                afterSale.getAfterSaleNo(),
                dto.getApproved() ? "支持用户" : "支持商家",
                afterSale.getSellerRejectCount());

        // 删除相关缓存
        // 删除售后详情缓存
        redisUtils.delete(RedisConstants.AFTER_SALE_DETAIL_KEY + afterSale.getAfterSaleNo());
        // 删除卖家的售后列表缓存（所有状态和当前状态）
        redisUtils.delete(RedisConstants.AFTER_SALE_SELLER_LIST_KEY + afterSale.getSellerId() + ":all");
        redisUtils.delete(RedisConstants.AFTER_SALE_SELLER_LIST_KEY + afterSale.getSellerId() + ":" + afterSale.getStatus());
        // 删除买家的售后列表缓存（所有状态）
        redisUtils.delete(RedisConstants.AFTER_SALE_USER_LIST_KEY + afterSale.getCustomerId() + ":all");
        // 删除管理员的所有售后列表缓存（所有状态和当前状态）
        redisUtils.delete(RedisConstants.AFTER_SALE_ALL_LIST_KEY + "all");
        redisUtils.delete(RedisConstants.AFTER_SALE_ALL_LIST_KEY + ":" + afterSale.getStatus());
    }

    /**
     * 管理员支持用户-true的处理逻辑
     */
    private void handleAdminSupportCustomer(AfterSale afterSale, String remark, Integer oldStatus) {
        LocalDateTime now = LocalDateTime.now();

        // 检查商家拒绝次数
        if (afterSale.getSellerRejectCount() >= MAX_SELLER_REJECT_COUNT) {
            // 商家已拒绝3次，强制执行退款
            afterSaleMapper.updateStatusByAdmin(afterSale.getId(), 7,
                    "商家连续拒绝3次，强制执行退款", now, now);

            // 执行退款逻辑
            executeRefund(afterSale);

            // 完成售后
            afterSaleMapper.updateStatusByAdmin(afterSale.getId(), 4, "强制退款完成", now, now);

            // 更新订单商品售后状态
            orderItemMapper.updateAfterSaleStatus(afterSale.getOrderItemId(), 3);

            // 记录日志
            logAfterSaleStatusChange(afterSale.getId(), oldStatus, 4,
                    "管理员仲裁：商家连续拒绝3次，强制执行退款。" + (remark != null ? remark : ""),
                    3, 0L);
        } else {
            // 还未达到3次，让商家重新审核
            afterSaleMapper.updateStatusByAdmin(afterSale.getId(), 1,
                    "管理员仲裁：支持用户，要求商家重新审核", now, now);

            // 更新订单商品售后状态
            orderItemMapper.updateAfterSaleStatus(afterSale.getOrderItemId(), 1);

            // 记录日志
            logAfterSaleStatusChange(afterSale.getId(), oldStatus, 1,
                    String.format("管理员仲裁：支持用户，商家需重新审核（已拒绝%d次）。%s",
                            afterSale.getSellerRejectCount(),
                            remark != null ? remark : ""),
                    3, 0L);
        }
    }

    /**
     * 管理员支持商家-false的处理逻辑
     */
    private void handleAdminSupportSeller(AfterSale afterSale, String remark, Integer oldStatus) {
        LocalDateTime now = LocalDateTime.now();

        // 更新状态为已驳回
        afterSaleMapper.updateStatusByAdmin(afterSale.getId(), 5, remark, now, now);

        // 更新订单商品售后状态（用户可重新申请）
        orderItemMapper.updateAfterSaleStatus(afterSale.getOrderItemId(), 0);

        // 记录日志
        logAfterSaleStatusChange(afterSale.getId(), oldStatus, 5,
                "管理员仲裁：支持商家，售后驳回。" + (remark != null ? remark : ""),
                3, 0L);
    }

    /**
     * 执行退款逻辑（恢复库存和返还优惠券）
     */
    private void executeRefund(AfterSale afterSale) {
        try {
            // 1. 实际退款操作（这里应该调用支付接口）
            log.info("执行退款：售后单号={}, 金额={}", afterSale.getAfterSaleNo(), afterSale.getRefundAmount());

            // 2. 如果是退货退款，恢复库存
            if (afterSale.getAfterSaleType() == 2) {
                Fruit fruit = fruitMapper.findById(afterSale.getProductId());
                if (fruit != null) {
                    fruitMapper.updateStock(afterSale.getProductId(),
                            fruit.getStock() + afterSale.getQuantity());
                    log.info("恢复商品库存：{}, 数量：{}", afterSale.getProductName(),
                            afterSale.getQuantity());
                }
            }

            // 3. 返还优惠券
            try {
                boolean returned = couponService.returnCouponByOrderItem(
                        afterSale.getOrderItemId(),
                        afterSale.getCustomerId(),
                        afterSale.getAfterSaleType()
                );

                if (returned) {
                    log.info("售后单{}优惠券返还成功", afterSale.getAfterSaleNo());
                } else {
                    log.info("售后单{}无需返还优惠券或优惠券已返还", afterSale.getAfterSaleNo());
                }
            } catch (Exception e) {
                log.error("售后单{}优惠券返还失败: {}", afterSale.getAfterSaleNo(), e.getMessage());
                // 优惠券返还失败不影响售后流程，但需要记录日志
            }
        } catch (Exception e) {
            log.error("执行退款失败：{}", afterSale.getAfterSaleNo(), e);
            throw new RuntimeException("退款执行失败：" + e.getMessage());
        }
    }

    /**
     * 买家取消售后
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void cancelAfterSale(Long userId, String afterSaleNo) {
        AfterSale afterSale = afterSaleMapper.selectByAfterSaleNo(afterSaleNo);
        if (afterSale == null) {
            throw new BusinessException("售后申请不存在");
        }

        if (!afterSale.getCustomerId().equals(userId)) {
            throw new BusinessException("无权操作此售后");
        }

        // 只有待商家审核和待管理员仲裁状态可以取消
        if (afterSale.getStatus() != 1 && afterSale.getStatus() != 2) {
            throw new BusinessException("当前状态不允许取消");
        }

        Integer oldStatus = afterSale.getStatus();
        LocalDateTime now = LocalDateTime.now();

        // 用户取消不需要区分管理员还是商家，使用简单更新即可
        afterSaleMapper.updateStatusSimple(afterSale.getId(), 6);

        // 更新订单商品售后状态
        orderItemMapper.updateAfterSaleStatus(afterSale.getOrderItemId(), 0);

        // 记录日志
        logAfterSaleStatusChange(afterSale.getId(), oldStatus, 6, "买家取消售后", 1, userId);

        log.info("取消售后申请：{}", afterSaleNo);

        // 删除相关缓存
        // 删除售后详情缓存
        redisUtils.delete(RedisConstants.AFTER_SALE_DETAIL_KEY + afterSaleNo);
        // 删除卖家的售后列表缓存（所有状态和当前状态）
        redisUtils.delete(RedisConstants.AFTER_SALE_SELLER_LIST_KEY + afterSale.getSellerId() + ":all");
        redisUtils.delete(RedisConstants.AFTER_SALE_SELLER_LIST_KEY + afterSale.getSellerId() + ":" + afterSale.getStatus());
        // 删除买家的售后列表缓存（所有状态）
        redisUtils.delete(RedisConstants.AFTER_SALE_USER_LIST_KEY + afterSale.getCustomerId() + ":all");
        // 删除管理员的所有售后列表缓存（所有状态和当前状态）
        redisUtils.delete(RedisConstants.AFTER_SALE_ALL_LIST_KEY + "all");
        redisUtils.delete(RedisConstants.AFTER_SALE_ALL_LIST_KEY + ":" + afterSale.getStatus());
    }

    /**
     * 获取售后详情
     */
    @Override
    public AfterSaleVO getAfterSaleDetail(String afterSaleNo) {
        return redisUtils.queryWithMutex(RedisConstants.AFTER_SALE_DETAIL_KEY, afterSaleNo, AfterSaleVO.class, id -> {
            AfterSale afterSale = afterSaleMapper.selectByAfterSaleNo(id);
            if (afterSale == null) {
                throw new RuntimeException("售后申请不存在");
            }
            return convertToVO(afterSale);
        }, RedisConstants.AFTER_SALE_EXPIRE_MINUTES, RedisConstants.DEFAULT_TIME_UNIT);
    }

    /**
     * 获取买家的售后列表
     */
    @Override
    public List<AfterSaleVO> getCustomerAfterSaleList(Long customerId, Integer status) {
        String key = RedisConstants.AFTER_SALE_USER_LIST_KEY + customerId + ":" + (status != null ? status : "all");
        return redisUtils.queryListWithMutex(key, AfterSaleVO.class, () -> {
            List<AfterSale> afterSaleList = afterSaleMapper.selectByCustomerId(customerId, status);
            return afterSaleList.stream()
                    .map(this::convertToVO)
                    .collect(Collectors.toList());
        }, RedisConstants.AFTER_SALE_EXPIRE_MINUTES, RedisConstants.DEFAULT_TIME_UNIT);
    }

    /**
     * 获取卖家的售后列表
     */
    @Override
    public List<AfterSaleVO> getSellerAfterSaleList(Long sellerId, Integer status) {
        String key = RedisConstants.AFTER_SALE_SELLER_LIST_KEY + sellerId + ":" + (status != null ? status : "all");
        return redisUtils.queryListWithMutex(key, AfterSaleVO.class, () -> {
            List<AfterSale> afterSaleList = afterSaleMapper.selectBySellerId(sellerId, status);
            return afterSaleList.stream()
                    .map(this::convertToVO)
                    .collect(Collectors.toList());
        }, RedisConstants.AFTER_SALE_EXPIRE_MINUTES, RedisConstants.DEFAULT_TIME_UNIT);
    }

    /**
     * 获取所有售后列表（管理员用）
     */
    @Override
    public List<AfterSaleVO> getAllAfterSaleList(Integer status) {
        String key = RedisConstants.AFTER_SALE_ALL_LIST_KEY + (status != null ? status : "all");
        return redisUtils.queryListWithMutex(key, AfterSaleVO.class, () -> {
            List<AfterSale> afterSaleList = afterSaleMapper.selectAll(status);
            return afterSaleList.stream()
                    .map(this::convertToVO)
                    .collect(Collectors.toList());
        }, RedisConstants.AFTER_SALE_EXPIRE_MINUTES, RedisConstants.DEFAULT_TIME_UNIT);
    }

    /**
     * 检查是否可以申请售后
     */
    public boolean canApplyAfterSale(Long orderItemId) {
        OrderItem orderItem = orderItemMapper.selectByItemId(orderItemId);

        if (orderItem == null) {
            return false;
        }

        Order order = orderMapper.selectById(orderItem.getOrderId());
        if (order == null || order.getOrderStatus() < 4 || order.getOrderStatus() > 5) {
            return false;
        }

        // 检查是否已有进行中的售后
        List<AfterSale> existingAfterSales = afterSaleMapper.selectByOrderItemId(orderItemId);
        boolean hasActiveAfterSale = existingAfterSales.stream()
                .anyMatch(as -> {
                    int status = as.getStatus();
                    return status == 1 || status == 2 || status == 3 || status == 4 || status == 7;
                });

        return !hasActiveAfterSale;
    }

    /**
     * 转换为VO
     */
    private AfterSaleVO convertToVO(AfterSale afterSale) {
        AfterSaleVO vo = new AfterSaleVO();
        BeanUtils.copyProperties(afterSale, vo);

        // 设置售后类型文本
        vo.setAfterSaleTypeText(getAfterSaleTypeText(afterSale.getAfterSaleType()));

        // 设置状态文本
        vo.setStatusText(getStatusText(afterSale.getStatus()));

        // 处理凭证图片
        if (afterSale.getProofImages() != null && !afterSale.getProofImages().isEmpty()) {
            vo.setProofImageList(Arrays.asList(afterSale.getProofImages().split(",")));
        }

        return vo;
    }

    /**
     * 记录售后状态变更
     */
    private void logAfterSaleStatusChange(Long afterSaleId, Integer fromStatus,
                                          Integer toStatus, String remark,
                                          Integer operatorType, Long operatorId) {
        AfterSaleLog Log = new AfterSaleLog();
        Log.setAfterSaleId(afterSaleId);
        Log.setFromStatus(fromStatus != null ? fromStatus : 0);
        Log.setToStatus(toStatus);
        Log.setRemark(remark);
        Log.setOperatorType(operatorType);
        Log.setOperatorId(operatorId);

        afterSaleLogMapper.insert(Log);
        log.info("记录售后状态变更：售后ID={}, {}→{}, 备注={}",
                afterSaleId, fromStatus, toStatus, remark);
    }

    /**
     * 生成售后单号
     */
    private String generateAfterSaleNo() {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMMddHHmmss");
        String dateTime = LocalDateTime.now().format(formatter);
        String random = String.valueOf((int) ((Math.random() * 9 + 1) * 100000));
        return "AS" + dateTime + random;
    }

    /**
     * 获取售后类型文本
     */
    private String getAfterSaleTypeText(Integer type) {
        switch (type) {
            case 1: return "仅退款";
            case 2: return "退货退款";
            case 3: return "部分退款";
            default: return "未知类型";
        }
    }

    /**
     * 获取状态文本
     */
    private String getStatusText(Integer status) {
        switch (status) {
            case 1: return "待商家审核";
            case 2: return "待管理员仲裁";
            case 3: return "退款处理中";
            case 4: return "已完成";
            case 5: return "已驳回";
            case 6: return "已取消";
            case 7: return "强制退款";
            default: return "未知状态";
        }
    }
}