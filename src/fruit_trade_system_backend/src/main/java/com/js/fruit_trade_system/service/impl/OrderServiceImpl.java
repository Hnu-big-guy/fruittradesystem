package com.js.fruit_trade_system.service.impl;

import com.js.fruit_trade_system.dto.CreateOrderDTO;
import com.js.fruit_trade_system.dto.DirectBuyDTO;
import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.*;
import com.js.fruit_trade_system.pojo.*;
import com.js.fruit_trade_system.service.CouponService;
import com.js.fruit_trade_system.service.OrderService;
import com.js.fruit_trade_system.util.CacheClient;
import com.js.fruit_trade_system.util.OrderDelayQueue;
import com.js.fruit_trade_system.vo.CouponVO;
import com.js.fruit_trade_system.vo.OrderStatusLogVO;
import com.js.fruit_trade_system.vo.OrderVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

import static com.js.fruit_trade_system.util.RedisConstants.ORDER_DETAIL_KEY;
import static com.js.fruit_trade_system.util.RedisConstants.ORDER_SEQ_KEY;

/**
 * 订单Service实现类
 */
@Slf4j
@Service
public class OrderServiceImpl implements OrderService {

    @Autowired
    private OrderMapper orderMapper;

    @Autowired
    private OrderItemMapper orderItemMapper;

    @Autowired
    private CartMapper cartMapper;

    @Autowired
    private FruitMapper fruitMapper;

    @Autowired
    private OrderStatusLogMapper orderStatusLogMapper;

    @Autowired
    private CouponService couponService;

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private OrderDelayQueue orderDelayQueue;

    @Autowired
    private StringRedisTemplate redisTemplate;

    @Autowired
    private CacheClient cacheClient;

