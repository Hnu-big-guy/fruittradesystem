package com.js.fruit_trade_system.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 管理员统计数据 VO
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminStatisticsVO {
    /**
     * 总用户数
     */
    private Integer totalUsers;

    /**
     * 总订单数
     */
    private Integer totalOrders;
}
