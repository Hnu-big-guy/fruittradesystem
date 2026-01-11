package com.js.fruit_trade_system.pojo;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 订单状态变更记录
 */
@Data
public class OrderStatusLog {
    private Long id;
    private Long orderId;           // 订单ID
    private Integer fromStatus;     // 变更前状态
    private Integer toStatus;       // 变更后状态
    private String remark;          // 备注说明
    private Integer operatorType;   // 操作者类型：1-买家 2-卖家 3-系统
    private Long operatorId;        // 操作者ID
    private LocalDateTime createdAt; // 创建时间
}