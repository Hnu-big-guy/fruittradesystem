package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.Admin;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface AdminMapper {

  // ========== 管理员账户操作 ==========

  /**
   * 根据管理员ID查询
   */
  Admin findById(Integer id);

  /**
   * 查询所有管理员
   */
  List<Admin> findAll();

  /**
   * 插入新管理员
   */
  int insert(Admin admin);

  /**
   * 更新管理员信息
   */
  int update(Admin admin);

  /**
   * 删除管理员
   */
  int deleteById(Integer id);

  // ========== 用户管理操作 ==========

  /**
   * 管理员登录验证
   */
  Admin login(String username, String password);
}