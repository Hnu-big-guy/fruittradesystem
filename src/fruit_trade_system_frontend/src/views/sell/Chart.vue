<template>
  <div class="chart-container">
    <!-- 页面标题 -->
    <div class="page-header">
      <h2 class="page-title">
        <el-icon><DataAnalysis /></el-icon>
        数据分析中心
      </h2>
      <p class="page-desc">实时掌握销售动态，助力经营决策</p>
    </div>

    <!-- 新增商品信息标题和饼状图 -->
    <div class="chart-section" style="margin-bottom: 16px;">
      <div class="section-header">
        <h3 class="section-title">商品信息</h3>
        <!-- 移除分类选择器，后面重新添加 -->
      </div>
      <div class="chart-box-three">
        <div class="chart-item">
          <div class="chart-title-small">
            <el-icon><PieChart /></el-icon>
            销量占比分布
          </div>
          <div ref="saleCountPieChartRef" class="chart-area-medium"></div>
        </div>
        <div class="chart-item">
          <div class="chart-title-small">
            <el-icon><View /></el-icon>
            浏览量占比分布
          </div>
          <div ref="viewCountPieChartRef" class="chart-area-medium"></div>
        </div>
        <div class="chart-item">
          <div class="chart-title-small">
            <el-icon><StarFilled /></el-icon>
            收藏量占比分布
          </div>
          <div ref="collectCountPieChartRef" class="chart-area-medium"></div>
        </div>
      </div>
      <!-- 添加分类选择器，移到饼状图下面 -->
      <div class="chart-controls" style="margin: 16px 0;">
        <el-radio-group v-model="avgPriceDisplayType" @change="renderAvgPriceBarChart">
          <el-radio-button value="excellent">优秀</el-radio-button>
          <el-radio-button value="good">良好</el-radio-button>
          <el-radio-button value="fair">一般</el-radio-button>
          <el-radio-button value="poor">较差</el-radio-button>
          <el-radio-button value="bad">差</el-radio-button>
        </el-radio-group>
      </div>
      <!-- 平均价格柱状图移到饼状图下方 -->
      <!-- 平均价格柱状图 -->
      <div class="chart-item-full">
        <div class="chart-title-small">
          <el-icon><Histogram /></el-icon>
          平均价格分布
        </div>
        <div ref="avgPriceBarChartRef" class="chart-area-large"></div>
      </div>
    </div>

    <!-- 顶部筛选栏 -->
    <el-card shadow="never" class="filter-card">
      <div class="filter-content">
        <div class="filter-left">
          <span class="filter-label">时间范围：</span>
          <el-radio-group v-model="timeRange" @change="handleTimeRangeChange" :disabled="loading">
            <el-radio-button value="">全部</el-radio-button>
            <el-radio-button value="week">近一周</el-radio-button>
            <el-radio-button value="month">近一月</el-radio-button>
            <el-radio-button value="quarter">近三月</el-radio-button>
          </el-radio-group>
        </div>
        <div class="filter-right">
          <el-date-picker
              v-model="dateRange"
              type="daterange"
              range-separator="至"
              start-placeholder="开始日期"
              end-placeholder="结束日期"
              format="YYYY-MM-DD"
              value-format="YYYY-MM-DD"
              @change="fetchData"
              :disabled="loading"
              style="width: 260px;"
          />
          <el-button type="primary" @click="fetchData" :loading="loading">
            <el-icon v-if="!loading"><Refresh /></el-icon>
            {{ loading ? '加载中' : '刷新数据' }}
          </el-button>
        </div>
      </div>
    </el-card>

    <!-- 订单信息区域 -->
    <div class="order-info-section">
      <div class="section-title">
        <el-icon :size="20"><Document /></el-icon>
        <span>订单信息</span>
      </div>

    <!-- 数据汇总卡片 -->
    <div class="summary-section">
      <el-row :gutter="16">
        <el-col :span="6">
          <div class="summary-card card-sales">
            <div class="card-icon-wrapper">
              <el-icon :size="28"><Money /></el-icon>
            </div>
            <div class="card-content">
              <div class="card-value">¥{{ formatNumber(summary.totalAmount) }}</div>
              <div class="card-label">总销售额</div>
            </div>
            <div class="card-decoration"></div>
          </div>
        </el-col>
        <el-col :span="6">
          <div class="summary-card card-orders">
            <div class="card-icon-wrapper">
              <el-icon :size="28"><Document /></el-icon>
            </div>
            <div class="card-content">
              <div class="card-value">{{ summary.totalOrders }}</div>
              <div class="card-label">总订单数</div>
            </div>
            <div class="card-decoration"></div>
          </div>
        </el-col>
        <el-col :span="6">
          <div class="summary-card card-quantity">
            <div class="card-icon-wrapper">
              <el-icon :size="28"><ShoppingCart /></el-icon>
            </div>
            <div class="card-content">
              <div class="card-value">{{ summary.totalSales }}</div>
              <div class="card-label">总销量(件)</div>
            </div>
            <div class="card-decoration"></div>
          </div>
        </el-col>
        <el-col :span="6">
          <div class="summary-card card-types">
            <div class="card-icon-wrapper">
              <el-icon :size="28"><Grid /></el-icon>
            </div>
            <div class="card-content">
              <div class="card-value">{{ summary.fruitTypeCount }}</div>
              <div class="card-label">水果种类</div>
            </div>
            <div class="card-decoration"></div>
          </div>
        </el-col>
      </el-row>
    </div>

    <!-- Tab切换区域 -->
    <el-card shadow="never" class="main-card">
      <el-tabs v-model="activeTab" class="chart-tabs">
        <el-tab-pane name="charts">
          <template #label>
            <span class="tab-label">
              <el-icon><PieChart /></el-icon>
              图表分析
            </span>
          </template>

          <!-- 图表内容 -->
          <div class="charts-content" v-loading="loading">
            <el-row :gutter="16">
              <!-- 销量柱状图 -->
              <el-col :span="12">
                <div class="chart-box">
                  <div class="chart-header">
                    <span class="chart-title">
                      <el-icon><Histogram /></el-icon>
                      各品类销量排行
                    </span>
                  </div>
                  <div ref="barChartRef" class="chart-area"></div>
                </div>
              </el-col>

              <!-- 销售额饼状图 -->
              <el-col :span="12">
                <div class="chart-box">
                  <div class="chart-header">
                    <span class="chart-title">
                      <el-icon><PieChart /></el-icon>
                      销售额占比分布
                    </span>
                  </div>
                  <div ref="pieChartRef" class="chart-area"></div>
                </div>
              </el-col>
            </el-row>

            <!-- 销售趋势折线图 -->
            <div class="chart-box" style="margin-top: 16px;">
              <div class="chart-header">
                <span class="chart-title">
                  <el-icon><TrendCharts /></el-icon>
                  销售趋势分析
                </span>
              </div>
              <div ref="trendChartRef" class="chart-area-large"></div>
            </div>
          </div>
        </el-tab-pane>

        <el-tab-pane name="table">
          <template #label>
            <span class="tab-label">
              <el-icon><List /></el-icon>
              销售明细
            </span>
          </template>

          <!-- 表格内容 -->
          <div class="table-content" v-loading="loading">
            <div class="table-header">
              <span class="table-title">销量明细统计</span>
              <el-button type="success" plain size="small" @click="exportTable">
                <el-icon><Download /></el-icon>
                导出数据
              </el-button>
            </div>

            <el-table
                :data="salesTable"
                stripe
                border
                style="width: 100%"
                :header-cell-style="{ background: '#f5f7fa', color: '#606266', fontWeight: '600' }"
            >
              <el-table-column type="index" label="排名" width="70" align="center">
                <template #default="scope">
                  <span :class="['rank-badge', getRankClass(scope.$index)]">
                    {{ scope.$index + 1 }}
                  </span>
                </template>
              </el-table-column>
              <el-table-column prop="fruitType" label="水果种类" width="120" align="center">
                <template #default="scope">
                  <el-tag type="success" effect="plain">{{ scope.row.fruitType }}</el-tag>
                </template>
              </el-table-column>
              <el-table-column prop="totalSales" label="总销量(件)" width="120" sortable align="center">
                <template #default="scope">
                  <span class="sales-num">{{ scope.row.totalSales }}</span>
                </template>
              </el-table-column>
              <el-table-column label="总销售额(元)" width="150" sortable sort-by="totalAmount" align="center">
                <template #default="scope">
                  <span class="amount-text">¥{{ formatNumber(scope.row.totalAmount) }}</span>
                </template>
              </el-table-column>
              <el-table-column label="平均单价(元)" width="130" align="center">
                <template #default="scope">
                  <span class="price-text">¥{{ Number(scope.row.avgPrice).toFixed(2) }}</span>
                </template>
              </el-table-column>
              <el-table-column prop="orderCount" label="订单数" width="100" sortable align="center" />
              <el-table-column label="销量占比" min-width="200">
                <template #default="scope">
                  <div class="progress-wrapper">
                    <el-progress
                        :percentage="calculatePercentage(scope.row.totalSales)"
                        :stroke-width="12"
                        :format="formatPercentage"
                        :color="getProgressColor(scope.$index)"
                    />
                  </div>
                </template>
              </el-table-column>
            </el-table>

            <!-- 表格底部统计 -->
            <div class="table-footer">
              <span>共 <b>{{ salesTable.length }}</b> 个品类</span>
              <span>总销量：<b>{{ getTotalSales() }}</b> 件</span>
              <span>总销售额：<b class="total-amount">¥{{ formatNumber(getTotalAmount()) }}</b></span>
            </div>
          </div>
        </el-tab-pane>
      </el-tabs>
    </el-card>
  </div> <!-- 订单信息区域闭合 -->
