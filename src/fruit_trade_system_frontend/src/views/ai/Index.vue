<template>
  <div class="ai-chat-page">
    <div class="chat-container">
      <!-- 移动端顶部导航栏 -->
      <div class="mobile-navbar" v-if="isMobile">
        <div class="mobile-nav-left">
          <el-button 
            class="back-btn" 
            @click="goToHome"
            :icon="ArrowLeft"
            circle
            size="small"
          />
          <el-button 
            class="sidebar-toggle-btn"
            @click="toggleSidebar"
            :icon="Menu"
            circle
            size="small"
          />
        </div>
        <div class="mobile-nav-center">
          <div class="ai-avatar-small">
            <img src="../../assets/img/ai.png" alt="果宝AI">
          </div>
          <h3 class="mobile-title">果宝 AI助手</h3>
          <!-- 移动端版本选择 -->
          <div class="mobile-version-selector" v-if="isMobile">
            <el-select 
              v-model="currentAIVersion" 
              placeholder="AI版本" 
              size="small"
              @change="handleAIVersionChange"
              style="width: 120px;"
            >
              <el-option label="原版" value="original" />
              <el-option label="RAG版" value="rag" />
            </el-select>
            <!-- 移动端RAG同步按钮 -->
            <el-tooltip 
              v-if="currentAIVersion === 'rag'" 
              content="立即同步" 
              placement="top"
            >
              <el-button 
                @click="handleSyncRAG"
                :loading="ragSyncing"
                size="small"
                type="primary"
                style="margin-left: 8px;"
                circle
              />
            </el-tooltip>
          </div>
        </div>
        <div class="mobile-nav-right">
          <!-- 添加新对话按钮 -->
          <el-button 
            class="mobile-new-chat-btn"
            @click="handleNewChat"
            circle
            size="small"
            type="primary"
          >
            <el-icon><Plus /></el-icon>
          </el-button>
        </div>
      </div>
      
      <!-- 侧边栏 - 历史对话 -->
      <div class="sidebar-wrapper" :class="{ 'mobile-open': showMobileSidebar }">
        <div class="sidebar-overlay" v-if="isMobile && showMobileSidebar" @click="closeSidebar"></div>
        <ChatSidebar 
          ref="sidebarRef"
          @new-chat="handleNewChat" 
          @load-chat="handleLoadChat"
          @close="closeSidebar"
          :is-mobile="isMobile"
          :show-mobile-sidebar="showMobileSidebar"
          :ai-version="currentAIVersion"
        />
      </div>
      
      <!-- 主聊天区域 -->
      <div class="chat-main" :class="{ 'sidebar-open': showMobileSidebar && isMobile }">
        <!-- 桌面端聊天头部 -->
        <div class="chat-header" v-if="!isMobile">
          <div class="chat-info">
            <div class="ai-avatar">
              <img src="../../assets/img/ai.png" alt="果宝AI">
              <div class="ai-status" :class="{ 'online': true }"></div>
            </div>
            <div class="chat-details">
              <h3>果宝 AI助手</h3>
              <p>{{ statusText }}</p>
            </div>
            <!-- 桌面端版本选择 -->
            <div class="ai-version-selector" v-if="!isMobile">
              <el-select 
                v-model="currentAIVersion" 
                placeholder="选择AI版本" 
                size="small"
                @change="handleAIVersionChange"
                style="width: 140px; margin-left: 20px;"
              >
                <el-option label="原版AI" value="original" />
                <el-option label="RAG满血版" value="rag" />
              </el-select>
              <!-- RAG版本同步按钮（只在RAG版本显示） -->
              <el-tooltip 
                v-if="currentAIVersion === 'rag'" 
                content="立即同步知识库数据" 
                placement="top"
              >
                <el-button 
                  @click="handleSyncRAG"
                  :loading="ragSyncing"
                  size="small"
                  type="primary"
                  style="margin-left: 12px;"
                >
                  同步
                </el-button>
              </el-tooltip>
            </div>
          </div>
          <div class="chat-actions">
            <div class="chat-stats">
              <span class="stat-item">
                <span class="iconfont icon-history"></span>
                <span>{{ conversationCount }} 次对话</span>
              </span>
              <span class="stat-item">
                <span class="iconfont icon-message"></span>
                <span>{{ totalMessages }} 条消息</span>
              </span>
            </div>
            <button class="action-btn" title="清除对话" @click="clearChat">
              <el-icon><Delete /></el-icon>
              清空
            </button>
          </div>
        </div>
        
        <!-- 移动端状态指示 -->
        <div class="mobile-status" v-if="isMobile">
          <span class="status-dot" :class="{ 'online': true }"></span>
          <span class="status-text">{{ statusText }}</span>
        </div>
        
        <div class="messages-container" ref="messagesContainer">
          <div class="messages-list">
            <!-- AI欢迎消息 -->
            <WelcomeMessage v-if="showWelcome" />
            
            <!-- 对话消息列表 -->
            <ChatMessage 
              v-for="message in currentMessages" 
              :key="message.id"
              :message="message"
              @regenerate="regenerateResponse"
              @rate="rateMessage"
              @quick-buy-success="handleQuickBuySuccess"
            />
            
            <!-- 加载状态 -->
            <LoadingMessage v-if="isLoading" />
          </div>
        </div>
        
        <!-- 输入区域 -->
        <ChatInput 
          :show-quick-questions="showQuickQuestions"
          :is-loading="isLoading"
          @send="sendMessage"
          @quick-question="sendQuickQuestion"
        />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, nextTick, watch, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'
