package com.js.fruit_trade_system.pojo;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

/**
 * 管理员信息表实体类
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Admin {
    /**
     * 管理员ID
     */
    private Integer id;
    
    /**
     * 管理员用户名
     */
    private String username;
    
    /**
     * 管理员密码
     */
    private String password;
    
    /**
     * 管理员邮箱
     */
    private String email;
    
    /**
     * 管理员手机号
     */
    private String phone;
    
    /**
     * 管理员真实姓名
     */
    private String realName;
    
    /**
     * 管理员角色
     */
    private String role;
    
    /**
     * 管理员状态：0-禁用，1-启用
     */
    private Integer status;
    
    /**
     * 最后登录时间
     */
    private Date lastLoginTime;
    
    /**
     * 创建时间
     */
    private Date createdAt;
    
    /**
     * 更新时间
     */
    private Date updatedAt;
}