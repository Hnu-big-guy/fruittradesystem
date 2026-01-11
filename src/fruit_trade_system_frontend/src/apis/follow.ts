import request from '../utils/request'

import type { FollowStats,FollowUser } from '@/types/followType'

export const followApi = {
  // 关注卖家
  addFollow: (sellerId: number): Promise<any> => {
    return request.post(`/follow/add/${sellerId}`)
  },

  // 取消关注
  removeFollow: (sellerId: number): Promise<any> => {
    return request.delete(`/follow/remove/${sellerId}`)
  },

  // 检查是否关注
  checkFollow: (sellerId: number): Promise<{ code: number; msg: string; data: boolean }> => {
    return request.get(`/follow/check/${sellerId}`)
  },

  // 获取关注列表
  getFollowingList: (): Promise<{ code: number; msg: string; data: FollowUser[] }> => {
    return request.get('/follow/following')
  },

  // 获取粉丝列表
  getFollowersList: (sellerId: number): Promise<{ code: number; msg: string; data: FollowUser[] }> => {
    return request.get(`/follow/followers/${sellerId}`)
  },

  // 获取关注统计
  getFollowStats: (): Promise<{ code: number; msg: string; data: FollowStats }> => {
    return request.get('/follow/stats')
  },

  // 获取粉丝数量
  getFollowerCount: (sellerId: number): Promise<{ code: number; msg: string; data: number }> => {
    return request.get(`/follow/follower-count/${sellerId}`)
  }
}