</div>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted, nextTick, watch } from 'vue'
import * as echarts from 'echarts'
import {
  Refresh, Money, Document, ShoppingCart, Grid,
  PieChart, Histogram, TrendCharts, List, Download, DataAnalysis, View, StarFilled
} from '@element-plus/icons-vue'
import request from '@/utils/request'
import { ElMessage } from 'element-plus'

// 类型定义
import type {
  SummaryData,
  SalesTableItem,
  BarDataItem,
  PieDataItem,
  TrendDataItem,
  ApiResponse,
  AvgPriceBarDataItem
}
from '@/types/chartType'

// 响应式数据
const loading = ref<boolean>(false)
const activeTab = ref<string>('charts')
const dateRange = ref<string[]>([])
const timeRange = ref<string>('month')
const avgPriceDisplayType = ref<string>('excellent') // 修改默认值为'excellent'，确保默认选中一个有效等级
const summary = ref<SummaryData>({
  totalAmount: 0,
  totalOrders: 0,
  totalSales: 0,
  fruitTypeCount: 0
})
const salesTable = ref<SalesTableItem[]>([])
const barData = ref<BarDataItem[]>([])
const pieData = ref<PieDataItem[]>([])
const trendData = ref<TrendDataItem[]>([])
const saleCountPieData = ref<PieDataItem[]>([])
const viewCountPieData = ref<PieDataItem[]>([])
const collectCountPieData = ref<PieDataItem[]>([])
const avgPriceBarData = ref<AvgPriceBarDataItem[]>([])

