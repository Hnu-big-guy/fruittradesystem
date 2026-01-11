package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.AdminAuditDTO;
import com.js.fruit_trade_system.dto.AdminLoginDTO;
import com.js.fruit_trade_system.dto.LicenseAuditDTO;
import com.js.fruit_trade_system.pojo.User;
import com.js.fruit_trade_system.vo.AdminLoginVO;
import com.js.fruit_trade_system.vo.AdminStatisticsVO;
import com.js.fruit_trade_system.vo.AfterSaleVO;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 管理员服务接口
 */
@Service
public interface AdminService {

  /**
   * 管理员登录
   */
  AdminLoginVO login(AdminLoginDTO adminLoginDTO);

  /**
   * 查询所有用户
   */
  List<User> getAllUsers();

  /**
   * 删除用户
   */
  void deleteUser(Integer id);

  /**
   * 获取统计数据
   */
  AdminStatisticsVO getStatistics();

  /**
   * 根据ID查询用户
   */
  User getUserById(Integer id);

  /**
   * 封禁用户
   */
  void banUser(Integer id);

  /**
   * 解封用户
   */
  void unbanUser(Integer id);

  /**
   * 获取所有待审核的售后列表
   */
  List<AfterSaleVO> getPendingAfterSaleList();

  /**
   * 获取所有售后列表（可按状态筛选）
   */
  List<AfterSaleVO> getAllAfterSaleList(Integer status);

  /**
   * 管理员审核售后
   */
  void auditAfterSale(AdminAuditDTO dto);

  /**
   * 获取所有待审核的营业执照列表
   */
  List<User> getPendingLicenseList();

  /**
   * 获取指定审核状态的营业执照列表
   */
  List<User> getLicenseListByStatus(Integer licenseStatus);

  /**
   * 审核营业执照
   */
  void auditBusinessLicense(LicenseAuditDTO dto);
}