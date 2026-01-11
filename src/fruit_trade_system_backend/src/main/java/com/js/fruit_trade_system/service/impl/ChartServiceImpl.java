package com.js.fruit_trade_system.service.impl;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.concurrent.TimeUnit;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.js.fruit_trade_system.dto.ChartQueryDTO;
import com.js.fruit_trade_system.mapper.ChartMapper;
import com.js.fruit_trade_system.service.ChartService;
import com.js.fruit_trade_system.util.RedisUtils;
import com.js.fruit_trade_system.vo.ChartDataVO.*;
import com.js.fruit_trade_system.vo.ChartDataVO.DashboardData;
import com.js.fruit_trade_system.vo.ChartDataVO.PieData;
import com.js.fruit_trade_system.vo.ChartDataVO.SalesBarData;
import com.js.fruit_trade_system.vo.ChartDataVO.SalesPieData;
import com.js.fruit_trade_system.vo.ChartDataVO.SalesTableData;
import com.js.fruit_trade_system.vo.ChartDataVO.SalesTrendData;
import com.js.fruit_trade_system.vo.ChartDataVO.SummaryData;

import static com.js.fruit_trade_system.util.RedisConstants.*;

@Service
public class ChartServiceImpl implements ChartService {

    @Autowired
    private ChartMapper chartMapper;

    @Autowired
    private RedisUtils redisUtils;

    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd");

    private void processTimeRange(ChartQueryDTO query) {
        if (query.getTimeRange() != null && !query.getTimeRange().isEmpty()) {
            LocalDate endDate = LocalDate.now();
            LocalDate startDate;

            switch (query.getTimeRange()) {
                case "week":
                    startDate = endDate.minusWeeks(1);
                    break;
                case "month":
                    startDate = endDate.minusMonths(1);
                    break;
                case "quarter":
                    startDate = endDate.minusMonths(3);
                    break;
                case "year":
                    startDate = endDate.minusYears(1);
                    break;
                default:
                    return;
            }

            query.setStartDate(startDate.format(DATE_FORMATTER));
            query.setEndDate(endDate.format(DATE_FORMATTER));
        }
    }

    @Override
    public List<SalesTableData> getSalesTableData(ChartQueryDTO query) {
        processTimeRange(query);
        // 构建缓存键
        String key = CHART_SALES_TABLE_KEY + query.getStartDate() + ":" + query.getEndDate() + ":" + (query.getFruitType() != null ? query.getFruitType() : "all");

        return redisUtils.queryListWithMutex(key, SalesTableData.class, () -> {
            return chartMapper.getSalesTableData(query.getStartDate(), query.getEndDate(), query.getFruitType());
        }, CHART_EXPIRE_MINUTES, TimeUnit.MINUTES);
    }

    @Override
    public List<SalesBarData> getSalesBarData(ChartQueryDTO query) {
        processTimeRange(query);
        // 构建缓存键
        String key = CHART_SALES_BAR_KEY + query.getStartDate() + ":" + query.getEndDate();

        return redisUtils.queryListWithMutex(key, SalesBarData.class, () -> {
            return chartMapper.getSalesBarData(query.getStartDate(), query.getEndDate());
        }, CHART_EXPIRE_MINUTES, TimeUnit.MINUTES);
    }

    @Override
    public List<SalesPieData> getPieData(ChartQueryDTO query) {
        processTimeRange(query);
        // 构建缓存键
        String key = CHART_SALES_PIE_KEY + query.getStartDate() + ":" + query.getEndDate();

        return redisUtils.queryListWithMutex(key, SalesPieData.class, () -> {
            return chartMapper.getSalesPieData(query.getStartDate(), query.getEndDate());
        }, CHART_EXPIRE_MINUTES, TimeUnit.MINUTES);
    }

    @Override
    public List<SalesTrendData> getTrendData(ChartQueryDTO query) {
        processTimeRange(query);
        // 构建缓存键
        String key = CHART_SALES_TREND_KEY + query.getStartDate() + ":" + query.getEndDate() + ":" + (query.getFruitType() != null ? query.getFruitType() : "all");

        return redisUtils.queryListWithMutex(key, SalesTrendData.class, () -> {
            return chartMapper.getSalesTrendData(query.getStartDate(), query.getEndDate(), query.getFruitType());
        }, CHART_EXPIRE_MINUTES, TimeUnit.MINUTES);
    }

