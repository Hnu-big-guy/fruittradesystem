package com.js.fruit_trade_system.dto;

import lombok.Data;

/**
 * 图表查询参数
 */
@Data
public class ChartQueryDTO {

    /**
     * 开始日期 (格式: yyyy-MM-dd)
     */
    private String startDate;

    /**
     * 结束日期 (格式: yyyy-MM-dd)
     */
    private String endDate;

    /**
     * 水果种类筛选
     */
    private String fruitType;

    /**
     * 时间范围: week/month/quarter/year
     */
    private String timeRange;
}