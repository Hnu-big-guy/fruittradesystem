package com.js.fruit_trade_system.pojo;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 售后状态变更日志
 */
@Data
public class AfterSaleLog {

    /**
     * 日志ID
     */
    private Long id;

    /**
     * 售后ID
     */
    private Long afterSaleId;

    /**
     * 变更前状态
     */
    private Integer fromStatus;

    /**
     * 变更后状态
     */
    private Integer toStatus;

    /**
     * 操作者类型：1-买家，2-卖家，3-管理员，4-系统
     */
    private Integer operatorType;

    /**
     * 操作者ID
     */
    private Long operatorId;

    /**
     * 备注
     */
    private String remark;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;
}