    @Override
    public SummaryData getSummaryData(ChartQueryDTO query) {
        processTimeRange(query);
        // 构建缓存键
        String key = CHART_SUMMARY_KEY + query.getStartDate() + ":" + query.getEndDate();

        return redisUtils.queryWithMutex(CHART_SUMMARY_KEY, query.getStartDate() + ":" + query.getEndDate(), SummaryData.class, id -> {
            SummaryData summary = chartMapper.getSummaryData(query.getStartDate(), query.getEndDate());
            if (summary == null) {
                summary = new SummaryData(BigDecimal.ZERO, 0, 0, 0);
            }
            return summary;
        }, CHART_EXPIRE_MINUTES, TimeUnit.MINUTES);
    }

    @Override
    public List<PieData> getSaleCountPieData() {
        // 构建缓存键
        String key = CHART_SALE_COUNT_PIE_KEY;

        return redisUtils.queryListWithMutex(key, PieData.class, () -> {
            return chartMapper.getSaleCountPieData();
        }, CHART_EXPIRE_MINUTES, TimeUnit.MINUTES);
    }

    @Override
    public List<PieData> getViewCountPieData() {
        // 构建缓存键
        String key = CHART_VIEW_COUNT_PIE_KEY;

        return redisUtils.queryListWithMutex(key, PieData.class, () -> {
            return chartMapper.getViewCountPieData();
        }, CHART_EXPIRE_MINUTES, TimeUnit.MINUTES);
    }

    @Override
    public List<PieData> getCollectCountPieData() {
        // 构建缓存键
        String key = CHART_COLLECT_COUNT_PIE_KEY;

        return redisUtils.queryListWithMutex(key, PieData.class, () -> {
            return chartMapper.getCollectCountPieData();
        }, CHART_EXPIRE_MINUTES, TimeUnit.MINUTES);
    }

    @Override
    public List<AvgPriceBarData> getAvgPriceBarData(ChartQueryDTO query) {
        processTimeRange(query);
        // 构建缓存键
        String key = CHART_AVG_PRICE_BAR_KEY + query.getStartDate() + ":" + query.getEndDate();

        return redisUtils.queryListWithMutex(key, AvgPriceBarData.class, () -> {
            return chartMapper.getAvgPriceBarData(query.getStartDate(), query.getEndDate());
        }, CHART_EXPIRE_MINUTES, TimeUnit.MINUTES);
    }

    @Override
    public DashboardData getDashboardData(ChartQueryDTO query) {
        processTimeRange(query);
        // 构建缓存键
        String key = CHART_DASHBOARD_KEY + query.getStartDate() + ":" + query.getEndDate() + ":" + (query.getFruitType() != null ? query.getFruitType() : "all");

        return redisUtils.queryWithMutex(CHART_DASHBOARD_KEY, query.getStartDate() + ":" + query.getEndDate() + ":" + (query.getFruitType() != null ? query.getFruitType() : "all"), DashboardData.class, id -> {
            DashboardData dashboard = new DashboardData();
            dashboard.setSummary(getSummaryData(query));
            dashboard.setSalesTable(getSalesTableData(query));
            dashboard.setBarData(getSalesBarData(query));
            dashboard.setPieData(getPieData(query));
            dashboard.setSaleCountPieData(getSaleCountPieData());
            dashboard.setViewCountPieData(getViewCountPieData());
            dashboard.setCollectCountPieData(getCollectCountPieData());
            dashboard.setTrendData(getTrendData(query));
            dashboard.setAvgPriceBarData(getAvgPriceBarData(query));

            return dashboard;
        }, CHART_EXPIRE_MINUTES, TimeUnit.MINUTES);
    }

    @Override
    public List<String> getAllFruitTypes() {
        // 构建缓存键
        String key = CHART_FRUIT_TYPES_KEY;

        return redisUtils.queryListWithMutex(key, String.class, () -> {
            return chartMapper.getAllFruitTypes();
        }, CHART_EXPIRE_MINUTES, TimeUnit.MINUTES);
    }
}