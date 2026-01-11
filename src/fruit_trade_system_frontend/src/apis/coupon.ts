import request from '../utils/request'
import type { CouponListResponse, CouponCountResponse } from '@/types/couponType'

export const couponApi = {
  // 获取用户优惠券列表
  getCouponList: (status?: number): Promise<CouponListResponse> => {
    const params = status ? { status } : {}
    return request.get('/api/coupon/list', { params })
  },

  // 获取可用优惠券数量
  getCouponCount: (): Promise<CouponCountResponse> => {
    return request.get('/api/coupon/count')
  }
}