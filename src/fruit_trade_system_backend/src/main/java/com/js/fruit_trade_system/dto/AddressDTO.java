package com.js.fruit_trade_system.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

/**
 * 地址管理DTO类
 */
@Data
public class AddressDTO {

    /**
     * 用户ID
     */
    @NotNull(message = "用户ID不能为空")
    private Long userId;

    /**
     * 地址ID
     */
    private Long id;

    /**
     * 收货人姓名
     */
    @NotBlank(message = "收货人姓名不能为空")
    @Size(max = 50, message = "收货人姓名不能超过50个字符")
    private String receiverName;

    /**
     * 收货人手机号
     */
    @NotBlank(message = "手机号不能为空")
    @Pattern(regexp = "^1[3-9]\\d{9}$", message = "请输入正确的手机号格式")
    private String receiverPhone;

    /**
     * 所在地区（省份、城市、区县，用空格或其他分隔符拼接）
     */
    @NotBlank(message = "所在地区不能为空")
    private String region;

    /**
     * 详细地址
     */
    @NotBlank(message = "详细地址不能为空")
    @Size(max = 200, message = "详细地址不能超过200个字符")
    private String detailAddress;

    /**
     * 是否设为默认地址
     */
    private Boolean isDefault;

    /**
     * 地址标签
     */
    @Size(max = 20, message = "地址标签不能超过20个字符")
    private String tag;
}