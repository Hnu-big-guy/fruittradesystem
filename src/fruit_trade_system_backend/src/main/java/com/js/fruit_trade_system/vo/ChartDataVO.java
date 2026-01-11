package com.js.fruit_trade_system.vo;

import java.math.BigDecimal;
import java.util.List;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 图表数据VO
 */
public class ChartDataVO {

    /**
     * 销量统计表数据
     */
    @Data
    @AllArgsConstructor
    @NoArgsConstructor
    public static class SalesTableData {
        private String fruitType;       // 水果种类
        private Integer totalSales;     // 总销量（件）
        private BigDecimal totalAmount; // 总销售额（元）
        private BigDecimal avgPrice;    // 平均价格（元）
        private Integer orderCount;     // 订单数
    }

    /**
     * 销量柱状图数据
     */
    @Data
    @AllArgsConstructor
    @NoArgsConstructor
    public static class SalesBarData {
        private String fruitType;       // 水果种类
        private Integer totalSales;     // 总销量
        private BigDecimal totalAmount; // 总销售额
    }

    /**
     * 平均价格柱状图数据
     */
    @Data
    @AllArgsConstructor
    @NoArgsConstructor
    // 平均价格柱状图数据
    public static class AvgPriceBarData {
        private String fruitType;
        private BigDecimal avgPrice;
        private String quality; // 新增质量等级字段

        public String getFruitType() {
            return fruitType;
        }

        public void setFruitType(String fruitType) {
            this.fruitType = fruitType;
        }

        public BigDecimal getAvgPrice() {
            return avgPrice;
        }

        public void setAvgPrice(BigDecimal avgPrice) {
            this.avgPrice = avgPrice;
        }

        public String getQuality() {
            return quality;
        }

        public void setQuality(String quality) {
            this.quality = quality;
        }
    }

    /**
     * 销售额饼状图数据
     */
    @Data
    @AllArgsConstructor
    @NoArgsConstructor
    public static class SalesPieData {
        private String fruitType;       // 水果种类
        private BigDecimal amount;      // 销售额
        private BigDecimal percentage;  // 占比(%)
    }

    /**
     * 销售趋势数据（按日期）
     */
    @Data
    @AllArgsConstructor
    @NoArgsConstructor
    public static class SalesTrendData {
        private String date;            // 日期 yyyy-MM-dd
        private BigDecimal totalAmount; // 当日总销售额
        private Integer orderCount;     // 当日订单数
        private Integer totalSales;     // 当日总销量
    }

    /**
     * 汇总数据
     */
    @Data
    @AllArgsConstructor
    @NoArgsConstructor
    public static class SummaryData {
        private BigDecimal totalAmount;     // 总销售额
        private Integer totalOrders;        // 总订单数
        private Integer totalSales;         // 总销量
        private Integer fruitTypeCount;     // 水果种类数
    }

    /**
     * 饼状图数据（通用）
     */
    @Data
    @AllArgsConstructor
    @NoArgsConstructor
    public static class PieData {
        private String fruitType;       // 水果种类
        private Integer count;          // 数量
        private BigDecimal percentage;  // 占比(%)
    }

    /**
     * 仪表板完整数据
     */
    @Data
    @AllArgsConstructor
    @NoArgsConstructor
    public static class DashboardData {
        private SummaryData summary;                // 汇总数据
        private List<SalesTableData> salesTable;    // 销量统计表
        private List<SalesBarData> barData;         // 销量柱状图
        private List<SalesPieData> pieData;         // 销售额饼状图
        private List<PieData> saleCountPieData;     // 销量占比饼状图
        private List<PieData> viewCountPieData;     // 浏览量占比饼状图
        private List<PieData> collectCountPieData;  // 收藏量占比饼状图
        private List<SalesTrendData> trendData;     // 销售趋势
        private List<AvgPriceBarData> avgPriceBarData; // 新增平均价格柱状图数据
    }
}