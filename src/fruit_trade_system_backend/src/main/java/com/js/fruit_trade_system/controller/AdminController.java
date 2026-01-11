package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.AdminAuditDTO;
import com.js.fruit_trade_system.dto.AdminLoginDTO;
import com.js.fruit_trade_system.dto.LicenseAuditDTO;
import com.js.fruit_trade_system.pojo.User;
import com.js.fruit_trade_system.service.AdminService;
import com.js.fruit_trade_system.vo.AdminLoginVO;
import com.js.fruit_trade_system.vo.AdminStatisticsVO;
import com.js.fruit_trade_system.vo.AfterSaleVO;
import jakarta.validation.Valid;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 管理员控制器
 * 提供管理员相关的接口
 */

//管理员用户名： fruitrade@sys
//管理员密码： Jsgroup666

@Slf4j
@RestController
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private AdminService adminService;

    /**
     * 管理员登录
     */
    @PostMapping("/login")
    public Result login(@RequestBody AdminLoginDTO adminLoginDTO) {
        log.info("管理员登录: {}", adminLoginDTO.getAccount());
        AdminLoginVO loginVO = adminService.login(adminLoginDTO);
        return Result.success(loginVO);
    }

    /**
     * 查看所有用户
     */
    @GetMapping("/users")
    public Result getAllUsers() {
        log.info("管理员查询所有用户");
        List<User> users = adminService.getAllUsers();
        return Result.success(users);
    }

    /**
     * 删除用户
     */
    @DeleteMapping("/user/{id}")
    public Result deleteUser(@PathVariable Integer id) {
        log.info("管理员删除用户: {}", id);
        adminService.deleteUser(id);
        return Result.success();
    }

    /**
     * 获取统计数据（总用户数、总订单数）
     */
    @GetMapping("/all")
    public Result getStatistics() {
        log.info("管理员查询统计数据");
        AdminStatisticsVO statistics = adminService.getStatistics();
        return Result.success(statistics);
    }

    /**
     * 根据ID查询用户详情
     */
    @GetMapping("/user/{id}")
    public Result getUserById(@PathVariable Integer id) {
        log.info("管理员查询用户详情: {}", id);
        User user = adminService.getUserById(id);
        return Result.success(user);
    }

    /**
     * 封禁用户
     */
    @PutMapping("/user/{id}/ban")
    public Result banUser(@PathVariable Integer id) {
        log.info("管理员封禁用户: {}", id);
        adminService.banUser(id);
        return Result.success();
    }

    /**
     * 解封用户
     */
    @PutMapping("/user/{id}/unban")
    public Result unbanUser(@PathVariable Integer id) {
        log.info("管理员解封用户: {}", id);
        adminService.unbanUser(id);
        return Result.success();
    }

    // ==================== 售后管理相关接口 ====================

    /**
     * 获取待管理员仲裁的售后
     * 注意：新流程中，此接口返回的是商家已拒绝、需要管理员介入仲裁的售后申请（status=2）
     * 不再是所有待审核的申请
     */
    @GetMapping("/after-sale/pending")
    public Result getPendingAfterSaleList() {
        log.info("管理员查询待仲裁售后列表");
        List<AfterSaleVO> list = adminService.getPendingAfterSaleList();
        return Result.success(list);
    }

    /**
     * 获取所有售后申请
     * 状态说明：
     * 1: 待商家审核
     * 2: 待管理员仲裁
     * 3: 退款处理中
     * 4: 已完成
     * 5: 已驳回
     * 6: 已取消
     * 7: 强制执行中
     */
    @GetMapping("/after-sale/list")
    public Result getAllAfterSaleList(@RequestParam(required = false) Integer status) {
        log.info("管理员查询所有售后列表: status={}", status);
        List<AfterSaleVO> list = adminService.getAllAfterSaleList(status);
        return Result.success(list);
    }

    /**
     * 管理员仲裁
     * 仲裁规则：
     * - approved=true: 管理员支持用户，驳回商家拒绝
     *   - 如果商家已拒绝3次，强制执行退款
     *   - 否则，让商家重新审核
     * - approved=false: 管理员支持商家，售后驳回
     *   - 用户可以重新申请售后
     */
    @PostMapping("/after-sale/audit")
    public Result auditAfterSale(@Valid @RequestBody AdminAuditDTO dto) {
        log.info("管理员仲裁售后: afterSaleId={}, approved={}, remark={}",
                dto.getAfterSaleId(), dto.getApproved(), dto.getRemark());
        adminService.auditAfterSale(dto);
        return Result.success();
    }
    // ==================== 营业执照审核相关接口 ====================

    /**
     * 获取所有待审核的营业执照列表
     */
    @GetMapping("/license/pending")
    public Result getPendingLicenseList() {
        log.info("管理员查询待审核营业执照列表");
        List<User> users = adminService.getPendingLicenseList();
        return Result.success(users);
    }

    /**
     * 获取指定审核状态的营业执照列表
     * @param licenseStatus 0-未提交，1-审核中，2-审核通过，3-审核拒绝
     */
    @GetMapping("/license/list")
    public Result getLicenseListByStatus(@RequestParam(required = false) Integer licenseStatus) {
        log.info("管理员查询营业执照列表: licenseStatus={}", licenseStatus);
        List<User> users = adminService.getLicenseListByStatus(licenseStatus);
        return Result.success(users);
    }

    /**
     * 审核营业执照
     */
    @PostMapping("/license/audit")
    public Result auditBusinessLicense(@Valid @RequestBody LicenseAuditDTO dto) {
        try {
            log.info("管理员审核营业执照: userId={}, approved={}",
                    dto.getUserId(), dto.getApproved());
            adminService.auditBusinessLicense(dto);
            return Result.success("审核成功");
        } catch (Exception e) {
            log.error("审核营业执照失败", e);
            return Result.error(e.getMessage());
        }
    }
}