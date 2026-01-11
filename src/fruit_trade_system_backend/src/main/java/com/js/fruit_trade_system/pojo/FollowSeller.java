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
 * 关注卖家表实体类
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class FollowSeller {
    /**
     * 卖家ID
     */
    private Long id;

    /**
     * 卖家名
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
     * 用户等级：1-普通，2-会员，3-高级会员
     */
    private Integer userLevel;

    /**
     * 信用分
     */
    private Integer credit;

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

}
