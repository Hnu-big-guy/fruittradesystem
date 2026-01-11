import { defineStore } from 'pinia'
import { adminApi } from '@/apis/admin'
import type { adminHandleData } from '@/types/adminType'
import type { ASDetail } from '@/types/afterSaleType'
import { requestUtils } from '@/utils/request'
interface AdminAfterSaleState {
  afterSaleList: ASDetail[]
  currentAfterSale: ASDetail | null
  loading: boolean
  error: string | null
  pagination: {
    currentPage: number
    pageSize: number
    total: number
  }
}

export const useAdminAfterSaleStore = defineStore('adminAfterSale', {
  state: (): AdminAfterSaleState => ({
    afterSaleList: [],
    currentAfterSale: null,
    loading: false,
    error: null,
    pagination: {
      currentPage: 1,
      pageSize: 10,
      total: 0
    }
  }),

  actions: {
    // 获取所有待审核的售后申请（status=1）
    async fetchPendingAfterSales(): Promise<boolean> {
      this.loading = true
      this.error = null
      try {
        const res = await adminApi.getAllAS()
        if (res.code === 200 || res.code === 0) {
          this.afterSaleList = res.data || []
          this.pagination.total = res.data?.length || 0
          return true
        } else {
          this.error = res.msg || '获取待审核售后申请失败'
          return false
        }
      } catch (error: any) {
        this.error = error.message || '获取待审核售后申请失败'
        return false
      } finally {
        this.loading = false
      }
    },

    // 获取所有售后列表（可按状态筛选）
    async fetchAllAfterSales(status?: number): Promise<boolean> {
      this.loading = true
      this.error = null
      
      try {
        requestUtils.clearCacheForUrl(`/admin/after-sale/list`)
        const res = await adminApi.getCustomerASList(status)
        if (res.code === 1) {
          this.afterSaleList = res.data.filter(item => {
            return item.status!==6
          })||[]
          this.pagination.total = res.data?.length || 0
          return true
        } else {
          this.error = res.msg || '获取售后列表失败'
          return false
        }
      } catch (error: any) {
        this.error = error.message || '获取售后列表失败'
        return false
      } finally {
        this.loading = false
      }
    },

    // 管理员审核售后
    async handleAfterSale(data: adminHandleData): Promise<boolean> {
      this.loading = true
      this.error = null
      try {
        const res = await adminApi.handleAS(data)
        if (res.code ===1) {
          return true
        } else {
          this.error = res.message || '处理失败'
          return false
        }
      } catch (error: any) {
        this.error = error.message || '处理售后失败'
        return false
      } finally {
        this.loading = false
      }
    },

    // 获取售后详情
    async fetchAfterSaleDetail(afterSaleId: number): Promise<ASDetail | null> {
      this.loading = true
      this.error = null
      try {
        // 先从列表中找到对应的售后
        const detail = this.afterSaleList.find(item => item.id === afterSaleId)
        if (detail) {
          this.currentAfterSale = detail
          return detail
        }
        return null
      } catch (error: any) {
        this.error = error.message || '获取售后详情失败'
        return null
      } finally {
        this.loading = false
      }
    },

    // 设置分页
    setPagination(currentPage: number, pageSize: number) {
      this.pagination.currentPage = currentPage
      this.pagination.pageSize = pageSize
    },

    // 清除错误
    clearError() {
      this.error = null
    },

    // 重置状态
    reset() {
      this.afterSaleList = []
      this.currentAfterSale = null
      this.error = null
      this.pagination = {
        currentPage: 1,
        pageSize: 10,
        total: 0
      }
    }
  },

  getters: {
    // 获取分页后的售后列表
    getPaginatedList: (state) => {
      const start = (state.pagination.currentPage - 1) * state.pagination.pageSize
      const end = start + state.pagination.pageSize
      return state.afterSaleList.slice(start, end)
    },

    // 根据状态筛选
    getAfterSaleByStatus: (state) => (status: number) => {
      return state.afterSaleList.filter(item => item.status === status)
    },

    // 统计各状态数量
    getStatusStats: (state) => {
      const stats = {
        1: 0, // 待商家审核
        2: 0, // 待管理员仲裁
        3: 0, // 退款处理中
        4: 0, // 已完成
        5: 0, // 已驳回
        6: 0, // 已取消
        7: 0  // 强制执行中
      };
      
      state.afterSaleList.forEach(item => {
        // 使用类型断言告诉 TypeScript 这是安全的
        const status = item.status as keyof typeof stats;
        if (stats[status] !== undefined) {
          stats[status] += 1;
        }
      });
      
      return stats;
    }
  }
})