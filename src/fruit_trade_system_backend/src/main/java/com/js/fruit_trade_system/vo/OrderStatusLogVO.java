package com.js.fruit_trade_system.vo;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 订单状态变更记录VO
 */
@Data
public class OrderStatusLogVO {
    private Long id;
    private Long orderId;
    private Integer fromStatus;
    private String fromStatusText;  // 变更前状态文本
    private Integer toStatus;
    private String toStatusText;    // 变更后状态文本
    private String remark;
    private Integer operatorType;
    private String operatorTypeText; // 操作者类型文本
    private Long operatorId;
    private LocalDateTime createdAt;
}