import { useAIStore } from '@/stores/aiStore'
import { useRAGStore } from '@/stores/ragStore'
import { ArrowLeft, Menu, Plus, Delete, Share } from '@element-plus/icons-vue'
import { ElNotification } from 'element-plus'

// 导入组件
import ChatSidebar from './ChatSidebar.vue'
import ChatMessage from './ChatMessage.vue'
import WelcomeMessage from './WelcomeMessage.vue'
import LoadingMessage from './LoadingMessage.vue'
import ChatInput from './ChatInput.vue'
import { ragApi } from '@/apis/rag'
const router = useRouter()
const currentAIVersion = ref<'original' | 'rag'>('original')
const aiStore = useAIStore()
const ragStore = useRAGStore()

// 响应式数据
const messagesContainer = ref<HTMLElement>()
const showWelcome = ref<boolean>(true)
const sidebarRef = ref()
const showMobileSidebar = ref<boolean>(false)
const isMobile = ref<boolean>(false)
// RAG同步状态
const ragSyncing = ref<boolean>(false)

// 计算属性
const showQuickQuestions = computed(() => {
  // 只有当欢迎消息显示且没有其他消息时才显示快捷问题
  return showWelcome.value && currentMessages.value.length === 0
})

const currentStore = computed(() => {
  return currentAIVersion.value === 'original' ? aiStore : ragStore
})

const currentMessages = computed(() => currentStore.value.currentMessages)
const isLoading = computed(() => currentStore.value.isLoading)

const statusText = computed(() => {
  return isLoading.value ? '正在输入中...' : currentAIVersion.value === 'original' ? '在线 · 专业水果营养顾问' : 'RAG版 · 智能商品推荐'
})

const conversationCount = computed(() => currentStore.value.chatHistory.length)

const totalMessages = computed(() => {
  return currentMessages.value.length
})

// 方法
const checkMobile = () => {
  isMobile.value = window.innerWidth <= 768
}

const toggleSidebar = () => {
  showMobileSidebar.value = !showMobileSidebar.value
}

const closeSidebar = () => {
  showMobileSidebar.value = false
}

const goToHome = () => {
  router.push('/home')
}

const sendMessage = async (message: string) => {
  if (!message.trim()) return
  try {
    await currentStore.value.sendMessage(message)
    // 隐藏欢迎消息
    if (showWelcome.value) {
      showWelcome.value = false
    }
  } catch (error) {
    console.error('发送消息失败:', error)
  } finally {
    scrollToBottom()
  }
}

const sendQuickQuestion = (question: string) => {
  sendMessage(question)
}