// 图表DOM引用
const barChartRef = ref<HTMLElement | null>(null)
const pieChartRef = ref<HTMLElement | null>(null)
const trendChartRef = ref<HTMLElement | null>(null)
const saleCountPieChartRef = ref<HTMLElement | null>(null)
const viewCountPieChartRef = ref<HTMLElement | null>(null)
const collectCountPieChartRef = ref<HTMLElement | null>(null)
const avgPriceBarChartRef = ref<HTMLElement | null>(null)
// 删除等级图DOM引用
// const qualityBarChartRef = ref<HTMLElement | null>(null) // 等级图DOM引用

// 图表实例
let barChart: echarts.ECharts | null = null
let pieChart: echarts.ECharts | null = null
let trendChart: echarts.ECharts | null = null
let saleCountPieChart: echarts.ECharts | null = null
let viewCountPieChart: echarts.ECharts | null = null
let collectCountPieChart: echarts.ECharts | null = null
let avgPriceBarChart: echarts.ECharts | null = null
// 删除等级图实例
// let qualityBarChart: echarts.ECharts | null = null // 等级图实例

// 进度条颜色
const progressColors = ['#667eea', '#f5576c', '#4facfe', '#43e97b', '#fa709a', '#ffd93d', '#6bcf7f', '#a855f7']

const getProgressColor = (index: number): string => {
  return progressColors[index % progressColors.length] || ''
}

const getRankClass = (index: number): string => {
  if (index === 0) return 'rank-1'
  if (index === 1) return 'rank-2'
  if (index === 2) return 'rank-3'
  return ''
}

// 格式化数字
const formatNumber = (num: number | string | undefined | null): string => {
  return Number(num || 0).toLocaleString('zh-CN', {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2
  })
}

// 格式化百分比
const formatPercentage = (percentage: number): string => {
  return percentage.toFixed(1) + '%'
}

// 计算销量占比
const calculatePercentage = (sales: number): number => {
  const total = salesTable.value.reduce((sum, item) => sum + item.totalSales, 0)
  return total > 0 ? (sales / total) * 100 : 0
}

// 获取总销量
const getTotalSales = (): number => {
  return salesTable.value.reduce((sum, item) => sum + item.totalSales, 0)
}

// 获取总销售额
const getTotalAmount = (): number => {
  return salesTable.value.reduce((sum, item) => sum + Number(item.totalAmount), 0)
}

// 导出表格
const exportTable = (): void => {
  ElMessage.success('导出功能开发中...')
}

// 处理时间范围变化
const handleTimeRangeChange = (): void => {
  dateRange.value = []
  fetchData()
}

