package com.js.fruit_trade_system.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * 商家处理售后DTO
 */
@Data
public class SellerHandleDTO {

    /**
     * 售后ID
     */
    @NotNull(message = "售后ID不能为空")
    private Long afterSaleId;

    /**
     * 卖家ID
     */
    @NotNull(message = "卖家ID不能为空")
    private Long sellerId;

    /**
     * 处理结果：true-同意，false-拒绝
     */
    @NotNull(message = "处理结果不能为空")
    private Boolean approved;

    /**
     * 处理备注
     */
    private String remark;
}