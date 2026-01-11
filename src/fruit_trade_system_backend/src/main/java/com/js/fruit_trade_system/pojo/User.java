package com.js.fruit_trade_system.pojo;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Date;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 用户表实体类
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class User {
  /**
   * 用户ID
   */
  private Long id;

  /**
   * 用户名
   */
  private String username;

  /**
   * 手机号
   */
  private String phone;

  /**
   * 邮箱
   */
  private String email;

  /**
   * 密码（加密存储）
   */
  private String password;

  /**
   * 头像URL
   */
  private String avatar;

  /**
   * 用户编号
   */
  private String userNo;

  /**
   * 用户签名
   */
  private String slogan;

  /**
   * 性别：0-保密，1-男，2-女
   */
  private Integer gender;

  /**
   * 生日
   */
  private Date birthday;

  /**
   * 状态：0-禁用，1-正常，2-未验证
   */
  private Integer status;

  /**
   * 最后登录时间
   */
  private LocalDateTime lastLoginTime;

  /**
   * 用户等级：1-普通，2-会员，3-高级会员
   */
  private Integer userLevel;

  /**
   * 信用分
   */
  private Integer credit;

  /**
   * 账户余额
   */
  private BigDecimal balance;

  /**
   * 创建时间
   */
  private LocalDateTime createdAt;

  /**
   * 更新时间
   */
  private LocalDateTime updatedAt;

  /**
   * 软删除时间
   */
  private LocalDateTime deletedAt;

  /**
   * 店铺名称
   */
  private String shopName;

  /**
   * 营业执照图片URL（多张用逗号分隔）
   */
  private String businessLicense;

  /**
   * 执照审核状态：0-未提交，1-审核中，2-审核通过，3-审核拒绝
   */
  private Integer licenseStatus;

  /**
   * 拒绝原因
   */
  private String rejectReason;

}