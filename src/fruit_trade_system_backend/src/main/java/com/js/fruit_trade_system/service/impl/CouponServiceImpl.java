package com.js.fruit_trade_system.service.impl;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.TimeUnit;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.CouponMapper;
import com.js.fruit_trade_system.mapper.OrderItemMapper;
import com.js.fruit_trade_system.mapper.OrderMapper;
import com.js.fruit_trade_system.pojo.Coupon;
import com.js.fruit_trade_system.pojo.Order;
import com.js.fruit_trade_system.pojo.OrderItem;
import com.js.fruit_trade_system.pojo.UserCoupon;
import com.js.fruit_trade_system.service.CouponService;
import com.js.fruit_trade_system.util.RedisConstants;
import com.js.fruit_trade_system.util.RedisUtils;
import com.js.fruit_trade_system.vo.CouponVO;

import lombok.extern.slf4j.Slf4j;

/**
 * 优惠券Service实现类
 */
@Slf4j
@Service
public class CouponServiceImpl implements CouponService {

    @Autowired
    private CouponMapper couponMapper;

    @Autowired
    private OrderMapper orderMapper;

    @Autowired
    private OrderItemMapper orderItemMapper;

    @Autowired
    private RedisUtils redisUtils;

    // 新人优惠券编号
    private static final String WELCOME_COUPON_NO = "WELCOME50";