    /**
     * 创建订单（从购物车）- 修改版：一个优惠券对应一个订单
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public String createOrderFromCart(CreateOrderDTO dto) {
        try {
            Long userId = dto.getUserId();

            // 额外的业务验证：如果使用了优惠券，必须指定应用的卖家
            if (dto.getUserCouponId() != null && dto.getCouponForSellerId() == null) {
                throw new BusinessException("使用优惠券时必须指定应用的卖家订单");
            }

            // 1. 查询购物车商品
            List<Cart> cartList = cartMapper.selectByProductIds(userId, dto.getProductIds());
            if (cartList == null || cartList.isEmpty()) {
                throw new BusinessException("购物车商品不存在");
            }

            // 2. 按卖家分组（一个卖家一个订单）
            Map<Long, List<Cart>> sellerCartMap = cartList.stream()
                    .collect(Collectors.groupingBy(Cart::getSellerId));

            // 3. 验证优惠券应用的卖家
            if (dto.getCouponForSellerId() != null && !sellerCartMap.containsKey(dto.getCouponForSellerId())) {
                throw new BusinessException("指定的卖家不在本次购买中");
            }

            List<String> orderNos = new ArrayList<>();

            // 4. 为每个卖家创建订单
            for (Map.Entry<Long, List<Cart>> entry : sellerCartMap.entrySet()) {
                Long sellerId = entry.getKey();
                List<Cart> sellerCarts = entry.getValue();
                String sellerName = sellerCarts.get(0).getSellerName();

                // 计算订单总金额
                BigDecimal totalAmount = BigDecimal.ZERO;
                List<OrderItem> orderItems = new ArrayList<>();

                for (Cart cart : sellerCarts) {
                    // 检查商品库存
                    Fruit fruit = fruitMapper.findById(cart.getProductId());
                    if (fruit == null) {
                        throw new BusinessException("商品不存在：" + cart.getFruitName());
                    }
                    if (fruit.getStock() < cart.getQuantity()) {
                        throw new BusinessException("商品库存不足：" + cart.getFruitName());
                    }

                    BigDecimal subtotal = cart.getPrice().multiply(new BigDecimal(cart.getQuantity()));
                    totalAmount = totalAmount.add(subtotal);

                    OrderItem orderItem = new OrderItem();
                    orderItem.setProductId(cart.getProductId());
                    orderItem.setProductName(cart.getFruitName());
                    orderItem.setProductImage(cart.getFruitImage());
                    orderItem.setPrice(cart.getPrice());
                    orderItem.setQuantity(cart.getQuantity());
                    orderItem.setSubtotal(subtotal);
                    orderItems.add(orderItem);
                }

                // 5. 处理优惠券优惠（仅当前卖家的订单使用优惠券）
                BigDecimal discountAmount = BigDecimal.ZERO;
                Long userCouponIdForThisOrder = null;

                // 判断优惠券是否应用于当前卖家的订单
                boolean shouldApplyCoupon = dto.getUserCouponId() != null
                        && sellerId.equals(dto.getCouponForSellerId());

                if (shouldApplyCoupon) {
                    try {
                        CouponVO coupon = couponService.calculateCouponDiscount(
                                userId, dto.getUserCouponId(), totalAmount);
                        discountAmount = calculateCouponDiscountAmount(coupon, totalAmount);
                        userCouponIdForThisOrder = dto.getUserCouponId();

                    log.info("订单使用优惠券: sellerId={}, userCouponId={}, 优惠金额={}",
                            sellerId, dto.getUserCouponId(), discountAmount);
                } catch (Exception e) {
                    log.error("优惠券计算失败: userCouponId={}, error={}",
                            dto.getUserCouponId(), e.getMessage());
                    throw new BusinessException("优惠券计算失败: " + e.getMessage());
                }
            }

            BigDecimal payAmount = totalAmount.subtract(discountAmount);

            // 6. 创建订单
            Order order = new Order();
            order.setOrderNo(generateOrderNo());
            order.setCustomerId(userId);
            order.setSellerId(sellerId);
            order.setSellerName(sellerName);
            order.setTotalAmount(totalAmount);
            order.setPayAmount(payAmount);
            order.setDiscountAmount(discountAmount);
            order.setShippingFee(BigDecimal.ZERO);
            order.setReceiverName(dto.getReceiverName());
            order.setReceiverPhone(dto.getReceiverPhone());
            order.setReceiverAddress(dto.getReceiverAddress());
            order.setBuyerMessage(dto.getBuyerMessage());
            order.setOrderStatus(1); // 待付款
            order.setPayStatus(0); // 未支付
            order.setExpireTime(LocalDateTime.now().plusMinutes(30));

            orderMapper.insert(order);

            // 加入延迟队列
            orderDelayQueue.addOrderToDelayQueue(order.getOrderNo(), order.getExpireTime());

            // 7. 使用优惠券（仅此订单使用了优惠券时）
            if (userCouponIdForThisOrder != null && discountAmount.compareTo(BigDecimal.ZERO) > 0) {
                try {
                    couponService.useCoupon(userId, userCouponIdForThisOrder, order.getId());
                    log.info("订单{}使用优惠券成功: userCouponId={}",
                            order.getOrderNo(), userCouponIdForThisOrder);
                } catch (Exception e) {
                    log.error("使用优惠券失败: orderNo={}, userCouponId={}, error={}",
                            order.getOrderNo(), userCouponIdForThisOrder, e.getMessage());
                    throw new BusinessException("优惠券使用失败: " + e.getMessage());
                }
            }

            // 8. 插入订单商品
            for (OrderItem item : orderItems) {
                item.setOrderId(order.getId());
            }
            orderItemMapper.insertBatch(orderItems);

            // 9. 扣减库存
            for (Cart cart : sellerCarts) {
                fruitMapper.decreaseStock(cart.getProductId(), cart.getQuantity());
            }

            // 10. 记录订单状态
            logOrderStatusChange(order.getId(), null, 1, "创建订单", 1, userId);

            orderNos.add(order.getOrderNo());

            log.info("创建订单成功：{}, 卖家: {}, 总金额: {}, 优惠金额: {}, 实付金额: {}",
                    order.getOrderNo(), sellerName, totalAmount, discountAmount, payAmount);
        }

            return String.join(",", orderNos);

        } catch (BusinessException e) {
            log.error("创建订单失败：userId={}, error={}", dto.getUserId(), e.getMessage(), e);
            throw e;
        } catch (Exception e) {
            log.error("创建订单失败：userId={}, error={}", dto.getUserId(), e.getMessage(), e);
            throw new BusinessException("创建订单失败: " + e.getMessage());
        }
    }

    /**
     * 直接购买（从商品详情页）
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public String directBuy(DirectBuyDTO dto) {
        Long userId = dto.getUserId();

        // 1. 查询商品信息
        Fruit fruit = fruitMapper.findById(dto.getProductId());
        if (fruit == null) {
            throw new BusinessException("商品不存在");
        }

        // 2. 检查库存
        if (fruit.getStock() < dto.getQuantity()) {
            throw new BusinessException("商品库存不足");
        }


        //3.获取卖家信息
        User seller = userMapper.findById(Math.toIntExact(fruit.getSellerId()));
        String sellerName = seller != null ? seller.getUsername() : "未知店铺";

        // 4. 计算订单金额
        BigDecimal subtotal = fruit.getPrice().multiply(new BigDecimal(dto.getQuantity()));

        // 5. 处理优惠券
        BigDecimal discountAmount = BigDecimal.ZERO;
        if (dto.getUserCouponId() != null) {
            try {
                CouponVO coupon = couponService.calculateCouponDiscount(userId, dto.getUserCouponId(), subtotal);
                discountAmount = calculateCouponDiscountAmount(coupon, subtotal);
                log.info("直接购买使用优惠券: userCouponId={}, 优惠金额={}", dto.getUserCouponId(), discountAmount);
            } catch (Exception e) {
                log.error("优惠券计算失败: {}", e.getMessage());
                throw new BusinessException("优惠券计算失败: " + e.getMessage());
            }
        }

        BigDecimal payAmount = subtotal.subtract(discountAmount);

        // 6. 创建订单
        Order order = new Order();
        order.setOrderNo(generateOrderNo());
        order.setCustomerId(userId);
        order.setSellerId(fruit.getSellerId());
        order.setSellerName(sellerName);
        order.setTotalAmount(subtotal);
        order.setPayAmount(payAmount);
        order.setDiscountAmount(discountAmount);
        order.setShippingFee(BigDecimal.ZERO);
        order.setReceiverName(dto.getReceiverName());
        order.setReceiverPhone(dto.getReceiverPhone());
        order.setReceiverAddress(dto.getReceiverAddress());
        order.setBuyerMessage(dto.getBuyerMessage());
        order.setOrderStatus(1); // 待付款
        order.setPayStatus(0);   // 未支付
        order.setExpireTime(LocalDateTime.now().plusMinutes(30)); // 30分钟过期

        orderMapper.insert(order);

        // 加入延迟队列
        orderDelayQueue.addOrderToDelayQueue(order.getOrderNo(), order.getExpireTime());

        // 7. 使用优惠券
        if (dto.getUserCouponId() != null && discountAmount.compareTo(BigDecimal.ZERO) > 0) {
            try {
                couponService.useCoupon(userId, dto.getUserCouponId(), order.getId());
                log.info("订单{}使用优惠券成功", order.getOrderNo());
            } catch (Exception e) {
                throw new BusinessException("优惠券使用失败: " + e.getMessage());
            }
        }

        // 8. 创建订单商品
        OrderItem orderItem = new OrderItem();
        orderItem.setOrderId(order.getId());
        orderItem.setProductId(fruit.getId());
        orderItem.setProductName(fruit.getName());
        orderItem.setProductImage(fruit.getMainImage());
        orderItem.setPrice(fruit.getPrice());
        orderItem.setQuantity(dto.getQuantity());
        orderItem.setSubtotal(subtotal);

        orderItemMapper.insert(orderItem);

        // 9. 扣减库存
        fruitMapper.decreaseStock(fruit.getId(), dto.getQuantity());

        // 10. 记录订单状态
        logOrderStatusChange(order.getId(), null, 1, "直接购买创建订单", 1, userId);

        log.info("直接购买创建订单成功: {}, 商品: {}, 数量: {}, 金额: {}",
                order.getOrderNo(), fruit.getName(), dto.getQuantity(), payAmount);

        return order.getOrderNo();
    }

    /**
     * 计算优惠券实际优惠金额
     */
    private BigDecimal calculateCouponDiscountAmount(CouponVO coupon, BigDecimal orderAmount) {
        if (coupon.getType() == 1) {
            // 满减券
            return coupon.getDiscountAmount();
        } else if (coupon.getType() == 2) {
            // 折扣券
            BigDecimal discount = orderAmount.multiply(coupon.getDiscountPercent())
                    .divide(new BigDecimal("100"), 2, BigDecimal.ROUND_HALF_UP);
            // 如果有最高优惠限制
            if (coupon.getMaxDiscountAmount() != null &&
                    discount.compareTo(coupon.getMaxDiscountAmount()) > 0) {
                return coupon.getMaxDiscountAmount();
            }
            return discount;
        }
        return BigDecimal.ZERO;
    }

