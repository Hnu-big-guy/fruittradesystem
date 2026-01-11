package com.js.fruit_trade_system.dto;

import lombok.Data;

/**
 * 用户更新 DTO
 */
@Data
public class UserUpdateDTO {
    /**
     * 用户ID
     */
    private Long id;

    /**
     * 用户名
     */
    private String username;

    /**
     * 手机号
     */
    private String phone;

    /**
     * 店铺名称
     */
    private String shopName;

    /**
     * 邮箱
     */
    private String email;

    /**
     * 头像URL
     */
    private String avatar;

    /**
     * 用户签名
     */
    private String slogan;

    /**
     * 性别：0-保密，1-男，2-女
     */
    private Integer gender;

    /**
     * 生日 (格式: YYYY-MM-DD)
     */
    private String birthday;  // 用 String 接收前端传的日期
}
