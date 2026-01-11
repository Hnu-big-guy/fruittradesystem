import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { chatWithAI, getSessionStats, clearSession, getUserConversations, getConversationMessages, deleteConversation } from '@/apis/ai'
import type {
  ChatMessage,
  ChatHistory,
  ChatRequest,
  ChatResponse,
  SessionStats,
  AiMessage,
  AiConversation
} from '@/types/aiType'

export const useAIStore = defineStore('ai', () => {
  // State
  const currentChatId = ref<number | null>(null)
  const currentMessages = ref<ChatMessage[]>([])
  const isLoading = ref(false)
  const chatHistory = ref<ChatHistory[]>([])
  const sessionStats = ref<SessionStats | null>(null)
  const error = ref<string | null>(null)

  // 会话ID管理 - 完全依赖后端
  const currentSessionId = ref<string | null>(null) // 当前会话的唯一ID，完全由后端提供

  // Getters (Computed)
  const getCurrentSessionId = computed(() => {
    // 直接返回当前会话ID，完全由后端控制
    return currentSessionId.value || ''
  })

  const hasActiveChat = computed(() => {
    return currentMessages.value.length > 0
  })

  // Actions
  const sendMessage = async (message: string) => {
    console.log('🔵 [DEBUG] sendMessage 开始执行，消息:', message)
    
    if (!message.trim() || isLoading.value) {
      console.log('🟡 [DEBUG] 消息为空或正在加载，返回')
      return
    }
    
    // 添加用户消息
    const userMessage: ChatMessage = {
      id: Date.now(),
      sender: 'user',
      content: message,
      timestamp: new Date()
    }
    
    currentMessages.value.push(userMessage)
    isLoading.value = true
    error.value = null
    
    console.log('🔵 [DEBUG] 用户消息已添加，准备调用API')
    console.log('🔵 [DEBUG] 当前会话ID状态:', { currentChatId: currentChatId.value, currentSessionId: currentSessionId.value })
    
    try {
      // 调用后端API - 严格按照规定：新对话时不传或传null，历史对话时传后端提供的ID
      const requestData: ChatRequest = {
        message: message,
        sessionId: currentSessionId.value|| '' // 新对话时为null，历史对话时为后端提供的ID
      }
      
      console.log('🔵 [DEBUG] API 请求数据:', requestData)
      
      const response = await chatWithAI(requestData)
      console.log('🟢 [DEBUG] API 完整响应:', response)
      
      // 处理响应结构
      let responseData: ChatResponse
      
      // 由于request.ts直接返回了response.data，所以这里需要相应调整
      if (response && (response as any).code !== undefined) {
        // 后端返回的是 {code, msg, data} 结构
        console.log('🔵 [DEBUG] 检测到嵌套响应结构')
        if ((response as any).code === 1 && (response as any).data) {
          responseData = (response as any).data
          console.log('🟢 [DEBUG] 提取 data 字段:', responseData)
        } else {
          throw new Error((response as any).msg || '请求失败')
        }
      } else if (response && (response as ChatResponse).success !== undefined) {
        // 直接就是 ChatResponse 结构
        console.log('🔵 [DEBUG] 检测到直接响应结构')
        responseData = response as ChatResponse
      } else {
        throw new Error('无效的响应格式')
      }
      
      if (responseData.success) {
        // 添加AI回复
        const aiMessage: ChatMessage = {
          id: Date.now() + 1,
          sender: 'ai',
          content: responseData.aiResponse,
          timestamp: new Date(),
          feedback: null,
          agentType: responseData.agentType || 'ai',
          intent: responseData.intent,
          steps: responseData.steps,
          productDetails: responseData.productDetails
        }
        
        currentMessages.value.push(aiMessage)
        console.log('🟢 [DEBUG] AI 回复已添加:', aiMessage.content.substring(0, 50) + '...')
        console.log('🟢 [DEBUG] Agent 类型:', aiMessage.agentType, '意图:', aiMessage.intent)
        if (aiMessage.steps) {
          console.log('🟢 [DEBUG] 执行步骤:', aiMessage.steps)
        }
        if (aiMessage.productDetails) {
          console.log('🟢 [DEBUG] 商品详情:', aiMessage.productDetails)
        }
        
        // 关键：严格使用后端返回的会话ID（完全依赖后端）
        if (responseData.sessionId) {
          console.log('🔵 [DEBUG] 后端返回会话ID:', responseData.sessionId)
          currentSessionId.value = responseData.sessionId // 强制使用后端返回的ID
          console.log('🟢 [DEBUG] 更新为后端会话ID:', currentSessionId.value)
        } else {
          console.error('� [DEBUG] 错误：后端未返回会话ID！')
        }
        
        // 更新或创建聊天历史
        if (currentSessionId.value) {
          updateChatHistory(userMessage.content, responseData.aiResponse, currentSessionId.value)
        }
        
        // 如果是新对话，创建聊天记录
        if (!currentChatId.value) {
          // 使用时间戳作为聊天ID，避免与后端会话ID混淆
          currentChatId.value = Date.now()
          console.log('🔵 [DEBUG] 新对话创建，聊天ID:', currentChatId.value)
        }
        
        console.log('🟢 [DEBUG] 消息发送完成，当前会话ID:', currentSessionId.value)
      } else {
        throw new Error(responseData.message || 'AI服务返回失败')
      }
    } catch (error: any) {
      console.error('🔴 [DEBUG] AI对话失败:', error)
      error.value = error.message || 'AI服务暂时不可用，请稍后重试'
      
      // 添加错误消息
      const errorMessage: ChatMessage = {
        id: Date.now() + 1,
        sender: 'ai',
        content: '抱歉，我暂时无法处理您的请求。请检查网络连接或稍后重试。',
        timestamp: new Date()
      }
      currentMessages.value.push(errorMessage)
      console.log('🔴 [DEBUG] 错误消息已添加')
    } finally {
      isLoading.value = false
      console.log('🟡 [DEBUG] 加载状态结束')
    }
  }

  const updateChatHistory = (userMessage: string, aiResponse: string, sessionId: string) => {
    const title = userMessage.length > 20 ? userMessage.substring(0, 20) + '...' : userMessage
    const lastMessage = aiResponse.length > 30 ? aiResponse.substring(0, 30) + '...' : aiResponse
    
    console.log('🔵 [DEBUG] 更新聊天历史，会话ID:', sessionId, '当前聊天ID:', currentChatId.value)
    
    if (currentChatId.value) {
      // 更新现有对话
      const existingChat = chatHistory.value.find(chat => chat.id === currentChatId.value)
      if (existingChat) {
        existingChat.lastMessage = lastMessage
        existingChat.updatedAt = new Date()
        existingChat.messages = [...currentMessages.value]
        // 确保保存正确的sessionId - 这是关键！
        existingChat.sessionId = sessionId
        console.log('🟢 [DEBUG] 现有对话历史已更新，会话ID:', sessionId)
      }
    } else {
      console.error('🔴 [DEBUG] 更新聊天历史失败：没有当前聊天ID')
    }
  }

  const startNewChat = () => {
    currentMessages.value = []
    currentChatId.value = null
    // 清空会话ID，由后端在第一次请求时生成新的会话ID
    currentSessionId.value = null
    error.value = null
    console.log('🟢 [DEBUG] 开始新对话，会话ID将由后端生成')
  }
  const clearCurrentChat = () => {
    startNewChat()
  }
  const loadChat = async (chatId: number | string) => {
    const chat = chatHistory.value.find(c => c.id === (typeof chatId === 'number' ? chatId : parseInt(chatId as string)))
    if (chat) {
      try {
        isLoading.value = true
        console.log('🔵 [DEBUG] 开始加载历史对话，ID:', chatId, '原始会话ID:', chat.sessionId)
        
        // 关键：严格使用历史对话的原始会话ID（来自后端）
        currentChatId.value = typeof chatId === 'number' ? chatId : parseInt(chatId as string)
        currentSessionId.value = chat.sessionId // 强制使用历史对话的后端会话ID
        
        console.log('🟢 [DEBUG] 历史对话会话ID已设置为后端提供的ID:', {
          currentChatId: currentChatId.value,
          currentSessionId: currentSessionId.value
        })
        
        // 从后端获取最新的消息记录
        const response = await getConversationMessages(chat.sessionId)
        
        let messages: AiMessage[] = []
        if (response && (response as any).code === 1 && (response as any).data) {
          messages = (response as any).data
        }
        
        // 转换为前端ChatMessage格式
        currentMessages.value = messages.map(msg => ({
          id: msg.id,
          sender: msg.messageType === 1 ? 'user' : 'ai',
          content: msg.content,
          timestamp: new Date(msg.createdAt),
          feedback: null
        }))
        
        error.value = null
        console.log('🟢 [DEBUG] 历史对话加载完成，严格使用后端会话ID:', currentSessionId.value)
      } catch (error) {
        console.error('🔴 [DEBUG] 加载历史对话失败:', error)
        // 如果后端加载失败，使用本地缓存的消息，但仍然保持正确的会话ID
        currentMessages.value = [...chat.messages]
        currentChatId.value = typeof chatId === 'number' ? chatId : parseInt(chatId as string)
        currentSessionId.value = chat.sessionId
        console.log('🟡 [DEBUG] 加载失败，使用本地缓存，会话ID:', currentSessionId.value)
      } finally {
        isLoading.value = false
      }
    } else {
      console.error('🔴 [DEBUG] 加载历史对话失败：找不到对话ID:', chatId)
    }
  }

  const deleteChat = async (chatId: number | string) => {
    const id = typeof chatId === 'number' ? chatId : parseInt(chatId as string)
    const chat = chatHistory.value.find(c => c.id === id)
    if (chat) {
      try {
        isLoading.value = true
        // 调用后端API删除对话
        await deleteConversation(chat.sessionId)
        
        // 更新本地状态
        chatHistory.value = chatHistory.value.filter(chat => chat.id !== id)
        if (currentChatId.value === id) {
          startNewChat()
        }
        console.log('🔵 [DEBUG] 删除对话，ID:', id)
      } catch (error) {
        console.error('🔴 [DEBUG] 删除对话失败:', error)
        // 即使后端删除失败，也要从本地移除
        chatHistory.value = chatHistory.value.filter(chat => chat.id !== id)
        if (currentChatId.value === id) {
          startNewChat()
        }
      } finally {
        isLoading.value = false
      }
    }
  }

  const fetchSessionStats = async () => {
    try {
      console.log('🔵 [DEBUG] 获取会话统计')
      const response = await getSessionStats()
      
      // 处理嵌套响应结构
      if (response && (response as any).code !== undefined && (response as any).code === 1) {
        sessionStats.value = (response as any).data
      } else {
        sessionStats.value = response as SessionStats
      }
      console.log('🟢 [DEBUG] 会话统计:', sessionStats.value)
    } catch (error) {
      console.error('🔴 [DEBUG] 获取会话统计失败:', error)
    }
  }

  const fetchUserConversations = async () => {
    try {
      console.log('🔵 [DEBUG] 从后端加载用户历史对话')
      const response = await getUserConversations()
      
      let conversations: AiConversation[] = []
      if (response && (response as any).code === 1 && (response as any).data) {
        conversations = (response as any).data
      }
      
      console.log('🔵 [DEBUG] 后端返回对话列表:', conversations.map(c => ({ id: c.id, sessionId: c.sessionId })))
      
      // 转换为前端ChatHistory格式 - 完全依赖后端的会话ID
      chatHistory.value = conversations.map(conv => ({
        id: conv.id,
        title: conv.title || conv.firstQuestion.substring(0, 20) + '...',
        lastMessage: conv.firstQuestion,
        updatedAt: new Date(conv.updatedAt),
        messages: [], // 初始为空，加载时再获取
        sessionId: conv.sessionId // 完全使用后端返回的会话ID，不做任何修改
      }))
      
      console.log('🟢 [DEBUG] 加载用户历史对话成功，数量:', chatHistory.value.length)
      console.log('🟢 [DEBUG] 对话历史列表:', chatHistory.value.map(c => ({ id: c.id, sessionId: c.sessionId })))
    } catch (error) {
      console.error('🔴 [DEBUG] 加载用户历史对话失败:', error)
    }
  }

  const clearSession = async (sessionId: string) => {
    try {
      console.log('🔵 [DEBUG] 清理会话:', sessionId)
      await clearSession(sessionId)
      // 重新获取统计
      await fetchSessionStats()
    } catch (error) {
      console.error('🔴 [DEBUG] 清理会话失败:', error)
    }
  }

  const rateMessage = (messageId: number, rating: 'like' | 'dislike') => {
    const message = currentMessages.value.find(msg => msg.id === messageId)
    if (message) {
      message.feedback = message.feedback === rating ? null : rating
      console.log('🔵 [DEBUG] 消息反馈:', messageId, rating)
    }
  }

  const addSystemMessage = (message: ChatMessage) => {
    currentMessages.value.push(message)
  }

  // 返回所有响应式数据和函数
  return {
    // State
    currentChatId,
    currentMessages,
    isLoading,
    chatHistory,
    sessionStats,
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
    fetchSessionStats,
    fetchUserConversations,
    clearSession,
    rateMessage,
    addSystemMessage
  }
})