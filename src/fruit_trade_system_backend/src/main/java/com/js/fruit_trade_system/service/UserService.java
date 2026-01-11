package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.*;
import com.js.fruit_trade_system.pojo.User;
import com.js.fruit_trade_system.vo.LoginVO;
import org.springframework.stereotype.Service;

@Service
public interface UserService {
    /**
     * 用户注册
     */
    void register(RegisterDTO dto);

    /**
     * 用户登录
     */
    LoginVO login(LoginDTO dto);

    /**
     * 根据用户ID查询用户信息
     */
    User getUserById(Long id);

    /**
     * 更新用户信息
     */
    void update(UserUpdateDTO userUpdateDTO);

    // 更新密码
    void updatePassword(Long userId, PasswordUpdateDTO dto);

    // 退出登录
    void logout(Long userId);

    /**
     * 上传营业执照
     */
    void uploadBusinessLicense(BusinessLicenseDTO dto);

    /**
     * 检查用户是否已认证（用于上传水果时验证）
     */
    boolean isUserVerified(Long userId);

    /**
     * 通过短信验证码重置密码
     */
    void resetPasswordByPhone(ResetPasswordDTO dto);

}
