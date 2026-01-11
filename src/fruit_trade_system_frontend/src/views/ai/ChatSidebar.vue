<template>
  <div class="sidebar" :class="{ 'mobile-sidebar': isMobile }">
    <!-- 移动端侧边栏头部 -->
    <div class="mobile-sidebar-header" v-if="isMobile">
      <div class="mobile-header-content">
        <h3>
          <el-icon class="history-icon"><Memo /></el-icon>
          对话历史
        </h3>
        <el-button 
          class="close-sidebar-btn"
          @click="closeSidebar"
          :icon="Close"
          circle
          size="small"
        />
      </div>
    </div>
    
    <div class="sidebar-content" :class="{ 'has-mobile-header': isMobile }">
      <div class="sidebar-header" v-if="!isMobile">
        <div class="header-content">
          <h3>
            <el-icon class="history-icon"><Memo /></el-icon>
            对话历史
          </h3>
          <div class="sidebar-header-actions">
            <el-tooltip content="刷新对话列表" placement="top">
              <el-button 
                class="refresh-chat-btn" 
                @click="refreshChatHistory" 
                :loading="refreshing"
                size="small"
              >
                <el-icon><Refresh /></el-icon>
                刷新
              </el-button>
            </el-tooltip>
            
            <el-tooltip content="开始新的对话" placement="top">
              <el-button 
                class="new-chat-btn" 
                @click="startNewChat" 
                type="primary"
                size="small"
              >
                <el-icon><Plus /></el-icon>
                新对话
              </el-button>
            </el-tooltip>
          </div>
        </div>
      </div>
      
      <div class="chat-history">
        <div 
          v-for="chat in chatHistory" 
          :key="chat.id"
          class="history-item"
          :class="{ active: currentChatId === chat.id }"
          @click="loadChat(chat.id)"
        >
          <div class="history-preview">
            <div class="history-title-row">
              <p class="history-title">
                <el-icon class="chat-icon"><ChatDotRound /></el-icon>
                {{ chat.title }}
              </p>
              <el-dropdown @click.stop>
                <span class="more-actions">
                  <el-icon><More /></el-icon>
                </span>
                <template #dropdown>
                  <el-dropdown-menu>
                    <el-dropdown-item @click="confirmDelete(chat.id)">
                      <el-icon color="#f56c6c"><Delete /></el-icon>
                      删除对话
                    </el-dropdown-item>
                    <el-dropdown-item @click="copyChatTitle(chat.title)">
                      <el-icon><DocumentCopy /></el-icon>
                      复制标题
                    </el-dropdown-item>
                  </el-dropdown-menu>
                </template>
              </el-dropdown>
            </div>
            <p class="history-snippet">{{ chat.lastMessage }}</p>
          </div>
          <div class="history-footer">
            <div class="history-time">
              <el-icon class="time-icon"><Clock /></el-icon>
              {{ formatTime(chat.updatedAt) }}
            </div>
            <el-tooltip content="删除对话" placement="top">
              <el-button 
                class="delete-history-btn"
                @click.stop="confirmDelete(chat.id)"
                type="danger"
                :icon="Delete"
                circle
                size="small"
                plain
              />
            </el-tooltip>
          </div>
        </div>
        
        <div v-if="chatHistory.length === 0" class="empty-history">
          <el-empty description="暂无对话记录" image-size="120">
            <p class="empty-hint">开始与果宝AI聊天吧！</p>
            <el-button type="primary" @click="startNewChat" size="small">
              开始新对话
            </el-button>
          </el-empty>
        </div>
      </div>
      
      <div class="sidebar-footer" v-if="!isMobile">
        <div class="user-info" @click="handleUserClick">
          <el-avatar 
            :src="userAvatar" 
            :size="36"
            :icon="User"
            :class="{ 'logged-out': !authStore.isLoggedIn }"
          />
          <div class="user-details">
            <span class="user-name">{{userName}}</span>
            <span class="user-status" :class="{ online: authStore.isLoggedIn }">
              {{ authStore.isLoggedIn ? '在线' : '未登录' }}
            </span>
          </div>
          <el-icon class="settings-icon" @click.stop="showUserSettings">
            <Setting />
          </el-icon>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed, ref, watch } from 'vue'
import { useAuthStore } from '@/stores/authStore'
import { useAIStore } from '@/stores/aiStore'
import { useRAGStore } from '@/stores/ragStore'
import { ElMessageBox, ElNotification } from 'element-plus'
import { 
  Memo, Refresh, Plus, ChatDotRound, 
  Delete, Clock, User, Setting, More, DocumentCopy,
  Close
} from '@element-plus/icons-vue'

