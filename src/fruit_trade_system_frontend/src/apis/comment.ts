import request from "@/utils/request";
import type {
  addCommentData,
  addCommentDataRes,
  commentListRes,
  specifiedCommentRes
}
from '@/types/commentType'
export const commentApi = {
  // 用户对购买的商品进行评论
  addComment:(data:addCommentData):Promise<addCommentDataRes>=>{
    return request.post(`/comments/comment`,data)
  },
  
  // 获取指定商品的所有评论
  getCommentsByProId:(fruitId:number):Promise<commentListRes>=>{
    return request.get(`/comments/get-fruit?fruitId=${fruitId}`)
  },

  // 获取当前用户发表的所有评论
  getCommentsByUserId:(userId:number):Promise<commentListRes>=>{
    return request.get(`/comments/get-mine?userId=${userId}`)
  },

  // 获取订单内指定商品的评论
  getSpecifiedComments:(orderNo:string,fruitId:number):Promise<specifiedCommentRes>=>{
    return request.get(`/comments/get-order-fruit?orderNo=${orderNo}&fruitId=${fruitId}`)
  },

  // 获取订单内所有商品的评论
  getAllCommentsByOrderNo:(orderNo:string):Promise<commentListRes>=>{
    return request.get(`/comments/get-order?orderNo=${orderNo}`)
  },
}