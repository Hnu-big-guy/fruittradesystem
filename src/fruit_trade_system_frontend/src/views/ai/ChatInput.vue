<template>
  <div class="chat-input-container">
    <!-- 快速提问区域 -->
    <div class="quick-questions" v-if="showQuickQuestions">
      <div class="quick-buttons">
        <el-button 
          v-for="question in quickQuestions" 
          :key="question.id"
          class="quick-btn"
          @click="sendQuickQuestion(question.text)"
          size="small"
          :icon="getEmojiIcon(question.icon)"
        >
          {{ question.text }}
        </el-button>
      </div>
    </div>
    
    <!-- 主输入区域 -->
    <div class="input-wrapper" :class="{ 
      'has-content': userInput.trim(), 
      'is-focused': isFocused,
      'is-loading': isLoading 
    }">
      <div class="input-left">
        
        <!-- 文本输入 -->
        <div class="textarea-container">
          <el-input
            ref="textareaRef"
            v-model="userInput"
            type="textarea"
            placeholder="向果宝AI提问..."
            :autosize="{ minRows: 1, maxRows: 4 }"
            @keydown.enter.exact.prevent="handleSend"
            @keydown.enter.shift.exact.prevent="userInput += '\n'"
            @focus="isFocused = true"
            @blur="isFocused = false"
            :disabled="isLoading"
            resize="none"
            :class="{
              'has-content': userInput.trim(),
              'is-focused': isFocused
            }"
            @input="handleInput"
          />
          <div class="character-count" v-if="userInput.length > 0">
            {{ userInput.length }} / 2000
          </div>
        </div>
      </div>
      
      <!-- 发送按钮 -->
      <el-tooltip :content="isLoading ? 'AI正在思考中...' : '发送消息'" placement="top">
        <el-button 
          class="send-btn"
          :class="{ 
            'can-send': userInput.trim() && !isLoading,
            'loading': isLoading
          }"
          @click="handleSend"
          :type="userInput.trim() && !isLoading ? 'primary' : 'default'"
          :disabled="!userInput.trim() || isLoading"
          circle
          size="large"
        >
          <el-icon v-if="!isLoading" class="send-icon">
            <Promotion />
          </el-icon>
          <div v-else class="loading-spinner">
            <el-icon class="is-loading">
              <Loading />
            </el-icon>
          </div>
        </el-button>
      </el-tooltip>
    </div>
    
    <!-- 底部区域 -->
    <div class="input-footer">
      <div class="footer-info">
        <el-icon class="tip-icon"><InfoFilled /></el-icon>
        <span>果宝AI可能会犯错误，请核实重要信息</span>
      </div>
      <div class="footer-tools">
        <el-tooltip content="清空输入" placement="top">
          <el-button 
            class="footer-btn"
            @click="clearInput"
            :icon="Delete"
            circle
            size="small"
            plain
            :disabled="!userInput.trim()"
          />
        </el-tooltip>
        <el-tooltip content="设置" placement="top">
          <el-button 
            class="footer-btn"
            @click="showSettings"
            :icon="Setting"
            circle
            size="small"
            plain
          />
        </el-tooltip>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, nextTick, onMounted } from 'vue'
import { ElNotification } from 'element-plus'
import {
  QuestionFilled,
  // Emoticon,
  Picture,
  Microphone,
  Promotion,
  Loading,
  InfoFilled,
  Delete,
  Setting
} from '@element-plus/icons-vue'

interface Props {
  showQuickQuestions?: boolean
  isLoading?: boolean
}

interface Emits {
  (e: 'send', message: string): void
  (e: 'quick-question', question: string): void
}

const props = withDefaults(defineProps<Props>(), {
  showQuickQuestions: true,
  isLoading: false
})

const emit = defineEmits<Emits>()

const userInput = ref('')
const textareaRef = ref()
const isFocused = ref(false)

const quickQuestions = ref([
  { id: 1, text: '减肥期间推荐什么水果？', icon: '🍏' },
  { id: 2, text: '不同季节应该吃什么水果？', icon: '📅' },
  { id: 3, text: '水果的营养成分对比？', icon: '📊' }
])

const getEmojiIcon = (emoji: string) => {
  return {
    render: () => emoji
  }
}

