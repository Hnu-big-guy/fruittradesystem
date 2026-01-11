package com.js.fruit_trade_system.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

    /**
     * 管理员登录返回 VO
     */
    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    public class AdminLoginVO {
        /**
         * 管理员用户名
         */
        private String username;

        /**
         * JWT Token
         */
        private String token;
    }