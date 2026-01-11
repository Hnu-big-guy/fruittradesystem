package com.js.fruit_trade_system.service.impl;

import cn.hutool.core.util.RandomUtil;
import cn.hutool.crypto.digest.BCrypt;
import com.alibaba.fastjson.JSON;
import com.js.fruit_trade_system.dto.*;
import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.UserMapper;
import com.js.fruit_trade_system.pojo.User;
import com.js.fruit_trade_system.service.CouponService;
import com.js.fruit_trade_system.service.SmsService;
import com.js.fruit_trade_system.service.TokenService;
import com.js.fruit_trade_system.service.UserService;
import com.js.fruit_trade_system.vo.LoginVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionSynchronization;
import org.springframework.transaction.support.TransactionSynchronizationManager;
import com.js.fruit_trade_system.util.JwtUtil;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.concurrent.TimeUnit;

import static com.js.fruit_trade_system.util.RedisConstants.USER_INFO_KEY;

@Service
@Slf4j
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private SmsService smsService;

    @Autowired
    private CouponService couponService;

    @Autowired
    private TokenService tokenService;

    @Autowired
    private StringRedisTemplate redisTemplate;


    /**
     * 用户注册
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void register(RegisterDTO dto) {
        // 1. 验证两次密码是否一致
        if (!dto.getPassword().equals(dto.getConfirmPassword())) {
            throw new BusinessException("两次密码输入不一致");
        }

        // 2. 验证短信验证码
        if (!smsService.verifyCode(dto.getPhone(), dto.getCode())) {
            throw new BusinessException("验证码错误或已过期");
        }

        // 3. 检查用户名是否已存在
        if (userMapper.checkUsernameExists(dto.getUsername()) > 0) {
            throw new BusinessException("用户名已存在");
        }

        // 4. 检查手机号是否已注册
        if (userMapper.checkPhoneExists(dto.getPhone()) > 0) {
            throw new BusinessException("手机号已注册");
        }

        // 5. 创建用户
        User user = new User();
        user.setUsername(dto.getUsername());
        user.setPhone(dto.getPhone());
        user.setPassword(BCrypt.hashpw(dto.getPassword()));
        user.setEmail(dto.getEmail());
        // 生成不重复的8位数字用户编号
        String userNo;
        do {
            userNo = RandomUtil.randomNumbers(8);
        } while (userMapper.checkUserNoExists(userNo) > 0);
        user.setUserNo(userNo);
        user.setStatus(2);
        user.setCreatedAt(LocalDateTime.now());
        user.setUpdatedAt(LocalDateTime.now());

        userMapper.insert(user);
        log.info("用户注册成功: {}", dto.getUsername());
    }

    /**
     * 用户登录
     */
    @Override
    public LoginVO login(LoginDTO dto) {
        // 1. 根据账号（用户名或手机号）查询用户
        User user = userMapper.selectByAccount(dto.getAccount());

        if (user == null) {
            throw new BusinessException("用户不存在");
        }

        if (user.getStatus() == 0) {
            throw new BusinessException("用户已被封禁或已被删除");
        }

        // 2. 验证密码
        if (!BCrypt.checkpw(dto.getPassword(), user.getPassword())) {
            throw new BusinessException("账号或密码错误");
        }

        // 3. 登录成功后，为用户发放新人优惠券
        try {
            couponService.issueWelcomeCoupon(user.getId());
        } catch (Exception e) {
            log.error("发放新人优惠券失败: userId={}, error={}", user.getId(), e.getMessage(), e);
        }

        // 4. 生成JWT token
        String token = JwtUtil.generateToken(user.getId(), user.getUsername());

        // 5. 将token存入Redis
        tokenService.saveToken(user.getId(), token);

        log.info("用户登录成功: {}", user.getUsername());

        return new LoginVO(Math.toIntExact(user.getId()), user.getUsername(), user.getPhone(), token);
    }

    /**
     * 根据ID获取用户信息（展示个人信息）
     */
    @Override
    public User getUserById(Long id) {
        String key = USER_INFO_KEY + id;

        // 1. 先查缓存
        String userJson = redisTemplate.opsForValue().get(key);
        if (userJson != null) {
            return JSON.parseObject(userJson, User.class);
        }
        // 2. 缓存没有，查数据库
        User user = userMapper.findById(id.intValue());
        if (user != null) {
            // 3. 写入缓存，60分钟过期
            redisTemplate.opsForValue().set(key, JSON.toJSONString(user), 60, TimeUnit.MINUTES);
        }
        return user;
    }

    /**
     * 更新用户信息
     */
    @Override
    public void update(UserUpdateDTO userUpdateDTO) {
        User user = new User();
        user.setId(userUpdateDTO.getId());
        user.setUsername(userUpdateDTO.getUsername());
        user.setPhone(userUpdateDTO.getPhone());
        user.setEmail(userUpdateDTO.getEmail());
        user.setAvatar(userUpdateDTO.getAvatar());
        user.setSlogan(userUpdateDTO.getSlogan());
        user.setGender(userUpdateDTO.getGender());
        user.setShopName(userUpdateDTO.getShopName());
        user.setUpdatedAt(LocalDateTime.now());

        if (userUpdateDTO.getBirthday() != null && !userUpdateDTO.getBirthday().isEmpty()) {
            try {
                LocalDate localDate = LocalDate.parse(userUpdateDTO.getBirthday());
                user.setBirthday(java.sql.Date.valueOf(localDate));
            } catch (Exception e) {
                throw new BusinessException("日期格式错误,应为: yyyy-MM-dd");
            }
        }
        userMapper.update(user);

        // 删除缓存，下次查询时重新加载
        redisTemplate.delete(USER_INFO_KEY + userUpdateDTO.getId());

        log.info("用户信息更新成功: {}", user.getUsername());
    }

    /**
     * 修改密码
     */
    @Override
    public void updatePassword(Long userId, PasswordUpdateDTO dto) {
        // 1. 验证两次密码是否一致
        if (!dto.getNewPassword().equals(dto.getConfirmPassword())) {
            throw new BusinessException("两次密码输入不一致");
        }

        // 2. 查询用户
        User user = userMapper.findById(userId.intValue());
        if (user == null) {
            throw new BusinessException("用户不存在");
        }

        // 3. 验证原密码
        if (!BCrypt.checkpw(dto.getOldPassword(), user.getPassword())) {
            throw new BusinessException("原密码错误");
        }

        // 4. 新密码不能和原密码相同
        if (dto.getOldPassword().equals(dto.getNewPassword())) {
            throw new BusinessException("新密码不能与原密码相同");
        }

        // 5. 更新密码
        String newHashedPassword = BCrypt.hashpw(dto.getNewPassword());
        userMapper.updatePassword(userId, newHashedPassword);

        // 6. 删除Redis中的token，强制重新登录
        tokenService.removeToken(userId);

        log.info("用户修改密码成功: userId={}", userId);
    }

    @Override
    public void logout(Long userId) {

    }

    /**
     * 上传营业执照
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void uploadBusinessLicense(BusinessLicenseDTO dto) {
        // 1. 查询用户
        User user = userMapper.findById(dto.getUserId().intValue());
        if (user == null) {
            throw new RuntimeException("用户不存在");
        }

        // 2. 检查用户状态
        if (user.getStatus() == 0) {
            throw new RuntimeException("用户已被封禁，无法上传营业执照");
        }

        // 3. 检查是否已经审核通过
        if (user.getLicenseStatus() != null && user.getLicenseStatus() == 2) {
            throw new RuntimeException("营业执照已审核通过，无需重复上传");
        }

        // 4. 更新营业执照信息
        userMapper.updateBusinessLicense(
                dto.getUserId(),
                dto.getBusinessLicense(),
                1  // 设置为审核中
        );

        // 5. 事务提交后再删除缓存，避免并发导致缓存不一致
        Long userId = dto.getUserId();
        TransactionSynchronizationManager.registerSynchronization(
                new TransactionSynchronization() {
                    @Override
                    public void afterCommit() {
                        redisTemplate.delete(USER_INFO_KEY + userId);
                        log.info("事务提交后删除用户缓存: userId={}", userId);
                    }
                }
        );

        log.info("用户上传营业执照成功: userId={}", dto.getUserId());
    }

    /**
     * 检查用户是否已认证
     */
    @Override
    public boolean isUserVerified(Long userId) {
        User user = userMapper.findById(userId.intValue());
        if (user == null) {
            return false;
        }
        return user.getStatus() == 1 &&
                user.getLicenseStatus() != null &&
                user.getLicenseStatus() == 2;
    }

    /**
     * 通过短信验证码重置密码（找回密码）
     */
    @Override
    public void resetPasswordByPhone(ResetPasswordDTO dto) {
        // 1. 验证两次密码是否一致
        if (!dto.getNewPassword().equals(dto.getConfirmPassword())) {
            throw new BusinessException("两次密码输入不一致");
        }

        // 2. 验证短信验证码
        if (!smsService.verifyCode(dto.getPhone(), dto.getCode())) {
            throw new BusinessException("验证码错误或已过期");
        }

        // 3. 根据手机号查询用户
        User user = userMapper.selectByPhone(dto.getPhone());
        if (user == null) {
            throw new BusinessException("该手机号未注册");
        }

        // 4. 检查用户状态
        if (user.getStatus() == 0) {
            throw new BusinessException("用户已被封禁，无法重置密码");
        }

        // 5. 更新密码
        String newHashedPassword = BCrypt.hashpw(dto.getNewPassword());
        userMapper.updatePassword(user.getId(), newHashedPassword);

        // 6. 删除Redis中的token，强制重新登录
        tokenService.removeToken(user.getId());

        // 7. 清除用户缓存
        redisTemplate.delete(USER_INFO_KEY + user.getId());

        log.info("用户通过短信验证码重置密码成功: phone={}", dto.getPhone());
    }

}