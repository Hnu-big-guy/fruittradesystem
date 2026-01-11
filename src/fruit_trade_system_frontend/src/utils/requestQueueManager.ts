// 请求队列管理器
import { RequestPriorityQueue } from '@/utils/RequestPriorityQueue'

// 创建全局请求队列实例
export const requestQueue = new RequestPriorityQueue()

// 请求类型定义
export enum RequestPriority {
  HIGH = 'HIGH',    // 用户交互请求（RAG查询、下单等）
  LOW = 'LOW',      // 后台请求（历史记录、统计数据等）
}

// 包装现有API调用
export class QueueRequestManager {
  // RAG查询 - 高优先级
  static async ragQuery(data: any): Promise<any> {
    const requestId = `rag_query_${Date.now()}_${Math.random().toString(36).substr(2, 6)}`
    
    // 先取消所有正在排队的RAG查询，只保留最新的
    requestQueue.clearQueue()
    
    return requestQueue.addHighPriority(async () => {
      // 这里调用你的原始ragApi.queryRag
      const { ragApi } = await import('@/apis/rag')
      return ragApi.queryRag(data)
    }, requestId)
  }
  
  // 加载对话列表 - 低优先级
  static async loadChatList(): Promise<any> {
    const requestId = `chat_list_${Date.now()}`
    
    return requestQueue.addLowPriority(async () => {
      const { ragApi } = await import('@/apis/rag')
      return ragApi.getChatList()
    }, requestId)
  }
  
  // 加载对话详情 - 低优先级
  static async loadChatDetail(sessionId: string): Promise<any> {
    const requestId = `chat_detail_${sessionId}`
    
    return requestQueue.addLowPriority(async () => {
      const { ragApi } = await import('@/apis/rag')
      return ragApi.getChatDetail(sessionId)
    }, requestId)
  }
  
  // 通用请求包装
  static async request<T>(
    requestFn: () => Promise<T>,
    priority: RequestPriority = RequestPriority.LOW,
    requestId?: string
  ): Promise<T> {
    if (priority === RequestPriority.HIGH) {
      return requestQueue.addHighPriority(requestFn, requestId)
    } else {
      return requestQueue.addLowPriority(requestFn, requestId)
    }
  }
  
  // 获取队列状态
  static getQueueStatus() {
    return requestQueue.getQueueStatus()
  }
  
  // 取消特定请求
  static cancelRequest(requestId: string) {
    return requestQueue.cancelRequest(requestId)
  }
  
  // 清空队列
  static clearQueue() {
    return requestQueue.clearQueue()
  }
}