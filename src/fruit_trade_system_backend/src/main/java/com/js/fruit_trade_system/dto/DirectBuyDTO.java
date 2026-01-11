package com.js.fruit_trade_system.dto;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import lombok.Data;

/**
 * 直接购买DTO
 */
@Data
public class DirectBuyDTO {

    /**
     * 用户ID
     */
    @NotNull(message = "用户ID不能为空")
    private Long userId;

    /**
     * 商品ID
     */
    @NotNull(message = "商品ID不能为空")
    private Long productId;

    /**
     * 购买数量
     */
    @NotNull(message = "购买数量不能为空")
    @Min(value = 1, message = "购买数量至少为1")
    private Integer quantity;

    /**
     * 收货人姓名
     */
    @NotNull(message = "收货人姓名不能为空")
    private String receiverName;

    /**
     * 收货人手机号
     */
    @NotNull(message = "收货人手机号不能为空")
    @Pattern(regexp = "^1[3-9]\\d{9}$", message = "手机号格式不正确")
    private String receiverPhone;

    /**
     * 收货地址
     */
    @NotNull(message = "收货地址不能为空")
    private String receiverAddress;

    /**
     * 买家留言
     */
    private String buyerMessage;

    /**
     * 使用的优惠券ID（可选）
     */
    private Long userCouponId;
}
