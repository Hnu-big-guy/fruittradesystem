package com.js.fruit_trade_system.service.impl;

import com.js.fruit_trade_system.dto.AdminAuditDTO;
import com.js.fruit_trade_system.dto.AdminLoginDTO;
import com.js.fruit_trade_system.dto.LicenseAuditDTO;
import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.OrderMapper;
import com.js.fruit_trade_system.mapper.UserMapper;
import com.js.fruit_trade_system.pojo.User;
import com.js.fruit_trade_system.service.AdminService;
import com.js.fruit_trade_system.service.AfterSaleService;
import com.js.fruit_trade_system.service.TokenService;
import com.js.fruit_trade_system.util.JwtUtil;
import com.js.fruit_trade_system.vo.AdminLoginVO;
import com.js.fruit_trade_system.vo.AdminStatisticsVO;
import com.js.fruit_trade_system.vo.AfterSaleVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionSynchronization;
import org.springframework.transaction.support.TransactionSynchronizationManager;

import java.util.List;
import java.util.stream.Collectors;

import static com.js.fruit_trade_system.util.RedisConstants.USER_INFO_KEY;

/**
 * 管理员服务实现类
 */
@Service
@Slf4j
public class AdminServiceImpl implements AdminService {

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private OrderMapper orderMapper;

    @Autowired
    private AfterSaleService afterSaleService;

    @Autowired
    private TokenService tokenService;

    @Autowired
    private StringRedisTemplate redisTemplate;

    // 管理员账号配置
    private static final String ADMIN_ACCOUNT = "fruitrade@sys";
    private static final String ADMIN_PASSWORD = "Jsgroup666";
    private static final Long ADMIN_USER_ID = -1L;

    /**
     * 管理员登录
     */
    @Override
    public AdminLoginVO login(AdminLoginDTO adminLoginDTO) {
        // 验证账号
        if (!ADMIN_ACCOUNT.equals(adminLoginDTO.getAccount())) {
            throw new BusinessException("管理员账号不存在");
        }

        // 验证密码
        if (!ADMIN_PASSWORD.equals(adminLoginDTO.getPassword())) {
            throw new BusinessException("管理员密码错误");
        }

        // 生成JWT token
        String token = JwtUtil.generateToken(ADMIN_USER_ID, "ADMIN");

        // 将token存入Redis
        tokenService.saveToken(ADMIN_USER_ID, token);

        log.info("管理员登录成功");
        return new AdminLoginVO("ADMIN", token);
    }

    /**
     * 查询所有用户
     */
    @Override
    public List<User> getAllUsers() {
        return userMapper.findAllUsers();
    }

    /**
     * 删除用户
     */
    @Override
    public void deleteUser(Integer id) {
        int result = userMapper.deleteById(id);
        int result1 = userMapper.updateStatus(id, 0);
        if (result == 0) {
            throw new BusinessException("用户不存在或删除失败");
        }
        if (result1 == 0) {
            throw new RuntimeException("用户不存在或删除失败");
        }

        // 删除登录 token，强制下线
        tokenService.removeToken(id.longValue());

        // 删除用户缓存
        redisTemplate.delete(USER_INFO_KEY + id);

        log.info("用户删除成功: userId={}", id);
    }

    /**
     * 获取统计数据
     */
    @Override
    public AdminStatisticsVO getStatistics() {
        int totalUsers = userMapper.countTotalUsers();
        int totalOrders = orderMapper.countTotalOrders();
        return new AdminStatisticsVO(totalUsers, totalOrders);
    }

    /**
     * 根据ID查询用户
     */
    @Override
    public User getUserById(Integer id) {
        User user = userMapper.findById(id);
        if (user == null) {
            throw new BusinessException("用户不存在");
        }
        return user;
    }

    /**
     * 封禁用户
     */
    @Override
    public void banUser(Integer id) {
        User user = userMapper.findById(id);
        if (user == null) {
            throw new BusinessException("用户不存在");
        }

        if (user.getStatus() == 0) {
            throw new BusinessException("用户已处于封禁状态");
        }

        int result = userMapper.updateStatus(id, 0);
        if (result == 0) {
            throw new BusinessException("封禁用户失败");
        }

        // 删除用户缓存
        redisTemplate.delete(USER_INFO_KEY + id);

        log.info("用户封禁成功: userId={}", id);
    }

