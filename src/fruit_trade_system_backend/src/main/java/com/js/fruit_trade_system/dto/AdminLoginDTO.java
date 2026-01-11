package com.js.fruit_trade_system.dto;

import lombok.Data;

/**
 * 管理员登录 DTO
 */
@Data
public class AdminLoginDTO {
    /**
     * 管理员账号
     */
    private String account;

    /**
     * 管理员密码
     */
    private String password;
}