interface Props {
  isMobile?: boolean
  showMobileSidebar?: boolean
  aiVersion?: 'original' | 'rag'
}

interface Emits {
  (e: 'new-chat'): void
  (e: 'load-chat', chatId: number | string): void
  (e: 'close'): void
}

const props = withDefaults(defineProps<Props>(), {
  isMobile: false,
  showMobileSidebar: false,
  aiVersion: 'original'
})

const emit = defineEmits<Emits>()

const authStore = useAuthStore()
const aiStore = useAIStore()
const ragStore = useRAGStore()
const refreshing = ref(false)

const userName = computed(() => {
  if (!authStore.isLoggedIn) {
    return '游客用户'
  }
  return authStore.userInfo?.username || '果宝用户'
})

// 根据版本选择对应的store
const currentStore = computed(() => {
  return props.aiVersion === 'original' ? aiStore : ragStore
})

const chatHistory = computed(() => currentStore.value.chatHistory)
const currentChatId = computed(() => {
  if (props.aiVersion === 'original') {
    return aiStore.currentChatId
  } else {
    return ragStore.currentSessionId
  }
})

const userAvatar = computed(() => {
  if (!authStore.isLoggedIn) {
    return ''
  }
  return authStore.userInfo?.avatar || ''
})

const formatTime = (time: Date) => {
  const now = new Date()
  const messageTime = new Date(time)
  const diffMinutes = Math.floor((now.getTime() - messageTime.getTime()) / (1000 * 60))
  
  if (diffMinutes < 1) return '刚刚'
  if (diffMinutes < 60) return `${diffMinutes}分钟前`
  
  const diffHours = Math.floor(diffMinutes / 60)
  if (diffHours < 24) return `${diffHours}小时前`
  
  const diffDays = Math.floor(diffHours / 24)
  if (diffDays < 7) return `${diffDays}天前`
  
  return messageTime.toLocaleDateString('zh-CN', {
    month: 'short',
    day: 'numeric'
  })
}

const refreshChatHistory = async () => {
  refreshing.value = true
  try {
    await currentStore.value.fetchUserConversations()
    ElNotification.success({
      title: '刷新成功',
      message: '对话列表已更新',
      duration: 2000
    })
  } catch (error) {
    ElNotification.error({
      title: '刷新失败',
      message: '获取对话列表时出错',
      duration: 3000
    })
  } finally {
    refreshing.value = false
  }
}

const startNewChat = () => {
  currentStore.value.startNewChat()
  emit('new-chat')
}

const loadChat = (chatId: number | string) => {
  console.log('🟡 [DEBUG] 开始加载对话:', chatId)
  
  // 首先清空当前消息，显示加载状态
  currentStore.value.currentMessages = []
  
  // 然后调用加载函数
  currentStore.value.loadChat(chatId)
    .then(() => {
      console.log('🟢 [DEBUG] 对话加载完成')
      emit('load-chat', chatId)
    })
    .catch((error) => {
      console.error('🔴 [DEBUG] 对话加载失败:', error)
    })
}

const closeSidebar = () => {
  emit('close')
}

const confirmDelete = async (chatId: number | string) => {
  try {
    await ElMessageBox.confirm('确定要删除这条对话吗？删除后将无法恢复', '删除确认', {
      type: 'warning',
      confirmButtonText: '确认删除',
      cancelButtonText: '取消',
      confirmButtonClass: 'delete-confirm-btn',
      cancelButtonClass: 'delete-cancel-btn',
      center: true,
      showClose: false
    })
    
    await currentStore.value.deleteChat(chatId)
    ElNotification.success({
      title: '删除成功',
      message: '对话已删除',
      duration: 2000
    })
  } catch (error) {
    // 用户取消删除
  }
}

const copyChatTitle = (title: string) => {
  navigator.clipboard.writeText(title)
    .then(() => {
      ElNotification.success({
        title: '复制成功',
        message: '对话标题已复制',
        duration: 1500
      })
    })
}

const handleUserClick = () => {
  if (!authStore.isLoggedIn) {
    ElNotification.info({
      title: '登录提示',
      message: '请先登录以使用完整功能',
      duration: 3000
    })
  }
}

const showUserSettings = () => {
  ElNotification.info({
    title: '功能提示',
    message: '用户设置功能开发中',
    duration: 2000
  })
}

