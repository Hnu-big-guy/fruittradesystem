import request from '../utils/request'

import type { FavoriteItem } from '@/types/favoriteType'

export const favoriteApi = {
  // 添加收藏
  addFavorite: (fruitId: number): Promise<any> => {
    return request.post(`/favorite/add/${fruitId}`)
  },

  // 取消收藏
  removeFavorite: (fruitId: number): Promise<any> => {
    return request.delete(`/favorite/remove/${fruitId}`)
  },

  // 检查是否已收藏
  checkFavorite: (fruitId: number): Promise<any> => {
    return request.get(`/favorite/check/${fruitId}`)
  },

  // 获取用户收藏列表
  getFavoriteList: (): Promise<{ code: number; msg: string; data: FavoriteItem[] }> => {
    return request.get('/favorite/list')
  },

  // 获取收藏数量
  getFavoriteCount: (): Promise<{ code: number; msg: string; data: number }> => {
    return request.get('/favorite/count')
  },

  // 获取商品被收藏数量
  getFruitFavoriteCount: (fruitId: number): Promise<{ code: number; msg: string; data: number }> => {
    return request.get(`/favorite/fruit-count/${fruitId}`)
  }
}