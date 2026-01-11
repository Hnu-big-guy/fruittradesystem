package com.js.fruit_trade_system.dto;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.Data;
import java.math.BigDecimal;

/**
 * 创建售后申请DTO
 */
@Data
public class CreateAfterSaleDTO {

    /**
     * 用户ID
     */
    @NotNull(message = "用户ID不能为空")
    private Long userId;

    /**
     * 订单商品ID
     */
    @NotNull(message = "订单商品ID不能为空")
    private Long orderItemId;

    /**
     * 售后类型：1-仅退款，2-退货退款，3-部分退款
     */
    @NotNull(message = "售后类型不能为空")
    private Integer afterSaleType;

    /**
     * 申请退款数量
     */
    @NotNull(message = "退款数量不能为空")
    @Positive(message = "退款数量必须大于0")
    private Integer quantity;

    /**
     * 申请退款金额（部分退款时使用）
     */
    private BigDecimal refundAmount;

    /**
     * 售后原因
     */
    @NotNull(message = "售后原因不能为空")
    private String reason;

    /**
     * 问题描述
     */
    private String description;

    /**
     * 凭证图片，多张用逗号分隔
     */
    private String proofImages;
}