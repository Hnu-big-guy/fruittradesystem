export interface SummaryData {
  totalAmount: number
  totalOrders: number
  totalSales: number
  fruitTypeCount: number
}

export interface SalesTableItem {
  fruitType: string
  totalSales: number
  totalAmount: number
  avgPrice: number
  orderCount: number
}

export interface BarDataItem {
  fruitType: string
  totalSales: number
  totalAmount: number
}

// 平均价格柱状图数据项
export interface AvgPriceBarDataItem {
  fruitType: string
  avgPrice: number
  quality: string // 新增质量等级字段
}

export interface PieDataItem {
  fruitType: string
  amount: number
  percentage: number
  count?: number // 新增count属性，用于销量、浏览量、收藏量等统计
}

export interface TrendDataItem {
  date: string
  totalAmount: number
  orderCount: number
  totalSales: number
}

export interface ApiResponse {
  code: number
  msg: string
  data: {
    summary: SummaryData
    salesTable: SalesTableItem[]
    barData: BarDataItem[]
    pieData: PieDataItem[]
    trendData: TrendDataItem[]
    avgPriceBarData: AvgPriceBarDataItem[] // 平均价格柱状图数据
  }
}