package com.js.fruit_trade_system.service;

public interface TokenService {

    /**
     * 保存token
     */
    void saveToken(Long userId, String token);

    /**
     * 验证token是否有效
     */
    boolean validateToken(Long userId, String token);

    /**
     * 删除token（退出登录/修改密码）
     */
    void removeToken(Long userId);
}