import { defineStore } from 'pinia'
import { ref } from 'vue'
import type { Coupon } from '@/types/couponType'
import { couponApi } from '@/apis/coupon'

export const useCouponStore = defineStore('coupon', () => {
  const coupons = ref<Coupon[]>([])
  const availableCoupons = ref<Coupon[]>([])
  const loading = ref(false)
  const error = ref('')

  // 获取优惠券列表
  const fetchCoupons = async (status?: number): Promise<boolean> => {
    loading.value = true
    error.value = ''
    try {
      const response = await couponApi.getCouponList(status)
      if (response.code === 1 && response.data) {
        coupons.value = response.data
        // 过滤出可用优惠券（未使用且在有效期内）
        availableCoupons.value = response.data.filter(coupon => 
          coupon.status === 1 && new Date(coupon.expireTime) > new Date()
        )
        return true
      } else {
        error.value = response.msg || '获取优惠券列表失败'
        return false
      }
    } catch (err: any) {
      error.value = err.response?.data?.msg || err.message || '网络错误'
      return false
    } finally {
      loading.value = false
    }
  }

  // 获取可用优惠券数量
  const fetchCouponCount = async (): Promise<number> => {
    try {
      const response = await couponApi.getCouponCount()
      if (response.code === 1) {
        return response.data
      }
      return 0
    } catch (error) {
      console.error('获取优惠券数量失败:', error)
      return 0
    }
  }

  // 清除错误
  const clearError = () => {
    error.value = ''
  }

  return {
    coupons,
    availableCoupons,
    loading,
    error,
    fetchCoupons,
    fetchCouponCount,
    clearError
  }
})