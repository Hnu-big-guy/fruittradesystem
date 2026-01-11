package com.js.fruit_trade_system.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import com.js.fruit_trade_system.vo.ChartDataVO.AvgPriceBarData;
import com.js.fruit_trade_system.vo.ChartDataVO.PieData;
import com.js.fruit_trade_system.vo.ChartDataVO.SalesBarData;
import com.js.fruit_trade_system.vo.ChartDataVO.SalesPieData;
import com.js.fruit_trade_system.vo.ChartDataVO.SalesTableData;
import com.js.fruit_trade_system.vo.ChartDataVO.SalesTrendData;
import com.js.fruit_trade_system.vo.ChartDataVO.SummaryData;

/**
 * 图表数据Mapper
 */
@Mapper
public interface ChartMapper {

    /**
     * 获取所有水果种类
     */
    List<String> getAllFruitTypes();

    /**
     * 获取销量统计表数据
     */
    List<SalesTableData> getSalesTableData(
            @Param("startDate") String startDate,
            @Param("endDate") String endDate,
            @Param("fruitType") String fruitType
    );

    /**
     * 获取销量柱状图数据
     */
    List<SalesBarData> getSalesBarData(
            @Param("startDate") String startDate,
            @Param("endDate") String endDate
    );

    /**
     * 获取平均价格柱状图数据
     */
    List<AvgPriceBarData> getAvgPriceBarData(
            @Param("startDate") String startDate,
            @Param("endDate") String endDate
    );

    /**
     * 获取销售额饼状图数据
     */
    List<SalesPieData> getSalesPieData(
            @Param("startDate") String startDate,
            @Param("endDate") String endDate
    );

    /**
     * 获取销售趋势数据
     */
    List<SalesTrendData> getSalesTrendData(
            @Param("startDate") String startDate,
            @Param("endDate") String endDate,
            @Param("fruitType") String fruitType
    );

    /**
     * 获取汇总数据
     */
    SummaryData getSummaryData(
            @Param("startDate") String startDate,
            @Param("endDate") String endDate
    );

    /**
     * 获取销量占比饼状图数据
     */
    List<PieData> getSaleCountPieData();

    /**
     * 获取浏览量占比饼状图数据
     */
    List<PieData> getViewCountPieData();

    /**
     * 获取收藏量占比饼状图数据
     */
    List<PieData> getCollectCountPieData();
}