    /**
     * 根据订单号查询订单详情
     */
    @Override
    public OrderVO getOrderDetail(String orderNo) {
        // 从缓存中获取订单详情(防止缓存穿透)
        OrderVO orderVO = cacheClient.queryWithPassThrough(
                ORDER_DETAIL_KEY,
                orderNo,
                OrderVO.class,
                this::loadOrderFromDB,
                30L,
                TimeUnit.MINUTES
        );

        if (orderVO == null) {
            throw new BusinessException("订单不存在");
        }

        calculateRemainingTime(orderVO);
        return orderVO;
    }

    /**
     * 从数据库加载订单详情
     */
    private OrderVO loadOrderFromDB(String orderNo) {
        Order order = orderMapper.selectByOrderNo(orderNo);
        if (order == null) {
            return null;
        }

        OrderVO orderVO = new OrderVO();
        BeanUtils.copyProperties(order, orderVO);
        orderVO.setOrderStatusText(getOrderStatusText(order.getOrderStatus()));
        orderVO.setItems(orderItemMapper.selectVOListByOrderId(order.getId()));

        return orderVO;
    }

    /**
     * 删除订单缓存
     */
    private void invalidateOrderCache(String orderNo) {
        redisTemplate.delete(ORDER_DETAIL_KEY + orderNo);
    }