// 监听移动侧边栏显示状态，防止滚动穿透
watch(() => props.showMobileSidebar, (newVal) => {
  if (newVal && props.isMobile) {
    document.body.style.overflow = 'hidden'
  } else {
    document.body.style.overflow = ''
  }
})
</script>

<style scoped>
.sidebar {
  width: 320px;
  border-right: 1px solid var(--el-border-color-light);
  display: flex;
  flex-direction: column;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
  flex-shrink: 0;
  height: 100%;
  box-shadow: 2px 0 8px rgba(0, 0, 0, 0.05);
}

/* 移动端侧边栏样式 */
.sidebar.mobile-sidebar {
  width: 320px;
  height: 100%;
  border-right: none;
  box-shadow: 4px 0 20px rgba(0, 0, 0, 0.15);
  /* z-index: 999; */
}

.mobile-sidebar-header {
  display: none;
  padding: 16px;
  border-bottom: 1px solid var(--el-border-color-lighter);
  background: white;
  flex-shrink: 0;
}

.mobile-header-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.mobile-sidebar-header h3 {
  margin: 0;
  color: var(--el-text-color-primary);
  font-size: 1.1rem;
  font-weight: 600;
  display: flex;
  align-items: center;
  gap: 8px;
}

.close-sidebar-btn {
  background: #f8f9fa !important;
  border: 1px solid var(--el-border-color) !important;
  color: var(--el-text-color-primary) !important;
}

.sidebar-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  height: 100%;
}

.sidebar-content.has-mobile-header {
  height: calc(100% - 64px);
}

.sidebar-header {
  padding: 24px 20px 20px;
  border-bottom: 1px solid var(--el-border-color-lighter);
  flex-shrink: 0;
  background: white;
}

