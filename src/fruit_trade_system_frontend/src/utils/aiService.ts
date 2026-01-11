// @/utils/aiService.ts
import { useAIStore } from '@/stores/aiStore'
import { useRAGStore } from '@/stores/ragStore'

export class AIService {
  private static instance: AIService
  private aiStore = useAIStore()
  private ragStore = useRAGStore()
  
  static getInstance(): AIService {
    if (!AIService.instance) {
      AIService.instance = new AIService()
    }
    return AIService.instance
  }
  
  // 根据版本发送消息
  async sendMessage(version: 'original' | 'rag', message: string) {
    if (version === 'original') {
      return await this.aiStore.sendMessage(message)
    } else {
      return await this.ragStore.sendMessage(message)
    }
  }
  
  // 根据版本开始新对话
  startNewChat(version: 'original' | 'rag') {
    if (version === 'original') {
      this.aiStore.startNewChat()
    } else {
      this.ragStore.startNewChat()
    }
  }
  
  // 根据版本加载历史
  async loadChat(version: 'original' | 'rag', chatId: number | string) {
    if (version === 'original') {
      return await this.aiStore.loadChat(chatId as number)
    } else {
      return await this.ragStore.loadChat(chatId as string)
    }
  }
  
  // 根据版本获取当前状态
  getCurrentState(version: 'original' | 'rag') {
    if (version === 'original') {
      return {
        messages: this.aiStore.currentMessages,
        isLoading: this.aiStore.isLoading,
        sessionId: this.aiStore.getCurrentSessionId
      }
    } else {
      return {
        messages: this.ragStore.currentMessages,
        isLoading: this.ragStore.isLoading,
        sessionId: this.ragStore.getCurrentSessionId
      }
    }
  }
}

export const aiService = AIService.getInstance()