    /**
     * 计算订单剩余支付时间
     */
    private void calculateRemainingTime(OrderVO orderVO) {
        if (orderVO.getOrderStatus() == 1 && orderVO.getExpireTime() != null) {
            LocalDateTime now = LocalDateTime.now();
            if (now.isBefore(orderVO.getExpireTime())) {
                long seconds = java.time.Duration.between(now, orderVO.getExpireTime()).getSeconds();
                orderVO.setRemainingSeconds(seconds);
                orderVO.setCanPay(true);
            } else {
                // 已过期
                orderVO.setRemainingSeconds(0L);
                orderVO.setCanPay(false);
            }
        } else {
            // 非待付款状态
            orderVO.setCanPay(false);
            orderVO.setRemainingSeconds(null);
        }
    }

    /**
     * 买家查看订单列表
     */
    @Override
    public List<OrderVO> getUserOrderList(Long userId, Integer orderStatus) {
        List<OrderVO> orderList = orderMapper.selectOrderListByCustomerId(userId, orderStatus);

        // 设置订单状态文本
        for (OrderVO orderVO : orderList) {
            orderVO.setOrderStatusText(getOrderStatusText(orderVO.getOrderStatus()));
        }

        return orderList;
    }

    /**
     * 卖家查看订单列表
     */
    @Override
    public List<OrderVO> getSellerOrderList(Long sellerId, Integer orderStatus) {
        List<OrderVO> orderList = orderMapper.selectOrderListBySellerId(sellerId, orderStatus);

        // 设置订单状态文本
        for (OrderVO orderVO : orderList) {
            orderVO.setOrderStatusText(getOrderStatusText(orderVO.getOrderStatus()));
        }

        return orderList;
    }