// 获取数据
const fetchData = async (): Promise<void> => {
    if (loading.value) return

    loading.value = true
    try {
      const params: Record<string, string> = {}

      if (dateRange.value && dateRange.value.length === 2) {
        params.startDate = dateRange.value[0] || ''
        params.endDate = dateRange.value[1] || ''
      } else if (timeRange.value) {
        params.timeRange = timeRange.value
      }

      const res = await request.get('/api/chart/dashboard', { params }) as ApiResponse

      if (res.code === 1 && res.data) {
        const data = res.data
        summary.value = data.summary || { totalAmount: 0, totalOrders: 0, totalSales: 0, fruitTypeCount: 0 }
        salesTable.value = data.salesTable || []
        barData.value = data.barData || []
        pieData.value = data.pieData || []
        trendData.value = data.trendData || []
        saleCountPieData.value = data.saleCountPieData || []
        viewCountPieData.value = data.viewCountPieData || []
        collectCountPieData.value = data.collectCountPieData || []
        avgPriceBarData.value = data.avgPriceBarData || []

        await nextTick()
        if (activeTab.value === 'charts') {
          renderBarChart()
          renderPieChart()
          renderTrendChart()
        }
        // 始终渲染商品信息图表
        renderSaleCountPieChart()
        renderViewCountPieChart()
        renderCollectCountPieChart()
        // 删除渲染等级图的调用
        // renderQualityBarChart() // 渲染等级图
        renderAvgPriceBarChart()
      }
    } catch (error) {
      console.error('获取数据失败:', error)
      ElMessage.error('获取数据失败，请稍后重试')
    } finally {
      loading.value = false
    }
  }

// 窗口大小变化时重绘
const handleResize = (): void => {
  barChart?.resize()
  pieChart?.resize()
  trendChart?.resize()
  saleCountPieChart?.resize()
  viewCountPieChart?.resize()
  collectCountPieChart?.resize()
  avgPriceBarChart?.resize()
  // 删除等级图resize调用
  // qualityBarChart?.resize() // 等级图重绘
}

onMounted(() => {
  fetchData()
  window.addEventListener('resize', handleResize)
})

onUnmounted(() => {
  window.removeEventListener('resize', handleResize)
  barChart?.dispose()
  pieChart?.dispose()
  trendChart?.dispose()
  saleCountPieChart?.dispose()
  viewCountPieChart?.dispose()
  collectCountPieChart?.dispose()
  avgPriceBarChart?.dispose()
  // 删除等级图dispose调用
  // qualityBarChart?.dispose() // 销毁等级图实例
})

// 监听tab切换，渲染图表
watch(activeTab, async (newVal) => {
  if (newVal === 'charts') {
    await nextTick()
    renderBarChart()
    renderPieChart()
    renderTrendChart()
  }
})

// 渲染柱状图
const renderBarChart = (): void => {
  if (!barChartRef.value) return
  if (!barChart) {
    barChart = echarts.init(barChartRef.value)
  }

  const option: echarts.EChartsOption = {
    tooltip: {
      trigger: 'axis',
      backgroundColor: 'rgba(255, 255, 255, 0.9)',
      borderColor: '#eee',
      borderWidth: 1,
      textStyle: { color: '#333' },
      formatter: (params: unknown) => {
        const p = params as { name: string; value: number }[]
        const data = p[0]
        return `<div style="font-weight:600;margin-bottom:4px;">${data!.name}</div>销量: <span style="color:#667eea;font-weight:600;">${data!.value}</span> 件`
      }
    },
    grid: { left: '3%', right: '4%', bottom: '12%', top: '8%', containLabel: true },
    xAxis: {
      type: 'category',
      data: barData.value.map((d) => d.fruitType),
      axisLabel: { rotate: 30, fontSize: 11, color: '#666' },
      axisLine: { lineStyle: { color: '#ddd' } }
    },
    yAxis: {
      type: 'value',
      name: '销量(件)',
      nameTextStyle: { color: '#999', fontSize: 11 },
      axisLine: { show: false },
      splitLine: { lineStyle: { color: '#f0f0f0' } }
    },
    series: [
      {
        type: 'bar',
        data: barData.value.map((d) => d.totalSales),
        barWidth: '50%',
        itemStyle: {
          borderRadius: [6, 6, 0, 0],
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: '#667eea' },
            { offset: 1, color: '#764ba2' }
          ])
        },
        emphasis: {
          itemStyle: {
            color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: '#764ba2' },
              { offset: 1, color: '#667eea' }
            ])
          }
        }
      }
    ]
  }
  barChart.setOption(option)
}

