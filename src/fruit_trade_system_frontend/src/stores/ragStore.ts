import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { ragApi } from '@/apis/rag'
import type {
  RagQuery,
  RagQueryRes,
  GetListRes,
  GetDetailRes
} from '@/types/ragType'
import { fruitApi } from '@/apis/fruit'
import type { FruitDetail } from '@/types/fruitType'
import { getGlobalUserId } from '@/utils/globalUserId'
import {RequestPriorityQueue} from '@/utils/RequestPriorityQueue'
import { QueueRequestManager, RequestPriority } from '@/utils/requestQueueManager'

export const useRAGStore = defineStore('rag', () => {
  // State
  const currentSessionId = ref<string | null>(null)
  const currentMessages = ref<any[]>([])
  const isLoading = ref(false)
  const chatHistory = ref<any[]>([])
  const error = ref<string | null>(null)

  // Getters
  const getCurrentSessionId = computed(() => currentSessionId.value || '')
  const hasActiveChat = computed(() => currentMessages.value.length > 0)

  // Actions
  const sendMessage = async (message: string) => {
    console.log('🔵 [RAG] 发送消息:', message)
    
    if (!message.trim() || isLoading.value) return
    
    // 添加用户消息
    const userMessage = {
      id: Date.now(),
      sender: 'user',
      content: message,
      timestamp: new Date(),
      productDetails: null
    }
    
    currentMessages.value.push(userMessage)
    isLoading.value = true
    error.value = null
    
    try {
      const requestData: RagQuery = {
        userId: getGlobalUserId() || 0,
        question: message,
        sessionId: currentSessionId.value || '',
        k: 3
      }
      
      console.log('🔵 [RAG] API 请求数据:', requestData)
      
      // 使用请求队列管理器发送请求（高优先级）
      const response = await QueueRequestManager.ragQuery(requestData)
      
      console.log('🟢 [RAG] API 完整响应:', response)
      
      if (response.code === 1 && response.data) {
        const ragData = response.data
        
        // 解析AI回复中的商品编号
        const productNos = extractProductNos(ragData.answer)
        console.log('🔵 [RAG] 提取到的商品编号:', productNos)
        
        // 查询商品详情 - 使用低优先级
        let productDetails: FruitDetail[] = []
        if (productNos.length > 0) {
          productDetails = await fetchProductDetails(productNos)
        }
        console.log(productDetails);
        
        // 添加AI回复消息
        const aiMessage = {
          id: Date.now() + 1,
          sender: 'ai',
          content: ragData.answer,
          timestamp: new Date(),
          feedback: null,
          productDetails: productDetails
        }
        
        currentMessages.value.push(aiMessage)
        
        // 更新会话ID
        if (ragData.sessionId) {
          currentSessionId.value = ragData.sessionId
          console.log('🟢 [RAG] 更新会话ID:', currentSessionId.value)
        }
        
        // 更新聊天历史
        updateChatHistory(userMessage.content, ragData.answer, ragData.sessionId)
      } else {
        throw new Error(response.msg || 'RAG服务返回失败')
      }
    } catch (error: any) {
      console.error('🔴 [RAG] 对话失败:', error)
      
      // 如果是取消的请求，不显示错误消息
      if (error.message !== '请求被取消' && error.message !== '队列已清空') {
        error.value = error.message || 'RAG服务暂时不可用'
        
        const errorMessage = {
          id: Date.now() + 1,
          sender: 'ai',
          content: '抱歉，RAG服务暂时无法处理您的请求。请检查网络连接或稍后重试。',
          timestamp: new Date(),
          productDetails: null
        }
        currentMessages.value.push(errorMessage)
      }
    } finally {
      isLoading.value = false
    }
  }

  // 从RAG回复中提取商品编号
  const extractProductNos = (answer: string): string[] => {
    const productNos: string[] = []
    
    // 多种可能的商品编号格式匹配
    const patterns = [
      /商品编号：([A-Za-z0-9_-]+)/g,
      /商品编号: ([A-Za-z0-9_-]+)/g,
      /编号：([A-Za-z0-9_-]+)/g,
      /编号: ([A-Za-z0-9_-]+)/g,
      /ProductNo: ([A-Za-z0-9_-]+)/gi,
      /FR\d+/g  // 匹配FR开头的编号
    ]
    
    patterns.forEach(pattern => {
      const matches = answer.match(pattern)
      if (matches) {
        matches.forEach(match => {
          // 提取编号部分
          let productNo = match
          if (match.includes('：') || match.includes(':')) {
            productNo = match.split(/[:：]/)[1]?.trim()!
          }
          if (productNo && !productNos.includes(productNo)) {
            productNos.push(productNo)
          }
        })
      }
    })
    
    return productNos
  }

  // 查询商品详情
  const fetchProductDetails = async (productNos: string[]): Promise<FruitDetail[]> => {
    const details: FruitDetail[] = []
    
    for (const productNo of productNos) {
      try {
        const response = await fruitApi.getFruitDetailByProNo(productNo)
        if (response.code === 1 && response.data) {
          details.push(response.data)
          console.log(`🟢 [RAG] 获取商品详情成功: ${productNo}`)
        }
      } catch (error) {
        console.error(`🔴 [RAG] 获取商品详情失败: ${productNo}`, error)
      }
    }
    
    return details
  }

  const updateChatHistory = (userMessage: string, aiResponse: string, sessionId: string) => {
    const title = userMessage.length > 20 ? userMessage.substring(0, 20) + '...' : userMessage
    const lastMessage = aiResponse.length > 30 ? aiResponse.substring(0, 30) + '...' : aiResponse
    
    // 这里简化处理，实际应该调用后端API保存历史
    console.log('🔵 [RAG] 更新聊天历史:', { title, sessionId })
  }

  const startNewChat = () => {
    currentMessages.value = []
    currentSessionId.value = null
    error.value = null
    console.log('🟢 [RAG] 开始新对话')
  }
  
  const loadChat = async (sessionId: string | number) => {
    try {
      isLoading.value = true
      currentSessionId.value = sessionId as string
      currentMessages.value = [] // 清空当前消息
      
      // 使用请求队列管理器加载对话详情（低优先级）
      const response = await QueueRequestManager.loadChatDetail(sessionId as string)
      
      if (response.code === 1 && response.data) {
        // 为每条对话记录创建两个消息：用户消息和AI消息
        const messages: any[] = []
        
        for (const msg of response.data) {
          // 创建用户消息
          if (msg.question) {
            const userMessage = {
              id: msg.id * 1000 + 1, // 使用派生ID，确保唯一性
              sender: 'user',
              content: msg.question,
              timestamp: new Date(msg.createdAt),
              productDetails: [] as FruitDetail[],
              feedback: null
            }
            messages.push(userMessage)
          }
          
          // 创建AI消息
          if (msg.answer) {
            // 提取商品编号并获取详情 - 使用低优先级
            let productDetails: FruitDetail[] = []
            const productNos = extractProductNos(msg.answer)
            if (productNos.length > 0) {
              productDetails = await fetchProductDetails(productNos)
              console.log(`🟢 [RAG] 加载AI消息商品详情:`, productDetails)
            }
            
            const aiMessage = {
              id: msg.id * 1000 + 2, // 使用派生ID，确保唯一性
              sender: 'ai',
              content: msg.answer,
              timestamp: new Date(msg.createdAt),
              productDetails,
              feedback: null
            }
            messages.push(aiMessage)
          }
        }
        
        currentMessages.value = messages
        console.log(`🟢 [RAG] 加载历史对话完成，共${messages.length}条消息`)
      }
    } catch (error) {
      console.error('🔴 [RAG] 加载历史对话失败:', error)
      // 添加错误消息
      const errorMessage = {
        id: Date.now(),
        sender: 'ai',
        content: '抱歉，加载历史对话失败，请稍后重试。',
        timestamp: new Date(),
        productDetails: []
      }
      currentMessages.value.push(errorMessage)
    } finally {
      isLoading.value = false
    }
  }
  const generateMessageId = (baseId: number, type: 'user' | 'ai'): number => {
    // 用户消息使用奇数ID，AI消息使用偶数ID
    return baseId * 1000 + (type === 'user' ? 1 : 2)
  }
  const fetchUserConversations = async () => {
    try {
      const response = await QueueRequestManager.loadChatList()
      
      if (response.code === 1 && response.data) {
        chatHistory.value = response.data.map((conv: any) => ({
          id: conv.sessionId,
          title: conv.title || conv.firstQuestion?.substring(0, 20) + '...' || '未命名对话',
          lastMessage: conv.firstQuestion || conv.lastMessage || '无消息',
          updatedAt: new Date(conv.updatedAt || conv.createdAt),
          sessionId: conv.sessionId
        }))
        console.log('🟢 [RAG] 加载对话列表成功，数量:', chatHistory.value.length)
      }
    } catch (error:any) {
      // 如果是取消的请求，不显示错误
      if (error.message !== '请求被取消' && error.message !== '队列已清空'){
        console.error('🔴 [RAG] 加载对话列表失败:', error)
      }
    }
  }

  const deleteChat = async (sessionId: string | number) => {
    try {
      // 删除操作使用高优先级
      await QueueRequestManager.request(
        () => ragApi.deleteChat(sessionId as string),
        RequestPriority.HIGH,
        `delete_chat_${sessionId}`
      )
      
      chatHistory.value = chatHistory.value.filter(chat => chat.id !== sessionId)
      if (currentSessionId.value === sessionId) {
        startNewChat()
      }
    } catch (error) {
      console.error('🔴 [RAG] 删除对话失败:', error)
    }
  }

  const clearCurrentChat = () => {
    // 清空请求队列，取消所有待处理请求
    QueueRequestManager.clearQueue()
    startNewChat()
  }

  // 获取队列状态（用于调试）
  const getQueueStatus = () => {
    return QueueRequestManager.getQueueStatus()
  }

  const rateMessage = (messageId: number, rating: 'like' | 'dislike') => {
    const message = currentMessages.value.find(msg => msg.id === messageId)
    if (message) {
      message.feedback = message.feedback === rating ? null : rating
    }
  }

  return {
    // State
    currentSessionId,
    currentMessages,
    isLoading,
    chatHistory,
    error,
    
    // Getters
    getCurrentSessionId,
    hasActiveChat,
    
    // Actions
    sendMessage,
    startNewChat,
    loadChat,
    clearCurrentChat,
    deleteChat,
    fetchUserConversations,
    rateMessage,
    extractProductNos,
    updateChatHistory, 
    getQueueStatus 
  }
})