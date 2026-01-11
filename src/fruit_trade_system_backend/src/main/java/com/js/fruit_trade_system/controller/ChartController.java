package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.ChartQueryDTO;
import com.js.fruit_trade_system.service.ChartService;
import com.js.fruit_trade_system.vo.ChartDataVO.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 数据图表控制器
 */
@RestController
@RequestMapping("/api/chart")
public class ChartController {

    @Autowired
    private ChartService chartService;

    /**
     * 获取仪表板数据
     */
    @GetMapping("/dashboard")
    public Result getDashboard(
            @RequestParam(required = false) String startDate,
            @RequestParam(required = false) String endDate,
            @RequestParam(required = false) String fruitType,
            @RequestParam(required = false) String timeRange) {
        ChartQueryDTO query = new ChartQueryDTO();
        query.setStartDate(startDate);
        query.setEndDate(endDate);
        query.setFruitType(fruitType);
        query.setTimeRange(timeRange);
        return Result.success(chartService.getDashboardData(query));
    }

    /**
     * 获取汇总数据
     */
    @GetMapping("/summary")
    public Result getSummary(
            @RequestParam(required = false) String startDate,
            @RequestParam(required = false) String endDate,
            @RequestParam(required = false) String timeRange) {
        ChartQueryDTO query = new ChartQueryDTO();
        query.setStartDate(startDate);
        query.setEndDate(endDate);
        query.setTimeRange(timeRange);
        return Result.success(chartService.getSummaryData(query));
    }

    /**
     * 获取销量统计表
     */
    @GetMapping("/sales-table")
    public Result getSalesTable(
            @RequestParam(required = false) String startDate,
            @RequestParam(required = false) String endDate,
            @RequestParam(required = false) String fruitType,
            @RequestParam(required = false) String timeRange) {
        ChartQueryDTO query = new ChartQueryDTO();
        query.setStartDate(startDate);
        query.setEndDate(endDate);
        query.setFruitType(fruitType);
        query.setTimeRange(timeRange);
        return Result.success(chartService.getSalesTableData(query));
    }

    /**
     * 获取销量柱状图
     */
    @GetMapping("/bar")
    public Result getBar(
            @RequestParam(required = false) String startDate,
            @RequestParam(required = false) String endDate,
            @RequestParam(required = false) String timeRange) {
        ChartQueryDTO query = new ChartQueryDTO();
        query.setStartDate(startDate);
        query.setEndDate(endDate);
        query.setTimeRange(timeRange);
        return Result.success(chartService.getSalesBarData(query));
    }

    /**
     * 获取销售额饼状图
     */
    @GetMapping("/pie")
    public Result getPie(
            @RequestParam(required = false) String startDate,
            @RequestParam(required = false) String endDate,
            @RequestParam(required = false) String timeRange) {
        ChartQueryDTO query = new ChartQueryDTO();
        query.setStartDate(startDate);
        query.setEndDate(endDate);
        query.setTimeRange(timeRange);
        return Result.success(chartService.getPieData(query));
    }

    /**
     * 获取销售趋势
     */
    @GetMapping("/trend")
    public Result getTrend(
            @RequestParam(required = false) String startDate,
            @RequestParam(required = false) String endDate,
            @RequestParam(required = false) String fruitType,
            @RequestParam(required = false) String timeRange) {
        ChartQueryDTO query = new ChartQueryDTO();
        query.setStartDate(startDate);
        query.setEndDate(endDate);
        query.setFruitType(fruitType);
        query.setTimeRange(timeRange);
        return Result.success(chartService.getTrendData(query));
    }

    /**
     * 获取水果种类列表
     */
    @GetMapping("/fruit-types")
    public Result getFruitTypes() {
        return Result.success(chartService.getAllFruitTypes());
    }
}