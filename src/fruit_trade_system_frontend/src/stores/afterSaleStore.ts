import { defineStore } from 'pinia'
import { afterSaleApi } from '@/apis/afterSale'
import type { createAS, sellerHandleAS } from '@/types/afterSaleType'
import { requestUtils } from '@/utils/request'
interface AfterSaleState {
  afterSaleList: any[]
  currentAfterSale: any | null
  loading: boolean
  error: string | null
}

export const useAfterSaleStore = defineStore('afterSale', {
  state: (): AfterSaleState => ({
    afterSaleList: [],
    currentAfterSale: null,
    loading: false,
    error: null
  }),

  actions: {
    // 检查是否可以申请售后
    async checkCanApply(orderItemId: number): Promise<boolean> {
      this.loading = true
      this.error = null
      try {
        const res = await afterSaleApi.checKApply(orderItemId)
        return res.data
      } catch (error: any) {
        this.error = error.message || '检查申请资格失败'
        return false
      } finally {
        this.loading = false
      }
    },

    // 创建售后申请
    async createAfterSale(data: createAS): Promise<string | null> {
      this.loading = true
      this.error = null
      try {
        const res = await afterSaleApi.createAS(data)
        return res.data // 返回售后申请号
      } catch (error: any) {
        this.error = error.message || '创建售后申请失败'
        return null
      } finally {
        this.loading = false
      }
    },

    // 获取买家售后列表
    async fetchCustomerList(userId: number, status?: number): Promise<boolean> {
      this.loading = true
      this.error = null
      try {
        const res = await afterSaleApi.getCustomerASList(userId, status)
        requestUtils.clearCacheForUrl('/after-sale/customer/list')
        this.afterSaleList = res.data
        return true
      } catch (error: any) {
        this.error = error.message || '获取售后列表失败'
        return false
      } finally {
        this.loading = false
      }
    },

    // 获取售后详情
    async fetchAfterSaleDetail(afterSaleNo: number): Promise<boolean> {
      this.loading = true
      this.error = null
      try {
        const res = await afterSaleApi.getASDetail(afterSaleNo)
        this.currentAfterSale = res.data
        return true
      } catch (error: any) {
        this.error = error.message || '获取售后详情失败'
        return false
      } finally {
        this.loading = false
      }
    },

    // 取消售后申请
    async cancelAfterSale(afterSaleNo: number, userId: number): Promise<boolean> {
      this.loading = true
      this.error = null
      try {
        const res = await afterSaleApi.cancelAS(afterSaleNo, userId)
        requestUtils.clearCacheForUrl('/after-sale/customer/list')
        return res.code === 200 || res.code === 0 
      } catch (error: any) {
        this.error = error.message || '取消售后申请失败'
        return false
      } finally {
        this.loading = false
      }
    },

    // 获取卖家售后列表
    async fetchSellerList(sellerId: number, status?: number): Promise<boolean> {
      this.loading = true
      this.error = null
      try {
        const res = await afterSaleApi.getSellerASList(sellerId, status)
        requestUtils.clearCacheForUrl('/after-sale/seller/list')
        this.afterSaleList = res.data
        console.log(res);
        
        return true
      } catch (error: any) {
        this.error = error.message || '获取卖家售后列表失败'
        return false
      } finally {
        this.loading = false
      }
    },

    // 商家处理售后
    async sellerHandleAfterSale(data: sellerHandleAS): Promise<boolean> {
      this.loading = true
      this.error = null
      try {
        await afterSaleApi.sellerHandleAS(data)
        requestUtils.clearCacheForUrl('/after-sale/seller/list')
        requestUtils.clearCacheForUrl('/after-sale/customer/list')
        return true
      } catch (error: any) {
        this.error = error.message || '处理售后失败'
        return false
      } finally {
        this.loading = false
      }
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
    }
  },

  getters: {
    // 根据状态获取售后列表
    getAfterSaleByStatus: (state) => (status: number) => {
      return state.afterSaleList.filter(item => item.status === status)
    },

    // 获取进行中的售后
    getProcessingAfterSales: (state) => {
      return state.afterSaleList.filter(item => [1, 2, 3, 4, 5].includes(item.status))
    }
  }
})