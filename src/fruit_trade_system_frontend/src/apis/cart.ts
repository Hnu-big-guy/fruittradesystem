import request from '../utils/request'
import type{
  AddToCartDTO,
  UpdateCartDTO
}
from '@/types/cartType'
export const cartApi={
  addToCart:(data:AddToCartDTO):Promise<any>=>{
    return request.post('/cart/add',data)
  },
  getCartList:(userId:number):Promise<any>=>{
    return request.get(`/cart/list?userId=${userId}`)
  },
  updateQuantity:(data:UpdateCartDTO):Promise<any>=>{
    return request.put('/cart/quantity',data)
  },
  updateSelected: (userId: number, productId: number, selected: number): Promise<any> => {
    return request.put(`/cart/selected/${productId}/${selected}?userId=${userId}`)
  },
  deleteCartItem:(userId:number,productId:number):Promise<any>=>{
    return request.delete(`/cart/${productId}?userId=${userId}`)
  },
  deleteBatchCart: (userId: number, productIds: number[]): Promise<any> => {
    return request.delete(`/cart/batch?userId=${userId}`, { data: productIds })
  },
  getCartSummary:(userId:number):Promise<any>=>{
    return request.get(`/cart/summary?userId=${userId}`)
  },
  getCartSettlement: (userId: number, productIds: number[]): Promise<any> => {
    return request.post(`/cart/settlement?userId=${userId}`, productIds)
  }
}