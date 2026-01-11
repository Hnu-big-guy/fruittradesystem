import request from '@/utils/request'
import type {
  ChatRequest, 
  ChatResponse,
  SessionStats,
  AiMessage,
  AiConversation
} from '@/types/aiType'
// AI 对话接口 - 添加详细调试
export const chatWithAI = (data: ChatRequest): Promise<any> => {
  console.log('🔵 [DEBUG] chatWithAI 开始调用，数据:', data)
  return request({
    url: '/ai/chat',
    method: 'POST',
    data
  }).then((response) => {
    console.log('🟢 [DEBUG] chatWithAI 成功响应:', response)
    return response
  }).catch((error) => {
    console.error('🔴 [DEBUG] chatWithAI 请求失败:', error)
    throw error
  })
}

// 其他API函数也类似添加调试...
export const getSessionStats = (): Promise<any> => {
  console.log('🔵 [DEBUG] getSessionStats 开始调用')
  return request({
    url: '/ai/session-stats',
    method: 'GET'
  }).then((response) => {
    console.log('🟢 [DEBUG] getSessionStats 成功响应:', response)
    return response
  }).catch((error) => {
    console.error('🔴 [DEBUG] getSessionStats 请求失败:', error)
    throw error
  })
}

export const clearSession = (sessionId: string): Promise<any> => {
  console.log('🔵 [DEBUG] clearSession 开始调用:', sessionId)
  return request({
    url: `/ai/clear-session?sessionId=${sessionId}`,
    method: 'POST'
  })
}

// 获取用户历史对话列表
export const getUserConversations = (): Promise<any> => {
  console.log('🔵 [DEBUG] getUserConversations 开始调用')
  return request({
    url: '/ai/conversations',
    method: 'GET'
  }).then((response) => {
    console.log('🟢 [DEBUG] getUserConversations 成功响应:', response)
    return response
  }).catch((error) => {
    console.error('🔴 [DEBUG] getUserConversations 请求失败:', error)
    throw error
  })
}

// 获取特定对话的消息记录
export const getConversationMessages = (sessionId: string): Promise<any> => {
  console.log('🔵 [DEBUG] getConversationMessages 开始调用，sessionId:', sessionId)
  return request({
    url: `/ai/conversations/${sessionId}/messages`,
    method: 'GET'
  }).then((response) => {
    console.log('🟢 [DEBUG] getConversationMessages 成功响应:', response)
    return response
  }).catch((error) => {
    console.error('🔴 [DEBUG] getConversationMessages 请求失败:', error)
    throw error
  })
}

// 删除对话
export const deleteConversation = (sessionId: string): Promise<any> => {
  console.log('🔵 [DEBUG] deleteConversation 开始调用，sessionId:', sessionId)
  return request({
    url: `/ai/conversations/${sessionId}`,
    method: 'DELETE'
  }).then((response) => {
    console.log('🟢 [DEBUG] deleteConversation 成功响应:', response)
    return response
  }).catch((error) => {
    console.error('🔴 [DEBUG] deleteConversation 请求失败:', error)
    throw error
  })
}

export const healthCheck = (): Promise<any> => {
  console.log('🔵 [DEBUG] healthCheck 开始调用')
  return request({
    url: '/ai/health',
    method: 'GET'
  })
}

export const testConnection = (): Promise<any> => {
  console.log('🔵 [DEBUG] testConnection 开始调用')
  return request({
    url: '/ai/test-connection',
    method: 'GET'
  })
}
