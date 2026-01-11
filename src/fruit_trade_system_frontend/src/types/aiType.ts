export interface ChatMessage {
  id: number
  sender: 'user' | 'ai'
  content: string
  timestamp: Date
  feedback?: 'like' | 'dislike' | null
  agentType?: 'agent' | 'ai' | null
  intent?: string
  steps?: AgentStep[]
  requiresConfirmation?: boolean
  productDetails?: ProductDetail[]
}

export interface AgentStep {
  stepName: string
  stepType: string
  status: 'pending' | 'in_progress' | 'completed' | 'failed'
  result?: string
  requiresConfirmation?: boolean
  confirmationMessage?: string
}

export interface ProductDetail {
  id: number
  name: string
  type?: string
  quality?: string
  price: number
  stock: number
  unit?: string
  weight?: number
  mainImage?: string
  description?: string
}

export interface ChatHistory {
  id: number
  title: string
  lastMessage: string
  updatedAt: Date
  messages: ChatMessage[]
  sessionId: string
}

export interface ChatRequest {
  message: string
  sessionId?: string
}

export interface ChatResponse {
  success: boolean
  message: string
  aiResponse: string
  sessionId: string
  agentType?: 'agent' | 'ai'
  intent?: string
  steps?: AgentStep[]
  productDetails?: ProductDetail[]
}

export interface SessionStats {
  active_sessions: number
  api_key_status: string
  service_health: boolean
  timestamp: string
}

export interface AiMessage {
  id: number
  messageType: number // 1: user, 2: assistant
  content: string
  createdAt: string
}

export interface AiConversation {
  id: number
  sessionId: string
  title: string
  firstQuestion: string
  messageCount: number
  updatedAt: string
}