// commentStore.ts
import { defineStore } from 'pinia'
import { ref } from 'vue'
import { commentApi } from '@/apis/comment'
import type { addCommentData } from '@/types/commentType'
import { ElMessage } from 'element-plus'

export const useCommentStore = defineStore('comment', () => {
  // 状态
  const loading = ref(false)
  const error = ref('')

  // 方法
  const clearError = () => {
    error.value = ''
  }

  // 提交评论（支持空评论）
  const submitComment = async (
    orderNo: string, 
    productId: number, 
    comment: string,
    customerId: number,
    sellerId: number
  ): Promise<boolean> => {
    loading.value = true
    clearError()
    
    try {
      const commentData: addCommentData = {
        orderNo,
        customerId,
        sellerId,
        fruitId: productId,
        comment // 允许空字符串
      }

      const response = await commentApi.addComment(commentData)
      console.log(response);
      
      if (response.code === 1) {
        // const message = comment.trim() ? '评价成功' : '已暂存不评价'
        // ElMessage.success(message)
        return true
      } else {
        error.value = response.message || '操作失败'
        ElMessage.error(error.value)
        return false
      }
    } catch (err: any) {
      error.value = err.response?.data?.message || err.message || '网络错误'
      ElMessage.error(error.value)
      return false
    } finally {
      loading.value = false
    }
  }
  const loadCommentsByProId = async (fruitId:number):Promise<any> =>{
    loading.value = true
    clearError()
    try{
      const response = await commentApi.getCommentsByProId(fruitId)
      if(response.code===1){
        return response
      }else {
        throw new Error(response.msg || '获取评论信息失败')
      }
    }catch(error:any){
      ElMessage.error(error.value)
    }finally {
      loading.value = false
    }
  }
  const reset = () => {
    clearError()
  }

  return {
    // 状态
    loading,
    error,
    
    // 方法
    clearError,
    submitComment,
    reset,
    loadCommentsByProId
  }
})