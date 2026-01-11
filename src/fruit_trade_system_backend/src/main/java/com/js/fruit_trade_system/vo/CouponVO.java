package com.js.fruit_trade_system.vo;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 优惠券VO
 */
@Data
public class CouponVO {

    /**
     * 用户优惠券ID
     */
    private Long userCouponId;

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 优惠券ID
     */
    private Long couponId;

    /**
     * 优惠券编号
     */
    private String couponNo;

    /**
     * 优惠券名称
     */
    private String name;

    /**
     * 优惠券类型：1-满减券，2-折扣券
     */
    private Integer type;

    /**
     * 优惠金额
     */
    private BigDecimal discountAmount;

    /**
     * 折扣百分比
     */
    private BigDecimal discountPercent;

    /**
     * 最低使用金额
     */
    private BigDecimal minAmount;

    /**
     * 最高优惠金额
     */
    private BigDecimal maxDiscountAmount;

    /**
     * 使用范围：1-全场通用，2-指定商品，3-指定分类
     */
    private Integer useScope;

    /**
     * 描述
     */
    private String description;

    /**
     * 状态：1-未使用，2-已使用，3-已过期
     */
    private Integer status;

    /**
     * 使用时间
     */
    private LocalDateTime usedTime;

    /**
     * 领取时间
     */
    private LocalDateTime receivedTime;

    /**
     * 过期时间
     */
    private LocalDateTime expireTime;
}