// 渲染销售额饼状图
const renderPieChart = (): void => {
  if (!pieChartRef.value) return
  if (!pieChart) {
    pieChart = echarts.init(pieChartRef.value)
  }

  const colors = ['#667eea', '#f5576c', '#4facfe', '#43e97b', '#fa709a', '#ffd93d', '#6bcf7f', '#a855f7']

  const option: echarts.EChartsOption = {
    tooltip: {
      backgroundColor: 'rgba(255, 255, 255, 0.9)',
      borderColor: '#eee',
      borderWidth: 1,
      textStyle: { color: '#333' },
      formatter: (params: unknown) => {
        const p = params as { name: string; value: number; percent: number }
        return `<div style="font-weight:600;margin-bottom:4px;">${p.name}</div>销售额: <span style="color:#f5576c;font-weight:600;">¥${Number(p.value).toLocaleString()}</span><br/>占比: <span style="font-weight:600;">${p.percent}%</span>`
      }
    },
    legend: {
      orient: 'vertical',
      left: '5%',
      top: 'center',
      itemGap: 12,
      textStyle: { fontSize: 12, color: '#666' }
    },
    series: [
      {
        type: 'pie',
        radius: ['45%', '70%'],
        center: ['60%', '50%'],
        avoidLabelOverlap: true,
        itemStyle: {
          borderRadius: 8,
          borderColor: '#fff',
          borderWidth: 2
        },
        label: {
          show: true,
          formatter: '{b}\n{d}%',
          fontSize: 11,
          color: '#666'
        },
        labelLine: { length: 12, length2: 8 },
        data: pieData.value.map((d, i) => ({
          name: d.fruitType,
          value: d.amount,
          itemStyle: { color: colors[i % colors.length] }
        }))
      }
    ]
  }
  pieChart.setOption(option)
}

// 渲染销量占比饼图
const renderSaleCountPieChart = (): void => {
  if (!saleCountPieChartRef.value) return
  if (!saleCountPieChart) {
    saleCountPieChart = echarts.init(saleCountPieChartRef.value)
  }

  const colors = ['#667eea', '#f5576c', '#4facfe', '#43e97b', '#fa709a', '#ffd93d', '#6bcf7f', '#a855f7']

  const option: echarts.EChartsOption = {
    tooltip: {
      backgroundColor: 'rgba(255, 255, 255, 0.9)',
      borderColor: '#eee',
      borderWidth: 1,
      textStyle: { color: '#333' },
      formatter: (params: unknown) => {
        const p = params as { name: string; value: number; percent: number }
        return `<div style="font-weight:600;margin-bottom:4px;">${p.name}</div>销量: <span style="color:#667eea;font-weight:600;">${p.value}</span> 件<br/>占比: <span style="font-weight:600;">${p.percent}%</span>`
      }
    },
    legend: {
      orient: 'vertical',
      left: '5%',
      top: 'center',
      itemGap: 8,
      textStyle: { fontSize: 11, color: '#666' }
    },
    series: [
      {
        type: 'pie',
        radius: ['45%', '70%'],
        center: ['60%', '50%'],
        avoidLabelOverlap: true,
        itemStyle: {
          borderRadius: 6,
          borderColor: '#fff',
          borderWidth: 2
        },
        label: {
          show: true,
          formatter: '{b}\n{d}%',
          fontSize: 10,
          color: '#666'
        },
        labelLine: { length: 10, length2: 6 },
        data: saleCountPieData.value.map((d, i) => ({
          name: d.fruitType,
          value: d.count,
          itemStyle: { color: colors[i % colors.length] }
        }))
      }
    ]
  }
  saleCountPieChart.setOption(option)
}

// 渲染浏览量占比饼图
const renderViewCountPieChart = (): void => {
  if (!viewCountPieChartRef.value) return
  if (!viewCountPieChart) {
    viewCountPieChart = echarts.init(viewCountPieChartRef.value)
  }

  const colors = ['#667eea', '#f5576c', '#4facfe', '#43e97b', '#fa709a', '#ffd93d', '#6bcf7f', '#a855f7']

  const option: echarts.EChartsOption = {
    tooltip: {
      backgroundColor: 'rgba(255, 255, 255, 0.9)',
      borderColor: '#eee',
      borderWidth: 1,
      textStyle: { color: '#333' },
      formatter: (params: unknown) => {
        const p = params as { name: string; value: number; percent: number }
        return `<div style="font-weight:600;margin-bottom:4px;">${p.name}</div>浏览量: <span style="color:#4facfe;font-weight:600;">${p.value}</span> 次<br/>占比: <span style="font-weight:600;">${p.percent}%</span>`
      }
    },
    legend: {
      orient: 'vertical',
      left: '5%',
      top: 'center',
      itemGap: 8,
      textStyle: { fontSize: 11, color: '#666' }
    },
    series: [
      {
        type: 'pie',
        radius: ['45%', '70%'],
        center: ['60%', '50%'],
        avoidLabelOverlap: true,
        itemStyle: {
          borderRadius: 6,
          borderColor: '#fff',
          borderWidth: 2
        },
        label: {
          show: true,
          formatter: '{b}\n{d}%',
          fontSize: 10,
          color: '#666'
        },
        labelLine: { length: 10, length2: 6 },
        data: viewCountPieData.value.map((d, i) => ({
          name: d.fruitType,
          value: d.count,
          itemStyle: { color: colors[i % colors.length] }
        }))
      }
    ]
  }
  viewCountPieChart.setOption(option)
}

