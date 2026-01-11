package com.js.fruit_trade_system.pojo;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 优惠券实体类
 */
@Data
public class Coupon {

    /**
     * 优惠券ID
     */
    private Long id;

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
     * 发行总数
     */
    private Integer totalCount;

    /**
     * 已使用数量
     */
    private Integer usedCount;

    /**
     * 已领取数量
     */
    private Integer receivedCount;

    /**
     * 每人限领数量
     */
    private Integer perLimit;

    /**
     * 开始时间
     */
    private LocalDateTime startTime;

    /**
     * 结束时间
     */
    private LocalDateTime endTime;

    /**
     * 使用范围：1-全场通用，2-指定商品，3-指定分类
     */
    private Integer useScope;

    /**
     * 范围信息（JSON格式）
     */
    private String scopeInfo;

    /**
     * 描述
     */
    private String description;

    /**
     * 状态：1-正常，0-禁用
     */
    private Integer status;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;

    /**
     * 更新时间
     */
    private LocalDateTime updatedAt;
}