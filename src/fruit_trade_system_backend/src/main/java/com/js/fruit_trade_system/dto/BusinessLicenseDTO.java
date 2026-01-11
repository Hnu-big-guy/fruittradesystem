package com.js.fruit_trade_system.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

/**
 * 营业执照上传DTO
 */
@Data
public class BusinessLicenseDTO {

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 营业执照图片URL（多张用逗号分隔）
     */
    @NotBlank(message = "营业执照图片不能为空")
    private String businessLicense;
}