    // 累计消费优惠券编号
    private static final String PURCHASE_COUPON_NO = "PURCHASE100";

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void issueWelcomeCoupon(Long userId) {
        // 查询"满50元减10元"新人优惠券
        Coupon coupon = couponMapper.selectByCouponNo(WELCOME_COUPON_NO);
        if (coupon == null) {
            log.warn("新人优惠券不存在: {}", WELCOME_COUPON_NO);
            return;
        }

        // 检查用户是否已领取
        int receivedCount = couponMapper.countUserCouponByUserId(userId, coupon.getId());
        if (receivedCount > 0) {
            log.info("用户{}已领取过新人优惠券", userId);
            return;
        }

        // 检查优惠券是否可用
        if (!isCouponAvailable(coupon)) {
            log.warn("新人优惠券不可用: {}", WELCOME_COUPON_NO);
            return;
        }

        // 发放优惠券
        issueCouponToUser(userId, coupon);
        log.info("为用户{}发放新人优惠券: {}", userId, coupon.getName());

        // 清除用户优惠券缓存
        clearUserCouponCache(userId);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void issuePurchaseCoupon(Long userId, BigDecimal orderAmount) {
        // 订单金额超过100元时发放
        if (orderAmount.compareTo(new BigDecimal("100")) < 0) {
            return;
        }

        // 查询累计消费优惠券
        Coupon coupon = couponMapper.selectByCouponNo(PURCHASE_COUPON_NO);
        if (coupon == null) {
            log.warn("累计消费优惠券不存在: {}", PURCHASE_COUPON_NO);
            return;
        }

        // 检查优惠券是否可用
        if (!isCouponAvailable(coupon)) {
            log.warn("累计消费优惠券不可用: {}", PURCHASE_COUPON_NO);
            return;
        }

        // 检查用户领取次数限制
        if (coupon.getPerLimit() != null && coupon.getPerLimit() > 0) {
            int receivedCount = couponMapper.countUserCouponByUserId(userId, coupon.getId());
            if (receivedCount >= coupon.getPerLimit()) {
                log.info("用户{}已达累计消费优惠券领取上限", userId);
                return;
            }
        }

        // 发放优惠券
        issueCouponToUser(userId, coupon);
        log.info("为用户{}发放累计消费优惠券: {}，订单金额: {}", userId, coupon.getName(), orderAmount);

        // 清除用户优惠券缓存
        clearUserCouponCache(userId);
    }

    @Override
    public List<CouponVO> getUserCoupons(Long userId, Integer status) {
        // 构建缓存键
        String key = RedisConstants.COUPON_USER_KEY + userId + ":" + (status != null ? status : "all");

        // 使用带互斥锁的列表缓存查询
        return redisUtils.queryListWithMutex(key, CouponVO.class, () -> {
            log.info("从数据库获取用户优惠券列表: userId={}, status={}", userId, status);
            return couponMapper.selectUserCoupons(userId, status);
        }, RedisConstants.COUPON_EXPIRE_HOURS, TimeUnit.HOURS);
    }

    @Override
    public int getUserAvailableCouponCount(Long userId) {
        // 构建缓存键
        String keyPrefix = RedisConstants.COUPON_COUNT_KEY;
        String id = userId.toString();

        // 使用带互斥锁的缓存查询
        return redisUtils.queryWithMutex(keyPrefix, id, Integer.class, (couponId) -> {
            log.info("从数据库获取用户可用优惠券数量: userId={}", userId);
            return couponMapper.countAvailableUserCoupons(userId);
        }, RedisConstants.COUPON_EXPIRE_HOURS, TimeUnit.HOURS);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void useCoupon(Long userId, Long userCouponId, Long orderId) {
        // 1. 查询用户优惠券
        UserCoupon userCoupon = couponMapper.selectUserCouponById(userCouponId, userId);
        if (userCoupon == null) {
            throw new BusinessException("优惠券不存在");
        }

        // 2. 检查优惠券状态
        if (userCoupon.getStatus() != 1) {
            throw new BusinessException("优惠券不可用");
        }

        // 3. 检查是否过期
        if (userCoupon.getExpireTime().isBefore(LocalDateTime.now())) {
            throw new BusinessException("优惠券已过期");
        }

        // 4. 更新用户优惠券状态
        int result = couponMapper.updateUserCouponUsed(userCouponId, userId, orderId);
        if (result <= 0) {
            throw new BusinessException("优惠券使用失败");
        }

        // 5. 增加优惠券使用次数
        couponMapper.increaseUsedCount(userCoupon.getCouponId());

        log.info("用户{}使用优惠券{}，订单ID: {}", userId, userCouponId, orderId);

        // 清除用户优惠券缓存
        clearUserCouponCache(userId);
        clearCouponDetailCache(userId, userCouponId);
    }

    @Override
    public CouponVO getCouponByUserCouponId(Long userId, Long userCouponId) {
        // 构建缓存键
        String keyPrefix = RedisConstants.COUPON_DETAIL_KEY;
        String id = userId + ":" + userCouponId;

        // 使用带互斥锁的缓存查询
        return redisUtils.queryWithMutex(keyPrefix, id, CouponVO.class, (couponId) -> {
            log.info("从数据库获取优惠券详情: userId={}, userCouponId={}", userId, userCouponId);
            // 查询用户优惠券
            UserCoupon userCoupon = couponMapper.selectUserCouponById(userCouponId, userId);
            if (userCoupon == null) {
                return null;
            }

            // 查询优惠券详情
            List<CouponVO> coupons = couponMapper.selectUserCoupons(userId, null);
            return coupons.stream()
                    .filter(c -> c.getUserCouponId().equals(userCouponId))
                    .findFirst()
                    .orElse(null);
        }, RedisConstants.COUPON_EXPIRE_HOURS, TimeUnit.HOURS);
    }

    @Override
    public CouponVO calculateCouponDiscount(Long userId, Long userCouponId, BigDecimal orderAmount) {
        CouponVO coupon = getCouponByUserCouponId(userId, userCouponId);
        if (coupon == null) {
            throw new BusinessException("优惠券不存在");
        }

        // 检查是否可用
        if (coupon.getStatus() != 1) {
            throw new BusinessException("优惠券不可用");
        }

        // 检查是否过期
        if (coupon.getExpireTime().isBefore(LocalDateTime.now())) {
            throw new BusinessException("优惠券已过期");
        }

        // 检查订单金额是否满足最低使用条件
        if (orderAmount.compareTo(coupon.getMinAmount()) < 0) {
            throw new BusinessException("订单金额不满足优惠券使用条件");
        }

        return coupon;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean returnCouponByOrderId(Long orderId, Long userId) {
        try {
            // 1. 查询该订单使用的用户优惠券
            UserCoupon userCoupon = couponMapper.selectUserCouponByOrderId(orderId, userId);
            if (userCoupon == null) {
                log.info("订单{}未使用优惠券，无需返还", orderId);
                return false;
            }

            // 2. 检查优惠券当前状态（应该是已使用状态）
            if (userCoupon.getStatus() != 2) {
                log.warn("订单{}的优惠券状态不是已使用状态，当前状态: {}", orderId, userCoupon.getStatus());
                return false;
            }

            // 3. 返还优惠券（将状态从已使用改为未使用）
            int result = couponMapper.returnUserCoupon(userCoupon.getId(), userId);
            if (result <= 0) {
                log.error("返还优惠券失败: userCouponId={}, userId={}", userCoupon.getId(), userId);
                return false;
            }

            // 4. 减少优惠券的使用次数
            couponMapper.decreaseUsedCount(userCoupon.getCouponId());

            log.info("优惠券返还成功: userCouponId={}, orderId={}, userId={}",
                    userCoupon.getId(), orderId, userId);

            // 清除用户优惠券缓存
            clearUserCouponCache(userId);
            clearCouponDetailCache(userId, userCoupon.getId());

            return true;

        } catch (Exception e) {
            log.error("返还优惠券异常: orderId={}, userId={}, error={}", orderId, userId, e.getMessage(), e);
            throw new BusinessException("优惠券返还失败: " + e.getMessage());
        }
    }

    /**
     * 检查优惠券是否可用
     */
    private boolean isCouponAvailable(Coupon coupon) {
        LocalDateTime now = LocalDateTime.now();
        return coupon.getStatus() == 1
                && coupon.getStartTime().isBefore(now)
                && coupon.getEndTime().isAfter(now)
                && coupon.getReceivedCount() < coupon.getTotalCount();
    }

    /**
     * 为用户发放优惠券
     */
    private void issueCouponToUser(Long userId, Coupon coupon) {
        UserCoupon userCoupon = new UserCoupon();
        userCoupon.setUserId(userId);
        userCoupon.setCouponId(coupon.getId());

        // 生成唯一的用户优惠券编号（避免重复）
        // 格式：优惠券模板编号_用户ID_时间戳_随机数
        String uniqueCouponNo = generateUniqueCouponNo(coupon.getCouponNo(), userId);
        userCoupon.setCouponNo(uniqueCouponNo);

        userCoupon.setStatus(1);
        userCoupon.setReceivedTime(LocalDateTime.now());
        userCoupon.setExpireTime(coupon.getEndTime());

        couponMapper.insertUserCoupon(userCoupon);
        couponMapper.increaseReceivedCount(coupon.getId());
    }

    /**
     * 生成唯一的用户优惠券编号
     * 格式：WELCOME50_123_20250521_ABC123
     */
    private String generateUniqueCouponNo(String templateNo, Long userId) {
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        String randomStr = UUID.randomUUID().toString().substring(0, 6).toUpperCase();
        return String.format("%s_%d_%s_%s", templateNo, userId, timestamp, randomStr);
    }

    /**
     * 根据订单商品ID返还优惠券（售后退款时使用）
     * 注意：此方法需要添加到 CouponServiceImpl 类中
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean returnCouponByOrderItem(Long orderItemId, Long userId, Integer afterSaleType) {
        try {
            // 1. 查询订单商品信息
            OrderItem orderItem = orderItemMapper.selectByItemId(orderItemId);
            if (orderItem == null) {
                log.warn("订单商品不存在: orderItemId={}", orderItemId);
                return false;
            }

            // 2. 查询订单信息
            Order order = orderMapper.selectById(orderItem.getOrderId());
            if (order == null) {
                log.warn("订单不存在: orderId={}", orderItem.getOrderId());
                return false;
            }

            // 3. 检查订单是否使用了优惠券
            if (order.getDiscountAmount() == null ||
                    order.getDiscountAmount().compareTo(BigDecimal.ZERO) <= 0) {
                log.info("订单{}未使用优惠券，无需返还", order.getOrderNo());
                return false;
            }

            // 4. 查询该订单使用的用户优惠券
            UserCoupon userCoupon = couponMapper.selectUserCouponByOrderId(order.getId(), userId);
            if (userCoupon == null) {
                log.warn("未找到订单{}使用的优惠券", order.getOrderNo());
                return false;
            }

            // 5. 检查优惠券当前状态（应该是已使用状态）
            if (userCoupon.getStatus() != 2) {
                log.warn("订单{}的优惠券状态不是已使用状态，当前状态: {}",
                        order.getOrderNo(), userCoupon.getStatus());
                return false;
            }

            // 6. 判断是否需要返还优惠券
            boolean shouldReturn = shouldReturnCoupon(order, orderItem, afterSaleType);

            if (!shouldReturn) {
                log.info("订单商品{}不满足优惠券返还条件，售后类型: {}",
                        orderItemId, afterSaleType);
                return false;
            }

            // 7. 返还优惠券（将状态从已使用改为未使用）
            int result = couponMapper.returnUserCoupon(userCoupon.getId(), userId);
            if (result <= 0) {
                log.error("返还优惠券失败: userCouponId={}, userId={}", userCoupon.getId(), userId);
                return false;
            }

            // 8. 减少优惠券的使用次数
            couponMapper.decreaseUsedCount(userCoupon.getCouponId());

            log.info("售后返还优惠券成功: userCouponId={}, orderItemId={}, userId={}, afterSaleType={}",
                    userCoupon.getId(), orderItemId, userId, afterSaleType);

            // 清除用户优惠券缓存
            clearUserCouponCache(userId);
            clearCouponDetailCache(userId, userCoupon.getId());

            return true;

        } catch (Exception e) {
            log.error("售后返还优惠券异常: orderItemId={}, userId={}, error={}",
                    orderItemId, userId, e.getMessage(), e);
            throw new BusinessException("优惠券返还失败: " + e.getMessage());
        }
    }

    /**
     * 判断是否应该返还优惠券
     * 规则：
     * 1. 仅退款（afterSaleType=1）：如果是订单中唯一的商品，或者订单已全部退款，则返还优惠券
     * 2. 退货退款（afterSaleType=2）：同上
     * 3. 部分退款（afterSaleType=3）：不返还优惠券（因为订单仍然有效）
     */
    private boolean shouldReturnCoupon(Order order, OrderItem orderItem, Integer afterSaleType) {
        // 部分退款不返还优惠券
        if (afterSaleType == 3) {
            log.info("部分退款不返还优惠券: orderNo={}", order.getOrderNo());
            return false;
        }

        // 查询订单的所有商品
        List<OrderItem> allItems = orderItemMapper.selectByOrderId(order.getId());

        // 如果订单只有一个商品，直接返还优惠券
        if (allItems.size() == 1) {
            log.info("订单只有一个商品，返还优惠券: orderNo={}", order.getOrderNo());
            return true;
        }

        // 如果订单有多个商品，检查是否所有商品都已退款
        boolean allItemsRefunded = allItems.stream()
                .allMatch(item -> {
                    // afterSaleStatus: 0-无售后, 1-申请中, 2-处理中, 3-已完成
                    // 检查是否所有商品都完成了售后
                    return item.getAfterSaleStatus() != null && item.getAfterSaleStatus() == 3;
                });

        if (allItemsRefunded) {
            log.info("订单所有商品都已退款，返还优惠券: orderNo={}", order.getOrderNo());
            return true;
        }

        log.info("订单还有其他未退款商品，不返还优惠券: orderNo={}", order.getOrderNo());
        return false;
    }

    /**
     * 清除用户优惠券缓存
     */
    private void clearUserCouponCache(Long userId) {
        // 清除所有状态的用户优惠券列表缓存
        redisUtils.delete(RedisConstants.COUPON_USER_KEY + userId + ":all");
        redisUtils.delete(RedisConstants.COUPON_USER_KEY + userId + ":1"); // 可用
        redisUtils.delete(RedisConstants.COUPON_USER_KEY + userId + ":2"); // 已使用
        redisUtils.delete(RedisConstants.COUPON_USER_KEY + userId + ":3"); // 已过期
        // 清除可用优惠券数量缓存
        redisUtils.delete(RedisConstants.COUPON_COUNT_KEY + userId);
    }

    /**
     * 清除优惠券详情缓存
     */
    private void clearCouponDetailCache(Long userId, Long userCouponId) {
        redisUtils.delete(RedisConstants.COUPON_DETAIL_KEY + userId + ":" + userCouponId);
    }
}