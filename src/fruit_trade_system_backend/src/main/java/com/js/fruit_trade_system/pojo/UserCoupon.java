package com.js.fruit_trade_system.pojo;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 用户优惠券实体类
 */
@Data
public class UserCoupon {

    /**
     * 用户优惠券ID
     */
    private Long id;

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
     * 状态：1-未使用，2-已使用，3-已过期
     */
    private Integer status;

    /**
     * 使用时间
     */
    private LocalDateTime usedTime;

    /**
     * 使用的订单ID
     */
    private Long usedOrderId;

    /**
     * 领取时间
     */
    private LocalDateTime receivedTime;

    /**
     * 过期时间
     */
    private LocalDateTime expireTime;
}