    /**
     * 取消订单
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void cancelOrder(Long userId, String orderNo, String cancelReason) {
        Order order = orderMapper.selectByOrderNo(orderNo);
        if (order == null) {
            throw new BusinessException("订单不存在");
        }

        if (!order.getCustomerId().equals(userId)) {
            throw new BusinessException("无权操作此订单");
        }

        if (order.getOrderStatus() != 1) {
            throw new BusinessException("订单状态不允许取消");
        }

        Integer oldStatus = order.getOrderStatus();

        // 取消订单
        orderMapper.cancelOrder(order.getId(), cancelReason);

        // 从延迟队列移除
        orderDelayQueue.removeOrder(orderNo);

        // 恢复库存
        List<OrderItem> items = orderItemMapper.selectByOrderId(order.getId());
        for (OrderItem item : items) {
            Fruit fruit = fruitMapper.findById(item.getProductId());
            fruitMapper.updateStock(item.getProductId(), item.getQuantity() + fruit.getStock());
        }

        // 返还优惠券（如果订单使用了优惠券）
        if (order.getDiscountAmount() != null && order.getDiscountAmount().compareTo(BigDecimal.ZERO) > 0) {
            try {
                // 通过订单ID查找使用的优惠券并返还
                boolean returned = couponService.returnCouponByOrderId(order.getId(), userId);
                if (returned) {
                    log.info("取消订单{}，优惠券返还成功", orderNo);
                } else {
                    log.info("取消订单{}，未找到使用的优惠券", orderNo);
                }
            } catch (Exception e) {
                log.error("取消订单{}，优惠券返还失败: {}", orderNo, e.getMessage());
                // 优惠券返还失败不影响订单取消流程，但需要记录日志
            }
        }

        // 记录状态变更
        logOrderStatusChange(order.getId(), oldStatus, 6, "买家取消订单：" + cancelReason, 1, userId);

        // 清除缓存
        invalidateOrderCache(orderNo);

        log.info("取消订单：{}，原因：{}", orderNo, cancelReason);
    }

    /**
     * 确认收货
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void confirmReceipt(Long userId, String orderNo) {
        Order order = orderMapper.selectByOrderNo(orderNo);
        if (order == null) {
            throw new BusinessException("订单不存在");
        }

        if (!order.getCustomerId().equals(userId)) {
            throw new BusinessException("无权操作此订单");
        }

        if (order.getOrderStatus() != 3) {
            throw new BusinessException("订单状态不允许确认收货");
        }

        Integer oldStatus = order.getOrderStatus();

        orderMapper.receiveOrder(order.getId());

        // 记录状态变更
        logOrderStatusChange(order.getId(), oldStatus, 4, "买家确认收货", 1, userId);

        // 确认收货后，根据订单金额发放累计消费优惠券
        try {
            couponService.issuePurchaseCoupon(userId, order.getPayAmount());
        } catch (Exception e) {
            // 优惠券发放失败不影响确认收货流程
            log.error("发放累计消费优惠券失败: userId={}, orderNo={}, error={}",
                    userId, orderNo, e.getMessage(), e);
        }

        // 清除缓存
        invalidateOrderCache(orderNo);

        log.info("确认收货：{}", orderNo);
    }


    /**
     * 发货
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void deliverOrder(Long sellerId, String orderNo, String deliveryCompany, String deliveryNo) {
        Order order = orderMapper.selectByOrderNo(orderNo);
        if (order == null) {
            throw new BusinessException("订单不存在");
        }

        if (!order.getSellerId().equals(sellerId)) {
            throw new BusinessException("无权操作此订单");
        }

        if (order.getOrderStatus() != 2) {
            throw new BusinessException("订单状态不允许发货");
        }

        Integer oldStatus = order.getOrderStatus();

        orderMapper.deliverOrder(order.getId(), deliveryCompany, deliveryNo);

        // 记录状态变更
        logOrderStatusChange(order.getId(), oldStatus, 3,
                "卖家发货：" + deliveryCompany + " " + deliveryNo, 2, sellerId);

        // 清除缓存
        invalidateOrderCache(orderNo);

        log.info("订单发货：{}，快递公司：{}，快递单号：{}", orderNo, deliveryCompany, deliveryNo);
    }

    /**
     * 查询订单状态变更记录
     */
    @Override
    public List<OrderStatusLogVO> getOrderStatusLogs(String orderNo) {
        Order order = orderMapper.selectByOrderNo(orderNo);
        if (order == null) {
            throw new BusinessException("订单不存在");
        }

        List<OrderStatusLog> logs = orderStatusLogMapper.selectByOrderId(order.getId());

        return logs.stream().map(log -> {
            OrderStatusLogVO vo = new OrderStatusLogVO();
            vo.setId(log.getId());
            vo.setOrderId(log.getOrderId());
            vo.setFromStatus(log.getFromStatus());
            vo.setFromStatusText(getOrderStatusText(log.getFromStatus()));
            vo.setToStatus(log.getToStatus());
            vo.setToStatusText(getOrderStatusText(log.getToStatus()));
            vo.setRemark(log.getRemark());
            vo.setOperatorType(log.getOperatorType());
            vo.setOperatorTypeText(getOperatorTypeText(log.getOperatorType()));
            vo.setOperatorId(log.getOperatorId());
            vo.setCreatedAt(log.getCreatedAt());
            return vo;
        }).collect(Collectors.toList());
    }

