package com.js.fruit_trade_system.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * 验证码信息类
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CodeInfo {
    private String code;
    private LocalDateTime expireTime;

    public boolean isExpired() {
        return LocalDateTime.now().isAfter(expireTime);
    }
}
