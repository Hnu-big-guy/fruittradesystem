package com.js.fruit_trade_system.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import java.math.BigDecimal;
import java.util.List;

/**
 * 创建订单DTO
 */
@Data
public class CreateOrderDTO {

    /**
     * 用户ID
     */
    @NotNull(message = "用户ID不能为空")
    private Long userId;

    /**
     * 购物车ID列表（从购物车下单时使用）
     */
    private List<Long> productIds;

    /**
     * 收货人姓名
     */
    @NotBlank(message = "收货人姓名不能为空")
    private String receiverName;

    /**
     * 收货人手机号
     */
    @NotBlank(message = "收货人手机号不能为空")
    @Pattern(regexp = "^1[3-9]\\d{9}$", message = "手机号格式不正确")
    private String receiverPhone;

    /**
     * 收货地址
     */
    @NotBlank(message = "收货地址不能为空")
    private String receiverAddress;

    /**
     * 买家留言（或订单备注）
     */
    private String buyerMessage;

    /**
     * 用户优惠券ID（可选）
     * 用户选择使用优惠券时传入（tb_user_coupons表的ID）
     */
    private Long userCouponId;

    /**
     * 优惠券应用的卖家ID（当使用优惠券时必填）
     * 用于指定优惠券应用到哪个卖家的订单上
     * 如果购物车中有多个卖家的商品，只有指定卖家的订单会使用优惠券
     */
    private Long couponForSellerId;
}