// 渲染收藏量占比饼图
const renderCollectCountPieChart = (): void => {
  if (!collectCountPieChartRef.value) return
  if (!collectCountPieChart) {
    collectCountPieChart = echarts.init(collectCountPieChartRef.value)
  }

  const colors = ['#667eea', '#f5576c', '#4facfe', '#43e97b', '#fa709a', '#ffd93d', '#6bcf7f', '#a855f7']

  const option: echarts.EChartsOption = {
    tooltip: {
      backgroundColor: 'rgba(255, 255, 255, 0.9)',
      borderColor: '#eee',
      borderWidth: 1,
      textStyle: { color: '#333' },
      formatter: (params: unknown) => {
        const p = params as { name: string; value: number; percent: number }
        return `<div style="font-weight:600;margin-bottom:4px;">${p.name}</div>收藏量: <span style="color:#fa709a;font-weight:600;">${p.value}</span> 次<br/>占比: <span style="font-weight:600;">${p.percent}%</span>`
      }
    },
    legend: {
      orient: 'vertical',
      left: '5%',
      top: 'center',
      itemGap: 8,
      textStyle: { fontSize: 11, color: '#666' }
    },
    series: [
      {
        type: 'pie',
        radius: ['45%', '70%'],
        center: ['60%', '50%'],
        avoidLabelOverlap: true,
        itemStyle: {
          borderRadius: 6,
          borderColor: '#fff',
          borderWidth: 2
        },
        label: {
          show: true,
          formatter: '{b}\n{d}%',
          fontSize: 10,
          color: '#666'
        },
        labelLine: { length: 10, length2: 6 },
        data: collectCountPieData.value.map((d, i) => ({
          name: d.fruitType,
          value: d.count,
          itemStyle: { color: colors[i % colors.length] }
        }))
      }
    ]
  }
  collectCountPieChart.setOption(option)
}

// 渲染趋势图
const renderTrendChart = (): void => {
  if (!trendChartRef.value) return
  if (!trendChart) {
    trendChart = echarts.init(trendChartRef.value)
  }

  const option: echarts.EChartsOption = {
    tooltip: {
      trigger: 'axis',
      backgroundColor: 'rgba(255, 255, 255, 0.9)',
      borderColor: '#eee',
      borderWidth: 1,
      textStyle: { color: '#333' },
      axisPointer: { type: 'cross' }
    },
    legend: {
      data: ['销售额', '订单数'],
      top: 5,
      textStyle: { fontSize: 12, color: '#666' }
    },
    grid: { left: '3%', right: '4%', bottom: '12%', top: '15%', containLabel: true },
    xAxis: {
      type: 'category',
      data: trendData.value.map((d) => d.date),
      axisLabel: { rotate: 45, fontSize: 10, color: '#666' },
      axisLine: { lineStyle: { color: '#ddd' } }
    },
    yAxis: [
      {
        type: 'value',
        name: '销售额(元)',
        position: 'left',
        nameTextStyle: { color: '#999', fontSize: 11 },
        axisLine: { show: false },
        splitLine: { lineStyle: { color: '#f0f0f0' } }
      },
      {
        type: 'value',
        name: '订单数',
        position: 'right',
        nameTextStyle: { color: '#999', fontSize: 11 },
        axisLine: { show: false },
        splitLine: { show: false }
      }
    ],
    series: [
      {
        name: '销售额',
        type: 'line',
        smooth: true,
        symbol: 'circle',
        symbolSize: 6,
        data: trendData.value.map((d) => d.totalAmount),
        lineStyle: { width: 3, color: '#667eea' },
        itemStyle: { color: '#667eea' },
        areaStyle: {
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: 'rgba(102, 126, 234, 0.3)' },
            { offset: 1, color: 'rgba(102, 126, 234, 0.02)' }
          ])
        }
      },
      {
        name: '订单数',
        type: 'bar',
        yAxisIndex: 1,
        barWidth: '40%',
        data: trendData.value.map((d) => d.orderCount),
        itemStyle: {
          color: 'rgba(245, 87, 108, 0.6)',
          borderRadius: [4, 4, 0, 0]
        }
      }
    ]
  }
  trendChart.setOption(option)
}