const handleNewChat = () => {
  // 重置状态
  showWelcome.value = true
  currentStore.value.startNewChat()
  
  // 在移动端，开始新对话后关闭侧边栏
  if (isMobile.value) {
    closeSidebar()
  }
  
  // 确保欢迎消息显示
  console.log('🟢 [DEBUG] 开始新对话，显示欢迎消息')
  
  // 滚动到顶部，让欢迎消息可见
  scrollToTop()
}

  const handleLoadChat = (chatId: number | string) => {
    console.log('🟡 [Index] 开始加载对话:', chatId)
    
    // 显示加载状态
    showWelcome.value = false
    
    if (currentAIVersion.value === 'original') {
      aiStore.loadChat(chatId as number)
        .then(() => {
          console.log('🟢 [Index] 原版AI对话加载完成')
        })
    } else {
      // RAG版本使用字符串类型的sessionId
      ragStore.loadChat(chatId as string)
        .then(() => {
          console.log('🟢 [Index] RAG对话加载完成')
        })
    }
    
    // 在移动端，加载对话后关闭侧边栏
    if (isMobile.value) {
      closeSidebar()
    }
    
    // 延迟滚动到底部，确保消息已渲染
    setTimeout(() => {
      scrollToBottom()
    }, 100)
  }

const clearChat = () => {
  if (confirm('确定要清除当前对话吗？')) {
    handleNewChat()
  }
}

const regenerateResponse = async (messageId: number) => {
  const messageIndex = currentMessages.value.findIndex(msg => msg.id === messageId)
  if (messageIndex > 0) {
    const userMessage = currentMessages.value[messageIndex - 1]
    if (userMessage && userMessage.sender === 'user') {
      await currentStore.value.sendMessage(userMessage.content)
    }
  }
}

// AI版本切换处理
const handleAIVersionChange = (version: 'original' | 'rag') => {
  const versionNames = {
    'original': '原版AI',
    'rag': 'RAG满血版'
  }
  
  ElNotification.info({
    title: '切换AI版本',
    message: `已切换到${versionNames[version]}`,
    duration: 2000
  })
  
  // 清空当前对话，显示欢迎消息
  showWelcome.value = true
  currentAIVersion.value = version
  
  // 重置为新对话
  if (version === 'original') {
    aiStore.startNewChat()
    // 加载原版AI的历史记录
    aiStore.fetchUserConversations()
  } else {
    ragStore.startNewChat()
    // 加载RAG版本的历史记录
    ragStore.fetchUserConversations()
  }
  
  // 滚动到顶部，显示欢迎消息
  scrollToTop()
}
// RAG同步处理函数
const handleSyncRAG = async () => {
  if (ragSyncing.value) return
  
  ragSyncing.value = true
  try {
    // 调用RAG同步API
    const response = await ragApi.syncNow(false)
    
    if (response.code === 1) {
      ElNotification.success({
        title: '同步成功',
        message: '知识库数据已同步完成',
        duration: 3000
      })
    } else {
      ElNotification.error({
        title: '同步失败',
        message: response.msg || '同步失败，请稍后重试',
        duration: 3000
      })
    }
  } catch (error) {
    console.error('RAG同步失败:', error)
    ElNotification.error({
      title: '同步失败',
      message: '网络错误，请检查连接',
      duration: 3000
    })
  } finally {
    ragSyncing.value = false
  }
}
const rateMessage = (messageId: number, rating: 'like' | 'dislike') => {
  currentStore.value.rateMessage(messageId, rating)
}

const handleQuickBuySuccess = (data: { productId: number; productName: string; orderId: number }) => {
  aiStore.addSystemMessage({
    id: Date.now(),
    sender: 'ai',
    content: `🎉 购买成功！\n\n商品：${data.productName}\n订单号：${data.orderId}\n\n感谢您的购买，我们会尽快为您发货！`,
    timestamp: new Date(),
    agentType: 'ai',
    feedback: null
  })
}

const scrollToBottom = () => {
  nextTick(() => {
    if (messagesContainer.value) {
      messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
    }
  })
}

const scrollToTop = () => {
  nextTick(() => {
    if (messagesContainer.value) {
      messagesContainer.value.scrollTop = 0
    }
  })
}

