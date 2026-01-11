package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.pojo.Coupon;
import com.js.fruit_trade_system.vo.CouponVO;
import org.springframework.stereotype.Service;
import java.math.BigDecimal;
import java.util.List;

/**
 * 优惠券Service接口
 */
@Service
public interface CouponService {

    /**
     * 用户登录时发放新人优惠券
     */
    void issueWelcomeCoupon(Long userId);

    /**
     * 查询用户优惠券列表
     */
    List<CouponVO> getUserCoupons(Long userId, Integer status);

    /**
     * 查询用户可用优惠券数量
     */
    int getUserAvailableCouponCount(Long userId);

    /**
     * 使用优惠券
     */
    void useCoupon(Long userId, Long userCouponId, Long orderId);

    /**
     * 根据订单金额发放累计消费优惠券
     */
    void issuePurchaseCoupon(Long userId, BigDecimal orderAmount);

    /**
     * 根据用户优惠券ID获取优惠券详情（用于计算优惠）
     */
    CouponVO getCouponByUserCouponId(Long userId, Long userCouponId);

    /**
     * 计算优惠券对订单的优惠金额
     */
    CouponVO calculateCouponDiscount(Long userId, Long userCouponId, BigDecimal orderAmount);

    /**
     * 根据订单ID返还优惠券
     * @param orderId 订单ID
     * @param userId 用户ID
     * @return 是否成功返还
     */
    boolean returnCouponByOrderId(Long orderId, Long userId);

    /**
     * 根据订单商品ID返还优惠券（售后退款时使用）
     * @param orderItemId 订单商品ID
     * @param userId 用户ID
     * @param afterSaleType 售后类型：1-仅退款，2-退货退款，3-部分退款
     * @return 是否成功返还
     */
    boolean returnCouponByOrderItem(Long orderItemId, Long userId, Integer afterSaleType);
}