package com.js.fruit_trade_system.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * 管理员审核售后DTO
 */
@Data
public class AdminAuditDTO {

    /**
     * 售后ID
     */
    @NotNull(message = "售后ID不能为空")
    private Long afterSaleId;

    /**
     * 审核结果：true-通过，false-拒绝
     */
    @NotNull(message = "审核结果不能为空")
    private Boolean approved;

    /**
     * 审核备注
     */
    private String remark;
}