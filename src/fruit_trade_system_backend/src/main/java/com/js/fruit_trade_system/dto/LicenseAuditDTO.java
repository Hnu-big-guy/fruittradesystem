package com.js.fruit_trade_system.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * 营业执照审核DTO
 */
@Data
public class LicenseAuditDTO {

    /**
     * 用户ID
     */
    @NotNull(message = "用户ID不能为空")
    private Long userId;

    /**
     * 是否通过审核
     */
    @NotNull(message = "审核结果不能为空")
    private Boolean approved;

    /**
     * 拒绝原因（审核不通过时必填）
     */
    private String rejectReason;
}