// 渲染平均价格柱状图
const renderAvgPriceBarChart = (): void => {
  if (!avgPriceBarChartRef.value) return
  if (!avgPriceBarChart) {
    avgPriceBarChart = echarts.init(avgPriceBarChartRef.value)
  }

  // 根据显示类型筛选数据
  let displayData = [...avgPriceBarData.value]
  // 根据选择的等级筛选数据
  displayData = displayData.filter(item => item.quality === avgPriceDisplayType.value)
  // 对筛选后的数据按平均价格降序排序
  displayData = displayData.sort((a, b) => b.avgPrice - a.avgPrice)

  const option: echarts.EChartsOption = {
    tooltip: {
      trigger: 'axis',
      backgroundColor: 'rgba(255, 255, 255, 0.9)',
      borderColor: '#eee',
      borderWidth: 1,
      textStyle: { color: '#333' },
      formatter: (params: unknown) => {
        const p = params as { name: string; value: number }[]
        const data = p[0]
        return `<div style="font-weight:600;margin-bottom:4px;">${data!.name}</div>平均价格: <span style="color:#67c23a;font-weight:600;">¥${Number(data!.value).toFixed(2)}</span>`
      }
    },
    grid: { left: '3%', right: '4%', bottom: '12%', top: '8%', containLabel: true },
    xAxis: {
      type: 'category',
      data: displayData.map((d) => d.fruitType),
      axisLabel: { rotate: 30, fontSize: 11, color: '#666' },
      axisLine: { lineStyle: { color: '#ddd' } }
    },
    yAxis: {
      type: 'value',
      name: '平均价格(元)',
      nameTextStyle: { color: '#999', fontSize: 11 },
      axisLine: { show: false },
      splitLine: { lineStyle: { color: '#f0f0f0' } }
    },
    series: [
      {
        type: 'bar',
        data: displayData.map((d) => d.avgPrice),
        barWidth: '50%',
        itemStyle: {
          borderRadius: [6, 6, 0, 0],
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: '#67c23a' },
            { offset: 1, color: '#85ce61' }
          ])
        },
        emphasis: {
          itemStyle: {
            color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: '#85ce61' },
              { offset: 1, color: '#67c23a' }
            ])
          }
        }
      }
    ]
  }
  avgPriceBarChart.setOption(option)
}

// 渲染等级图
// const renderQualityBarChart = (): void => {
//   if (!qualityBarChartRef.value) return
//   if (!qualityBarChart) {
//     qualityBarChart = echarts.init(qualityBarChartRef.value)
//   }
//   
//   // 准备数据：将相同quality的水果价格进行平均
//   const qualityDataMap = new Map<string, { totalPrice: number; count: number }>()
//   
//   avgPriceBarData.value.forEach(item => {
//     if (!qualityDataMap.has(item.quality)) {
//       qualityDataMap.set(item.quality, { totalPrice: 0, count: 0 })
//     }
//     
//     const qualityEntry = qualityDataMap.get(item.quality)!;
//     qualityEntry.totalPrice += item.avgPrice * 1000 // 使用放大1000倍的值避免小数精度问题
//     qualityEntry.count++
//   })
//   
//   // 初始化所有等级，即使没有数据也要显示
//   const allQualities = ['excellent', 'good', 'fair', 'poor', 'bad'];
//   const qualityNames = { 'excellent': '优秀', 'good': '良好', 'fair': '一般', 'poor': '较差', 'bad': '差' };
//   
//   // 计算每个等级的平均价格
//   const finalQualityData = allQualities.map(quality => {
//     const entry = qualityDataMap.get(quality)
//     return {
//       name: qualityNames[quality as keyof typeof qualityNames],
//       value: entry ? Math.round(entry.totalPrice / entry.count) / 1000 : 0
//     }
//   })
//   
//   const option = {
//     tooltip: {
//       trigger: 'axis',
//       axisPointer: {
//         type: 'shadow'
//       },
//       formatter: '{b}: {c}元'
//     },
//     grid: {
//       left: '3%',
//       right: '4%',
//       bottom: '3%',
//       containLabel: true
//     },
//     xAxis: {
//       type: 'category',
//       data: finalQualityData.map(item => item.name),
//       axisLabel: {
//         interval: 0
//       }
//     },
//     yAxis: {
//       type: 'value',
//       name: '平均价格（元）',
//       axisLabel: {
//         formatter: '{value}元'
//       }
//     },
//     series: [
//       {
//         name: '平均价格',
//         type: 'bar',
//         data: finalQualityData.map(item => item.value),
//         itemStyle: {
//           color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
//             { offset: 0, color: '#83bff6' },
//             { offset: 0.5, color: '#188df0' },
//             { offset: 1, color: '#188df0' }
//           ])
//         },
//         emphasis: {
//           itemStyle: {
//             color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
//               { offset: 0, color: '#2378f7' },
//               { offset: 0.7, color: '#2378f7' },
//               { offset: 1, color: '#83bff6' }
//             ])
//           }
//         }
//       }
//     ]
//   }
//   
//   qualityBarChart.setOption(option)
// }
</script>

<style scoped>
.chart-container {
  padding: 20px;
  background: var(--bg-main);
  min-height: 100vh;
}