.header-content {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.sidebar-header h3 {
  margin: 0;
  color: var(--el-text-color-primary);
  font-size: 1.25rem;
  font-weight: 600;
  display: flex;
  align-items: center;
  gap: 10px;
}

.history-icon {
  color: var(--el-color-primary);
  font-size: 1.2rem;
}

.sidebar-header-actions {
  display: flex;
  gap: 10px;
}

.refresh-chat-btn {
  flex: 1;
  background: linear-gradient(135deg, #e8f4ff 0%, #d8eaff 100%);
  border: 1px solid var(--el-color-primary-light-7);
  color: var(--el-color-primary);
  border-radius: 10px;
  padding: 10px 16px;
  font-weight: 500;
}

.refresh-chat-btn:hover {
  background: linear-gradient(135deg, #d8eaff 0%, #c8e0ff 100%);
  border-color: var(--el-color-primary);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(94, 182, 156, 0.15);
}

.new-chat-btn {
  flex: 1;
  background: linear-gradient(135deg, #5eb68d 0%, #4da58a 100%);
  border: none;
  border-radius: 10px;
  padding: 10px 16px;
  font-weight: 500;
  box-shadow: 0 4px 12px rgba(94, 182, 156, 0.25);
}

.new-chat-btn:hover {
  background: linear-gradient(135deg, #4da58a 0%, #3d9479 100%);
  transform: translateY(-1px);
  box-shadow: 0 6px 16px rgba(94, 182, 156, 0.35);
}

.chat-history {
  flex: 1;
  overflow-y: auto;
  padding: 16px;
  scrollbar-width: thin;
  scrollbar-color: var(--el-color-primary-light-5) #f8fafc;
}

.chat-history::-webkit-scrollbar {
  width: 8px;
}

.chat-history::-webkit-scrollbar-track {
  background: #f8fafc;
  border-radius: 4px;
}

.chat-history::-webkit-scrollbar-thumb {
  background: linear-gradient(180deg, #5EB69C 0%, #4da58a 100%);
  border-radius: 4px;
}

.chat-history::-webkit-scrollbar-thumb:hover {
  background: linear-gradient(180deg, #4da58a 0%, #3d9479 100%);
}

.history-item {
  padding: 16px;
  border-radius: 12px;
  margin-bottom: 12px;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  border: 1px solid var(--el-border-color-lighter);
  background: white;
  position: relative;
  overflow: hidden;
}

.history-item:hover {
  background: linear-gradient(135deg, #f0f9ff 0%, #e8f7ff 100%);
  border-color: var(--el-color-primary-light-5);
  transform: translateX(4px);
  box-shadow: 0 4px 12px rgba(94, 182, 156, 0.1);
}

.history-item:hover .more-actions {
  opacity: 1;
}

.history-item.active {
  background: linear-gradient(135deg, #5EB69C 0%, #4da58a 100%);
  color: white;
  border-color: var(--el-color-primary);
  box-shadow: 0 4px 16px rgba(94, 182, 156, 0.25);
}

.history-item.active .chat-icon,
.history-item.active .time-icon {
  color: white;
}

.history-item.active .history-snippet {
  color: rgba(255, 255, 255, 0.9);
}

.history-preview {
  flex: 1;
  min-width: 0;
}

.history-title-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.history-title {
  font-weight: 600;
  margin: 0;
  font-size: 0.95rem;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  display: flex;
  align-items: center;
  gap: 6px;
  flex: 1;
}

.chat-icon {
  font-size: 0.9rem;
  color: var(--el-color-primary);
  flex-shrink: 0;
}

.more-actions {
  opacity: 0;
  cursor: pointer;
  padding: 4px;
  border-radius: 6px;
  transition: all 0.2s ease;
  display: flex;
  align-items: center;
  justify-content: center;
}

.more-actions:hover {
  background: rgba(0, 0, 0, 0.05);
}

.history-snippet {
  margin: 0;
  font-size: 0.85rem;
  color: var(--el-text-color-secondary);
  line-height: 1.5;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  min-height: 2.5em;
}

.history-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 12px;
  padding-top: 12px;
  border-top: 1px solid rgba(0, 0, 0, 0.05);
}

.history-item.active .history-footer {
  border-top-color: rgba(255, 255, 255, 0.2);
}

.history-time {
  font-size: 0.75rem;
  opacity: 0.8;
  display: flex;
  align-items: center;
  gap: 4px;
}

.time-icon {
  font-size: 0.7rem;
  color: var(--el-text-color-secondary);
}

.history-item.active .history-time {
  opacity: 0.9;
}

.delete-history-btn {
  transition: all 0.3s ease;
  border: 1px solid var(--el-color-danger-light-5);
}

.delete-history-btn:hover {
  transform: scale(1.1);
  box-shadow: 0 2px 8px rgba(245, 108, 108, 0.3);
}

.empty-history {
  padding: 40px 20px;
  text-align: center;
}

.empty-hint {
  margin-top: 10px;
  color: var(--el-text-color-secondary);
  font-size: 0.9rem;
}

.sidebar-footer {
  padding: 16px 20px;
  border-top: 1px solid var(--el-border-color-lighter);
  flex-shrink: 0;
  background: white;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px 16px;
  border-radius: 12px;
  background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
  transition: all 0.3s ease;
  cursor: pointer;
  position: relative;
}

.user-info:hover {
  background: linear-gradient(135deg, #f1f5f9 0%, #e8f0f7 100%);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
}

.user-avatar {
  border: 2px solid var(--el-color-primary);
  box-shadow: 0 2px 8px rgba(94, 182, 156, 0.2);
}

.user-avatar.logged-out {
  background: linear-gradient(135deg, #9ca3af 0%, #6b7280 100%);
  border-color: #9ca3af;
}

.user-details {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.user-name {
  font-weight: 600;
  font-size: 0.95rem;
  color: var(--el-text-color-primary);
}

.user-status {
  font-size: 0.75rem;
  color: var(--el-text-color-secondary);
}

.user-status.online {
  color: var(--el-color-success);
  display: flex;
  align-items: center;
  gap: 4px;
}

.user-status.online::before {
  content: '';
  width: 6px;
  height: 6px;
  background: var(--el-color-success);
  border-radius: 50%;
  display: inline-block;
}

.settings-icon {
  color: var(--el-text-color-secondary);
  padding: 6px;
  border-radius: 8px;
  transition: all 0.2s ease;
  cursor: pointer;
}

.settings-icon:hover {
  color: var(--el-color-primary);
  background: var(--el-color-primary-light-9);
  transform: rotate(90deg);
}

/* 移动端样式 */
@media (max-width: 768px) {
  .mobile-sidebar-header {
    display: block;
  }
  
  .sidebar-footer {
    display: none;
  }
}

:deep(.el-dropdown-menu) {
  border-radius: 10px;
  box-shadow: 0 6px 16px rgba(0, 0, 0, 0.08);
  border: 1px solid var(--el-border-color-lighter);
}

:deep(.el-dropdown-menu__item) {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 12px;
  font-size: 0.9rem;
}

:deep(.delete-confirm-btn) {
  background: var(--el-color-danger) !important;
  border-color: var(--el-color-danger) !important;
}

:deep(.delete-cancel-btn) {
  color: var(--el-text-color-secondary) !important;
}

:deep(.el-empty__description) {
  margin-top: 12px;
}

:deep(.el-notification) {
  border-radius: 12px;
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
}
</style>