// 生命周期
onMounted(async () => {
  // 检测设备类型
  checkMobile()
  window.addEventListener('resize', checkMobile)
  
  // 初始时滚动到底部
  scrollToBottom()
  
  // 获取会话统计
  aiStore.fetchSessionStats()
  
  // 从后端加载历史对话列表
  await aiStore.fetchUserConversations()
  
  // 检查是否有当前对话消息
  if (aiStore.currentMessages.length > 0) {
    showWelcome.value = false
    console.log('🟡 [DEBUG] 页面加载，有历史消息，隐藏欢迎消息')
  } else {
    showWelcome.value = true
    console.log('🟢 [DEBUG] 页面加载，没有消息，显示欢迎消息')
  }
})

onUnmounted(() => {
  window.removeEventListener('resize', checkMobile)
})

// 监听消息变化，自动滚动到底部
watch(currentMessages, (newVal, oldVal) => {
  scrollToBottom()
}, { deep: true })
</script>

<style scoped>
.ai-chat-page {
  height: 100vh;
  display: flex;
  flex-direction: column;
  overflow: hidden;
  position: relative;
}

.chat-container {
  display: flex;
  height: calc(100%);
  width: calc(100%);
  margin: 0px auto;
  background: white;
  overflow: hidden;
  position: relative;
  z-index: 1;
}

/* 移动端导航栏 */
.mobile-navbar {
  display: none;
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 56px;
  background: white;
  border-bottom: 1px solid var(--el-border-color-light);
  z-index: 1000;
  padding: 0 16px;
  align-items: center;
  justify-content: space-between;
}

.mobile-nav-left {
  display: flex;
  gap: 8px;
  align-items: center;
}

.mobile-nav-center {
  display: flex;
  align-items: center;
  gap: 12px;
  position: absolute;
  left: 50%;
  transform: translateX(-50%);
}

.mobile-nav-right {
  width: 40px;
}

.back-btn,
.sidebar-toggle-btn {
  background: #f8f9fa !important;
  border: 1px solid var(--el-border-color) !important;
  color: var(--el-text-color-primary) !important;
}

.ai-avatar-small img {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  border: 2px solid #5EB69C;
}

.mobile-title {
  margin: 0;
  font-size: 1rem;
  font-weight: 600;
  color: #333;
}

/* 侧边栏包装器 */
.sidebar-wrapper {
  flex-shrink: 0;
}

/* 移动端侧边栏样式 */
@media (max-width: 768px) {
  .mobile-navbar {
    display: flex;
  }
  
  .sidebar-wrapper {
    position: fixed;
    top: 56px;
    left: 0;
    bottom: 0;
    z-index: 999;
    transform: translateX(-100%);
    transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  }
  
  .sidebar-wrapper.mobile-open {
    transform: translateX(0);
  }
  
  .sidebar-overlay {
    position: fixed;
    top: 56px;
    left: 0;
    right: 0;
    bottom: 0;
    background: rgba(0, 0, 0, 0.3);
    z-index: 998;
  }
}

