package com.js.fruit_trade_system.service;

import java.util.List;

import com.js.fruit_trade_system.dto.ChartQueryDTO;
import com.js.fruit_trade_system.vo.ChartDataVO.*;
import com.js.fruit_trade_system.vo.ChartDataVO.AvgPriceBarData;
import com.js.fruit_trade_system.vo.ChartDataVO.DashboardData;
import com.js.fruit_trade_system.vo.ChartDataVO.PieData;
import com.js.fruit_trade_system.vo.ChartDataVO.SalesBarData;
import com.js.fruit_trade_system.vo.ChartDataVO.SalesPieData;
import com.js.fruit_trade_system.vo.ChartDataVO.SalesTableData;
import com.js.fruit_trade_system.vo.ChartDataVO.SalesTrendData;
import com.js.fruit_trade_system.vo.ChartDataVO.SummaryData;

/**
 * 图表服务接口
 */
public interface ChartService {

    List<SalesTableData> getSalesTableData(ChartQueryDTO query);

    List<SalesBarData> getSalesBarData(ChartQueryDTO query);

    List<SalesPieData> getPieData(ChartQueryDTO query);

    List<SalesTrendData> getTrendData(ChartQueryDTO query);

    SummaryData getSummaryData(ChartQueryDTO query);

    DashboardData getDashboardData(ChartQueryDTO query);

    List<String> getAllFruitTypes();

    List<PieData> getSaleCountPieData();

    List<PieData> getViewCountPieData();

    List<PieData> getCollectCountPieData();

    List<AvgPriceBarData> getAvgPriceBarData(ChartQueryDTO query);
}