    /**
     * 记录订单状态变更
     */
    private void logOrderStatusChange(Long orderId, Integer fromStatus, Integer toStatus,
                                      String remark, Integer operatorType, Long operatorId) {
        OrderStatusLog Log = new OrderStatusLog();
        Log.setOrderId(orderId);
        // 如果 fromStatus 为 null，使用 0 表示"新建"状态
        Log.setFromStatus(fromStatus != null ? fromStatus : 0);
        Log.setToStatus(toStatus);
        Log.setRemark(remark);
        Log.setOperatorType(operatorType);
        Log.setOperatorId(operatorId);
        Log.setCreatedAt(LocalDateTime.now());

        orderStatusLogMapper.insert(Log);
        log.info("记录订单状态变更：订单ID={}, {}→{}, 备注={}",
                orderId, fromStatus, toStatus, remark);
    }

    /**
     * 超时自动取消订单
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void cancelExpiredOrder(Order order) {
        Integer oldStatus = order.getOrderStatus();

        // 取消订单
        orderMapper.cancelOrder(order.getId(), "订单超时未支付，系统自动取消");

        // 恢复库存
        List<OrderItem> items = orderItemMapper.selectByOrderId(order.getId());
        for (OrderItem item : items) {
            Fruit fruit = fruitMapper.findById(item.getProductId());
            if (fruit != null) {
                fruitMapper.updateStock(item.getProductId(), item.getQuantity() + fruit.getStock());
            }
        }

        // 返还优惠券
        if (order.getDiscountAmount() != null &&
                order.getDiscountAmount().compareTo(BigDecimal.ZERO) > 0) {
            try {
                couponService.returnCouponByOrderId(order.getId(), order.getCustomerId());
                log.info("超时取消订单{}，优惠券返还成功", order.getOrderNo());
            } catch (Exception e) {
                log.error("超时取消订单{}，优惠券返还失败: {}", order.getOrderNo(), e.getMessage());
            }
        }

        // 记录状态变更
        logOrderStatusChange(order.getId(), oldStatus, 6, "订单超时未支付，系统自动取消", 3, 0L);

        invalidateOrderCache(order.getOrderNo());

        log.info("系统自动取消超时订单: {}", order.getOrderNo());
    }

    /**
     * 生成订单号(优化）
     * 使用 Redis 的原子自增功能，保证订单号唯一性
     */

    private String generateOrderNo() {
        String date = LocalDate.now().format(DateTimeFormatter.BASIC_ISO_DATE);
        String key =  ORDER_SEQ_KEY + date;

        // 原子自增，保证唯一性
        Long seq = redisTemplate.opsForValue().increment(key);

        // 设置过期时间（第二天过期）
        if (seq == 1) {
            redisTemplate.expire(key, 2, TimeUnit.DAYS);
        }

        // 格式：20251222 + 6位序号，如 20251222000001
        return date + String.format("%06d", seq);
    }

    /**
     * 获取订单状态文本
     */
    private String getOrderStatusText(Integer orderStatus) {
        if (orderStatus == null) {
            return "未知状态";
        }
        switch (orderStatus) {
            case 1: return "待付款";
            case 2: return "待发货";
            case 3: return "待收货";
            case 4: return "待评价";
            case 5: return "已完成";
            case 6: return "已取消";
            case 7: return "售后中";
            default: return "未知状态";
        }
    }

    /**
     * 获取操作者类型文本
     */
    private String getOperatorTypeText(Integer operatorType) {
        if (operatorType == null) {
            return "未知";
        }
        switch (operatorType) {
            case 1: return "买家";
            case 2: return "卖家";
            case 3: return "系统";
            default: return "未知";
        }
    }
}