/* 主聊天区域样式 */
.chat-main {
  flex: 1;
  display: flex;
  flex-direction: column;
  min-width: 0;
  background: linear-gradient(180deg, #ffffff 0%, #f8f9fa 100%);
}

@media (max-width: 768px) {
  .chat-main {
    margin-top: 56px;
    height: calc(100vh - 56px);
  }
  
  .chat-main.sidebar-open {
    overflow: hidden;
  }
}

.chat-header {
  padding: 18px 24px;
  border-bottom: 1px solid #e9ecef;
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: white;
  flex-shrink: 0;
  position: relative;
  z-index: 2;
}

@media (max-width: 768px) {
  .chat-header {
    display: none;
  }
}

.chat-header::after {
  content: '';
  position: absolute;
  bottom: -1px;
  left: 0;
  right: 0;
  height: 1px;
  background: linear-gradient(90deg, transparent, #5EB69C, transparent);
}

.chat-info {
  display: flex;
  align-items: center;
  gap: 16px;
  flex: 1;
}

.ai-version-selector {
  margin-left: 20px;
}

.ai-avatar {
  position: relative;
}

.ai-avatar img {
  width: 48px;
  height: 48px;
  border-radius: 50%;
  border: 3px solid #5EB69C;
  box-shadow: 0 4px 12px rgba(94, 182, 156, 0.3);
}

.ai-status {
  position: absolute;
  bottom: 2px;
  right: 2px;
  width: 12px;
  height: 12px;
  border-radius: 50%;
  background: #dc3545;
  border: 2px solid white;
}

.ai-status.online {
  background: #28a745;
  animation: pulse 2s infinite;
}

@keyframes pulse {
  0% {
    box-shadow: 0 0 0 0 rgba(40, 167, 69, 0.4);
  }
  70% {
    box-shadow: 0 0 0 6px rgba(40, 167, 69, 0);
  }
  100% {
    box-shadow: 0 0 0 0 rgba(40, 167, 69, 0);
  }
}

.chat-details {
  flex: 1;
}

.chat-details h3 {
  margin: 0 0 6px 0;
  font-size: 1.2rem;
  font-weight: 600;
  color: #333;
  background: linear-gradient(135deg, #5EB69C 0%, #4da58a 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.chat-details p {
  margin: 0;
  font-size: 0.85rem;
  color: #666;
  display: flex;
  align-items: center;
  gap: 4px;
}

/* 移动端状态指示 */
.mobile-status {
  display: none;
  padding: 8px 16px;
  background: white;
  border-bottom: 1px solid #e9ecef;
  align-items: center;
  gap: 8px;
  flex-shrink: 0;
}

.mobile-version-selector {
  position: absolute;
  right: 60px;
  top: 50%;
  transform: translateY(-50%);
}

/* 移动端版本选择器适配 */
@media (max-width: 768px) {
  .mobile-nav-center {
    position: relative;
    left: 0;
    transform: none;
    display: flex;
    align-items: center;
    gap: 10px;
  }
  
  .mobile-title {
    margin: 0;
    font-size: 1rem;
  }
  
  .mobile-status {
    display: flex;
  }
  
  .chat-main {
    margin-top: 56px;
    height: calc(100vh - 56px);
    width: 100vw;
    overflow-x: hidden;
    position: fixed;
    left: 0;
    right: 0;
  }
}

.status-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: #dc3545;
}

.status-dot.online {
  background: #28a745;
  animation: pulse 2s infinite;
}

.status-text {
  font-size: 0.85rem;
  color: #666;
}

.chat-actions {
  display: flex;
  align-items: center;
  gap: 20px;
}

@media (max-width: 768px) {
  .chat-actions {
    display: none;
  }
}

.chat-stats {
  display: flex;
  gap: 16px;
  font-size: 0.85rem;
  color: #666;
}

.stat-item {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 6px 12px;
  background: #f8f9fa;
  border-radius: 15px;
  transition: all 0.2s ease;
}

.stat-item:hover {
  background: #e9ecef;
  color: #5EB69C;
}

.stat-item .iconfont {
  font-size: 0.9rem;
}

.action-btn {
  background: #f8f9fa;
  border: none;
  padding: 10px 16px;
  border-radius: 12px;
  cursor: pointer;
  color: #555;
  transition: all 0.2s ease;
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 0.9rem;
  font-weight: 500;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
}

.action-btn:hover {
  background: #5EB69C;
  color: white;
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(94, 182, 156, 0.3);
}

.action-btn:active {
  transform: translateY(0);
}

/* 消息容器样式 */
.messages-container {
  flex: 1;
  overflow-y: auto;
  padding: 24px;
  background: linear-gradient(180deg, #f8f9fa 0%, #ffffff 100%);
  min-height: 0;
  position: relative;
}

@media (max-width: 768px) {
  .messages-container {
    padding: 16px;
    overflow-x: hidden;
    width: 100%;
  }
  
  .messages-list {
    max-width: 100%;
    width: 100%;
    margin: 0;
    overflow-x: hidden;
    box-sizing: border-box;
  }
  
  .sidebar-wrapper.mobile-open ~ .chat-main {
    transform: translateX(320px);
  }
}

.messages-container::-webkit-scrollbar {
  width: 8px;
}

.messages-container::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 4px;
}

.messages-container::-webkit-scrollbar-thumb {
  background: linear-gradient(135deg, #5EB69C 0%, #4da58a 100%);
  border-radius: 4px;
}

.messages-container::-webkit-scrollbar-thumb:hover {
  background: linear-gradient(135deg, #4da58a 0%, #3d9479 100%);
}

.messages-list {
  max-width: 1000px;
  margin: 0 auto;
  width: 100%;
}
</style>