const sendQuickQuestion = (question: string) => {
  userInput.value = question
  // 给用户一点时间看到输入，然后自动发送
  setTimeout(() => {
    handleSend()
  }, 500)
}

const handleSend = () => {
  const message = userInput.value.trim()
  if (message && !props.isLoading) {
    if (message.length > 2000) {
      ElNotification.warning({
        title: '消息过长',
        message: '消息长度不能超过2000个字符',
        duration: 2000
      })
      return
    }
    
    emit('send', message)
    userInput.value = ''
    isFocused.value = false
  }
}

const handleInput = () => {
  // 限制输入长度
  if (userInput.value.length > 2000) {
    userInput.value = userInput.value.substring(0, 2000)
    ElNotification.warning({
      title: '字数限制',
      message: '消息长度不能超过2000个字符',
      duration: 1500
    })
  }
}

const clearInput = () => {
  userInput.value = ''
  textareaRef.value?.focus()
}

const showSettings = () => {
  ElNotification.info({
    title: '设置',
    message: '聊天设置功能开发中',
    duration: 2000
  })
}

// 自动聚焦输入框
onMounted(() => {
  setTimeout(() => {
    textareaRef.value?.focus()
  }, 300)
})
</script>

<style scoped>
.chat-input-container {
  padding: 24px;
  border-top: 1px solid var(--el-border-color-light);
  background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
  box-shadow: 0 -4px 20px rgba(0, 0, 0, 0.06);
  position: relative;
  z-index: 10;
}

/* 快速提问区域 */
.quick-questions {
  margin-bottom: 24px;
  animation: slideIn 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  padding: 16px;
  background: linear-gradient(135deg, rgba(94, 182, 156, 0.05) 0%, rgba(77, 165, 138, 0.05) 100%);
  border-radius: 16px;
  border: 1px solid var(--el-border-color-lighter);
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.quick-questions-header {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 16px;
  color: var(--el-text-color-primary);
  font-size: 0.95rem;
}

.question-icon {
  color: var(--el-color-primary);
  font-size: 1.2rem;
}

.quick-questions-title {
  font-weight: 600;
  font-size: 0.95rem;
}

.quick-buttons {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.quick-btn {
  background: white;
  border: 1px solid var(--el-border-color);
  border-radius: 12px;
  padding: 10px 18px;
  font-size: 0.9rem;
  color: var(--el-text-color-primary);
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
  display: flex;
  align-items: center;
  gap: 8px;
}

.quick-btn:hover {
  background: linear-gradient(135deg, #f0f9ff 0%, #e8f7ff 100%);
  border-color: var(--el-color-primary-light-5);
  color: var(--el-color-primary);
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(94, 182, 156, 0.15);
}

:deep(.quick-btn .el-icon) {
  font-size: 1.1rem;
}

/* 主输入区域 */
.input-wrapper {
  display: flex;
  align-items: center;
  gap: 16px;
  border: 2px solid var(--el-border-color);
  border-radius: 20px;
  padding: 8px 20px;
  background: white;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.06);
}

.input-wrapper:hover {
  border-color: var(--el-border-color-dark);
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.08);
}

.input-wrapper.is-focused,
.input-wrapper.has-content {
  border-color: var(--el-color-primary);
  box-shadow: 0 4px 20px rgba(94, 182, 156, 0.15);
}

.input-wrapper.is-loading {
  opacity: 0.8;
  pointer-events: none;
}

.input-left {
  flex: 1;
  display: flex;
  align-items: flex-start;
  gap: 16px;
}

.input-tools {
  display: flex;
  flex-direction: column;
  gap: 8px;
  padding-top: 8px;
}

.input-tool-btn {
  color: var(--el-text-color-secondary);
  border: 1px solid var(--el-border-color);
  transition: all 0.2s ease;
}

.input-tool-btn:hover {
  color: var(--el-color-primary);
  border-color: var(--el-color-primary-light-5);
  background: var(--el-color-primary-light-9);
  transform: scale(1.1);
}

.textarea-container {
  flex: 1;
  position: relative;
}

:deep(.el-textarea) {
  --el-input-focus-border-color: transparent;
  --el-input-border-color: transparent;
  --el-input-hover-border-color: transparent;
}

:deep(.el-textarea__inner) {
  border: none !important;
  outline: none !important;
  box-shadow: none !important;
  font-size: 0.95rem;
  line-height: 1.6;
  color: var(--el-text-color-primary);
  padding: 0 !important;
  resize: none !important;
  min-height: 24px;
  max-height: 120px;
  background: transparent !important;
}

:deep(.el-textarea__inner::placeholder) {
  color: var(--el-text-color-placeholder);
  font-size: 0.95rem;
}

:deep(.el-textarea__inner:focus) {
  border: none !important;
  outline: none !important;
  box-shadow: none !important;
}

.character-count {
  position: absolute;
  right: 0;
  bottom: -20px;
  font-size: 0.75rem;
  color: var(--el-text-color-secondary);
  opacity: 0.7;
  transition: all 0.2s ease;
}

.input-wrapper.is-focused .character-count {
  opacity: 1;
  color: var(--el-color-primary);
}

/* 发送按钮 */
.send-btn {
  flex-shrink: 0;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1) !important;
  width: 52px !important;
  height: 52px !important;
  position: relative;
  overflow: hidden;
}

