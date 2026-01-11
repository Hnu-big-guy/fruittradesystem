package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.User;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.List;

@Mapper
public interface UserMapper {


  /**
   * 检查用户名是否已存在
   */
  @Select("SELECT COUNT(*) FROM tb_user WHERE username = #{name} AND deleted_at IS NULL")
  int checkUsernameExists(String username);

  /**
   * 检查手机号是否已存在
   */
  @Select("SELECT COUNT(*) FROM tb_user WHERE phone = #{phone} AND deleted_at IS NULL")
  int checkPhoneExists(String phone);

  /**
   * 检查用户编号是否已存在
   */
  @Select("SELECT COUNT(*) FROM tb_user WHERE user_no = #{userNo}")
  int checkUserNoExists(String userNo);

  /**
   * 插入新用户
   */
  @Insert("INSERT INTO tb_user (username, phone, password, email, user_no, status, created_at, updated_at) VALUES (#{username}, #{phone}, #{password}, #{email}, #{userNo}, #{status}, #{createdAt}, #{updatedAt})")
  int insert(User user);

  /**
   * 根据账号（用户名或手机号）查询用户
   */
  @Select("SELECT * FROM tb_user WHERE username = #{account} OR phone = #{account}")
  User selectByAccount(String account);

  /**
   * 用户登录验证
   */
  User login(@Param("username") String username, @Param("password") String password);

  /**
   * 查询所有启用状态的用户
   */
  List<User> findAllUsers();

  /**
   * 根据用户ID查询用户
   */
  @Select("SELECT * FROM tb_user WHERE id = #{id}")
  User findById(Integer id);

  /**
   * 更新用户信息
   */
  void update(User user);

  /**
   * 查询总用户数
   */
  @Select("SELECT COUNT(*) FROM tb_user WHERE deleted_at IS NULL")
  int countTotalUsers();

  /**
   * 根据ID删除用户（软删除）
   */
  @Update("UPDATE tb_user SET deleted_at = NOW() WHERE id = #{id} AND deleted_at IS NULL")
  int deleteById(Integer id);

  /**
   * 更新用户状态
   */
  @Update("UPDATE tb_user SET status = #{status}, updated_at = NOW() WHERE id = #{id}")
  int updateStatus(@Param("id") Integer id, @Param("status") Integer status);

  /**
   * 修改密码
   */
  void updatePassword(@Param("userId") Long userId, @Param("password") String password);

  /**
   * 更新营业执照信息
   */
  @Update("UPDATE tb_user SET business_license = #{businessLicense}, license_status = #{licenseStatus}, updated_at = NOW() WHERE id = #{userId}")
  int updateBusinessLicense(@Param("userId") Long userId,
                            @Param("businessLicense") String businessLicense,
                            @Param("licenseStatus") Integer licenseStatus);

  /**
   * 更新营业执照审核状态
   */
  @Update("UPDATE tb_user SET license_status = #{licenseStatus}, status = #{status}, reject_reason = #{rejectReason}, updated_at = NOW() WHERE id = #{userId}")
  int updateLicenseStatus(@Param("userId") Long userId,
                          @Param("licenseStatus") Integer licenseStatus,
                          @Param("status") Integer status,
                          @Param("rejectReason") String rejectReason);

  /**
   * 查询所有待审核营业执照的用户
   */
  @Select("SELECT * FROM tb_user WHERE license_status = 1 ORDER BY updated_at DESC")
  List<User> findPendingLicenseUsers();

  /**
   * 查询指定审核状态的用户
   */
  @Select("SELECT * FROM tb_user WHERE license_status = #{licenseStatus} ORDER BY updated_at DESC")
  List<User> findUsersByLicenseStatus(@Param("licenseStatus") Integer licenseStatus);

  /**
   * 根据手机号查询用户
   */
  User selectByPhone(String phone);

}