/* 页面标题 */
.page-header {
  margin-bottom: 20px;
}

.page-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 24px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 8px 0;
}

.page-desc {
  color: #909399;
  font-size: 14px;
  margin: 0;
}

/* 新增商品信息部分 */
.chart-section {
  background: #fff;
  border-radius: 10px;
  border: 1px solid #ebeef5;
  padding: 16px;
}

.section-header {
  margin-bottom: 16px;
}

.section-title {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin: 0;
}

.chart-box-three {
  display: flex;
  gap: 16px;
  flex-wrap: wrap;
}

.chart-item {
  flex: 1;
  min-width: 300px;
  background: #fafafa;
  border-radius: 8px;
  padding: 12px;
  border: 1px solid #f0f0f0;
}

.chart-title-small {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 13px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 10px;
}

.chart-area-medium {
  height: 200px;
  padding: 10px;
}

/* 筛选栏 */
.filter-card {
  margin-bottom: 16px;
  border-radius: 12px;
  border: none;
}

.filter-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 16px;
}

.filter-left {
  display: flex;
  align-items: center;
  gap: 12px;
}

.filter-label {
  color: #606266;
  font-size: 14px;
}

.filter-right {
  display: flex;
  align-items: center;
  gap: 12px;
}

/* 汇总卡片 */
.summary-section {
  margin-bottom: 16px;
}

.summary-card {
  position: relative;
  display: flex;
  align-items: center;
  padding: 20px;
  border-radius: 12px;
  overflow: hidden;
  transition: all 0.3s ease;
  cursor: pointer;
}

.summary-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 12px 24px rgba(0, 0, 0, 0.15);
}

.card-sales { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
.card-orders { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); }
.card-quantity { background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); }
.card-types { background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%); }

.card-icon-wrapper {
  width: 50px;
  height: 50px;
  background: rgba(255, 255, 255, 0.2);
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
}

.card-content {
  margin-left: 16px;
  color: #fff;
  z-index: 1;
}

.card-value {
  font-size: 24px;
  font-weight: 700;
  line-height: 1.2;
}

.card-label {
  font-size: 13px;
  opacity: 0.9;
  margin-top: 4px;
}

.card-decoration {
  position: absolute;
  right: -20px;
  bottom: -20px;
  width: 100px;
  height: 100px;
  background: rgba(255, 255, 255, 0.1);
  border-radius: 50%;
}

/* 主内容卡片 */
.main-card {
  border-radius: 12px;
  border: none;
}

.chart-tabs :deep(.el-tabs__header) {
  margin-bottom: 20px;
}

.chart-tabs :deep(.el-tabs__item) {
  font-size: 15px;
  height: 44px;
  line-height: 44px;
}

.tab-label {
  display: flex;
  align-items: center;
  gap: 6px;
}

/* 图表区域 */
.charts-content {
  min-height: 400px;
}

.chart-box {
  background: #fff;
  border-radius: 10px;
  border: 1px solid #ebeef5;
  overflow: hidden;
}

.chart-header {
  padding: 14px 16px;
  border-bottom: 1px solid #f0f0f0;
  background: #fafafa;
}

.chart-title {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  font-weight: 600;
  color: #303133;
}

.chart-area {
  height: 300px;
  padding: 10px;
}

.chart-area-large {
  height: 350px;
  padding: 10px;
}

/* 表格区域 */
.table-content {
  min-height: 400px;
}

.table-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;
}

.table-title {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
}

.rank-badge {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 24px;
  height: 24px;
  border-radius: 6px;
  font-size: 12px;
  font-weight: 600;
  color: #fff;
  background: #909399;
}

.rank-1 { background: linear-gradient(135deg, #ffd700 0%, #ffaa00 100%); }
.rank-2 { background: linear-gradient(135deg, #c0c0c0 0%, #a0a0a0 100%); }
.rank-3 { background: linear-gradient(135deg, #cd7f32 0%, #b5651d 100%); }

.sales-num {
  font-weight: 600;
  color: #409eff;
}

.amount-text {
  color: #f5576c;
  font-weight: 600;
}

.price-text {
  color: #67c23a;
}

.progress-wrapper {
  padding-right: 10px;
}

.table-footer {
  display: flex;
  justify-content: flex-end;
  gap: 24px;
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #ebeef5;
  font-size: 14px;
  color: #606266;
}

.table-footer b {
  color: #303133;
}

.total-amount {
  color: #f5576c !important;
  font-size: 16px;
}

:deep(.el-progress-bar__inner) {
  border-radius: 6px;
}



/* 新增订单信息区域样式 */
.order-info-section {
  background: #fff;
  border-radius: 10px;
  border: 1px solid #ebeef5;
  padding: 16px;
  margin-bottom: 16px;
}

.order-info-section .section-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 16px;
}
</style>

