.send-btn.can-send {
  background: linear-gradient(135deg, #5EB69C 0%, #4da58a 100%) !important;
  border-color: transparent !important;
  box-shadow: 0 4px 16px rgba(94, 182, 156, 0.25) !important;
}

.send-btn.can-send:hover {
  background: linear-gradient(135deg, #4da58a 0%, #3d9479 100%) !important;
  transform: scale(1.1) rotate(15deg) !important;
  box-shadow: 0 6px 20px rgba(94, 182, 156, 0.35) !important;
}

.send-btn.can-send:active {
  transform: scale(1) rotate(0) !important;
  box-shadow: 0 2px 8px rgba(94, 182, 156, 0.3) !important;
}

.send-btn.loading {
  background: var(--el-color-primary) !important;
  animation: pulse 2s infinite;
}

@keyframes pulse {
  0%, 100% {
    box-shadow: 0 4px 16px rgba(94, 182, 156, 0.25);
  }
  50% {
    box-shadow: 0 4px 20px rgba(94, 182, 156, 0.4);
  }
}

.send-icon {
  font-size: 1.4rem;
  transition: transform 0.2s ease;
}

.loading-spinner {
  display: flex;
  align-items: center;
  justify-content: center;
  animation: rotate 1.5s linear infinite;
}

:deep(.loading-spinner .el-icon) {
  font-size: 1.4rem;
  color: white;
}

@keyframes rotate {
  from {
    transform: rotate(0deg);
  }
  to {
    transform: rotate(360deg);
  }
}

/* 底部区域 */
.input-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid var(--el-border-color-lighter);
}

.footer-info {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 0.8rem;
  color: var(--el-text-color-secondary);
  opacity: 0.9;
}

.tip-icon {
  color: var(--el-color-warning);
  font-size: 0.9rem;
}

.footer-tools {
  display: flex;
  gap: 8px;
}

.footer-btn {
  color: var(--el-text-color-secondary);
  border: 1px solid var(--el-border-color);
  transition: all 0.2s ease;
}

.footer-btn:hover {
  color: var(--el-color-primary);
  border-color: var(--el-color-primary-light-5);
  background: var(--el-color-primary-light-9);
  transform: scale(1.1);
}

.footer-btn:disabled {
  opacity: 0.4;
  cursor: not-allowed;
  transform: none !important;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .chat-input-container {
    padding: 16px;
  }
  
  .quick-buttons {
    gap: 8px;
    overflow-x: auto;
    padding-bottom: 8px;
    flex-wrap: nowrap;
  }
  
  .quick-btn {
    white-space: nowrap;
    font-size: 0.85rem;
    padding: 8px 14px;
  }
  
  .input-wrapper {
    padding: 12px 16px;
    gap: 12px;
  }
  
  .input-tool-btn {
    width: 32px !important;
    height: 32px !important;
  }
  
  .send-btn {
    width: 48px !important;
    height: 48px !important;
  }
  
  .input-left {
    gap: 12px;
  }
}
</style>