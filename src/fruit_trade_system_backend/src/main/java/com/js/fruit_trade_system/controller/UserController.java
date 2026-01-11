package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.PasswordUpdateDTO;
import com.js.fruit_trade_system.dto.UserUpdateDTO;
import com.js.fruit_trade_system.dto.BusinessLicenseDTO;
import com.js.fruit_trade_system.pojo.User;
import com.js.fruit_trade_system.service.UserService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 用户控制器
 * 提供用户信息相关的接口
 */
@Slf4j
@RestController
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    /**
     * 获取当前用户信息
     * 需要登录才能访问(需要解析token)
     */
    @GetMapping("/info")
    public Result getCurrentUserInfo(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        User user = userService.getUserById(userId);
        return Result.success(user);
    }

    /**
     * 修改用户信息
     */
    @PutMapping("/update")
    public Result update(@RequestBody UserUpdateDTO userUpdateDTO) {
        System.out.println("接收到的DTO: " + userUpdateDTO);
        userService.update(userUpdateDTO);
        return Result.success();
    }

    /**
     * 根据ID获取用户信息
     * 需要登录才能访问
     */
    @GetMapping("/{id}")
    public Result getUserById(@PathVariable Integer id) {
        User user = userService.getUserById(id.longValue());
        return Result.success(user);
    }

    /**
     * 修改密码
     */
    @PutMapping("/updatepassword")
    public Result updatePassword(@Valid @RequestBody PasswordUpdateDTO dto,
                                 HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        userService.updatePassword(userId, dto);
        return Result.success("密码修改成功，请重新登录");
    }

    /**
     * 退出登录
     */
    @PostMapping("/logout")
    public Result logout(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        userService.logout(userId);
        return Result.success("退出成功");
    }

    /**
     * 上传营业执照
     */
    @PostMapping("/upload-license")
    public Result uploadBusinessLicense(@Valid @RequestBody BusinessLicenseDTO dto,
                                        HttpServletRequest request) {
        try {
            Long userId = (Long) request.getAttribute("userId");
            dto.setUserId(userId);
            userService.uploadBusinessLicense(dto);
            return Result.success("营业执照上传成功，等待管理员审核");
        } catch (Exception e) {
            log.error("上传营业执照失败", e);
            return Result.error(e.getMessage());
        }
    }

    /**
     * 检查用户认证状态
     */
    @GetMapping("/verify-status")
    public Result checkVerifyStatus(HttpServletRequest request) {
        try {
            Long userId = (Long) request.getAttribute("userId");
            User user = userService.getUserById(userId);

            boolean isVerified = userService.isUserVerified(userId);

            return Result.success(new Object() {
                public final boolean verified = isVerified;
                public final Integer licenseStatus = user.getLicenseStatus();
                public final String rejectReason = user.getRejectReason();
                public final Integer userStatus = user.getStatus();
            });
        } catch (Exception e) {
            log.error("检查认证状态失败", e);
            return Result.error(e.getMessage());
        }
    }
}