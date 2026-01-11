package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.LoginDTO;
import com.js.fruit_trade_system.dto.RegisterDTO;
import com.js.fruit_trade_system.dto.ResetPasswordDTO;
import com.js.fruit_trade_system.dto.SendCodeDTO;
import com.js.fruit_trade_system.service.SmsService;
import com.js.fruit_trade_system.service.UserService;
import com.js.fruit_trade_system.vo.LoginVO;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/auth")
public class AuthController {

  @Autowired
  UserService userService;

  @Autowired
  SmsService smsService;

  /**
   * 发送短信验证码
   */
  @PostMapping("/code/send")
  public Result sendCode(@Valid @RequestBody SendCodeDTO dto) {
    smsService.sendCode(dto.getPhone());
    return Result.success("验证码发送成功");
  }

  /**
   * 用户注册
   */
  @PostMapping("/register")
  public Result register(@Valid @RequestBody RegisterDTO dto) {
    userService.register(dto);
    return Result.success("注册成功");
  }

  /**
   * 用户登录
   */
  @PostMapping("/login")
  public Result login(@Valid @RequestBody LoginDTO dto) {
    LoginVO loginVO = userService.login(dto);
    return Result.success(loginVO);
  }

  /**
   * 通过短信验证码重置密码（找回密码）
   */
  @PostMapping("/password/reset")
  public Result resetPassword(@Valid @RequestBody ResetPasswordDTO dto) {
    userService.resetPasswordByPhone(dto);
    return Result.success("密码重置成功，请重新登录");
  }
}