    /**
     * 解封用户
     */
    @Override
    public void unbanUser(Integer id) {
        User user = userMapper.findById(id);
        if (user == null) {
            throw new BusinessException("用户不存在");
        }

        if (user.getStatus() == 1) {
            throw new BusinessException("用户已处于正常状态");
        }

        if (user.getStatus() == 2) {
            throw new BusinessException("用户已处于未认证状态");
        }

        int newStatus;
        if (user.getLicenseStatus() != null && user.getLicenseStatus() == 2) {
            newStatus = 1;
            log.info("用户解封成功，状态变为正常: userId={}", id);
        } else {
            newStatus = 2;
            log.info("用户解封成功，状态变为未认证: userId={}, licenseStatus={}", id, user.getLicenseStatus());
        }

        int result = userMapper.updateStatus(id, newStatus);
        if (result == 0) {
            throw new BusinessException("解封用户失败");
        }

        // 删除用户缓存
        redisTemplate.delete(USER_INFO_KEY + id);
    }

    /**
     * 获取待管理员仲裁的售后列表
     */
    @Override
    public List<AfterSaleVO> getPendingAfterSaleList() {
        return afterSaleService.getAllAfterSaleList(2);
    }

    /**
     * 获取所有售后列表（可按状态筛选）
     */
    @Override
    public List<AfterSaleVO> getAllAfterSaleList(Integer status) {
        return afterSaleService.getAllAfterSaleList(status);
    }

    /**
     * 管理员仲裁售后
     */
    @Override
    public void auditAfterSale(AdminAuditDTO dto) {
        afterSaleService.adminAudit(dto);
        log.info("管理员仲裁售后: afterSaleId={}, approved={}, remark={}",
                dto.getAfterSaleId(), dto.getApproved(), dto.getRemark());
    }

    /**
     * 获取所有待审核的营业执照列表
     */
    @Override
    public List<User> getPendingLicenseList() {
        return userMapper.findPendingLicenseUsers();
    }

    /**
     * 获取指定审核状态的营业执照列表
     */
    @Override
    public List<User> getLicenseListByStatus(Integer licenseStatus) {
        if (licenseStatus == null) {
            return userMapper.findAllUsers().stream()
                    .filter(user -> user.getBusinessLicense() != null)
                    .collect(Collectors.toList());
        }
        return userMapper.findUsersByLicenseStatus(licenseStatus);
    }

    /**
     * 审核营业执照
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void auditBusinessLicense(LicenseAuditDTO dto) {
        // 1. 查询用户
        User user = userMapper.findById(dto.getUserId().intValue());
        if (user == null) {
            throw new RuntimeException("用户不存在");
        }

        // 2. 检查是否有待审核的营业执照
        if (user.getLicenseStatus() == null || user.getLicenseStatus() != 1) {
            throw new RuntimeException("该用户没有待审核的营业执照");
        }

        // 3. 根据审核结果更新状态
        int newLicenseStatus;
        int newUserStatus;
        String rejectReason = null;

        if (dto.getApproved()) {
            newLicenseStatus = 2;
            newUserStatus = 1;
            log.info("营业执照审核通过: userId={}", dto.getUserId());
        } else {
            newLicenseStatus = 3;
            newUserStatus = 2;
            rejectReason = dto.getRejectReason();
            if (rejectReason == null || rejectReason.trim().isEmpty()) {
                throw new RuntimeException("审核拒绝时必须填写拒绝原因");
            }
            log.info("营业执照审核拒绝: userId={}, reason={}", dto.getUserId(), rejectReason);
        }

        // 4. 更新数据库
        int result = userMapper.updateLicenseStatus(
                dto.getUserId(),
                newLicenseStatus,
                newUserStatus,
                rejectReason
        );

        if (result == 0) {
            throw new RuntimeException("审核失败，请稍后重试");
        }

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
    }
}