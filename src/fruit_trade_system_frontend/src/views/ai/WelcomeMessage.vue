<template>
  <div class="message ai-message welcome-message">
    <div class="message-avatar">
      <img :src="aiAvatar" alt="果宝AI" class="ai-avatar-img">
      <div class="avatar-status online"></div>
    </div>
    
    <div class="message-content">
      <div class="message-bubble welcome-bubble">
        <div class="welcome-header">
          <div class="welcome-avatar">
            <!-- <img :src="aiAvatar" alt="果宝AI"> -->
          </div>
          <div class="welcome-title">
            <h3>您好！我是果宝AI助手</h3>
            <p class="welcome-subtitle">您的水果营养顾问</p>
          </div>
        </div>
        
        <div class="welcome-features">
          <div class="features-header">
            <span class="iconfont icon-star"></span>
            <span class="features-title">我可以为您提供专业、全面的水果领域知识，还可以推荐优质商品！</span>
          </div>
        </div>
        
        <div class="welcome-footer">
          <div class="welcome-tips">
            <span class="tip-icon">💡</span>
            <span class="tip-text">小提示：您可以直接提问，或使用下方的快捷问题</span>
          </div>
        </div>
      </div>
      
      <div class="message-time">
        <span class="iconfont icon-time"></span>
        <span>{{ currentTime }}</span>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue'
import ai from '../../assets/img/ai.png'

const aiAvatar = ai
const currentTime = ref('')

const updateTime = () => {
  const now = new Date()
  const hours = now.getHours()
  const minutes = now.getMinutes().toString().padStart(2, '0')
  
  if (hours < 6) {
    currentTime.value = `凌晨 ${hours}:${minutes}`
  } else if (hours < 12) {
    currentTime.value = `上午 ${hours}:${minutes}`
  } else if (hours < 18) {
    currentTime.value = `下午 ${hours - 12}:${minutes}`
  } else {
    currentTime.value = `晚上 ${hours - 12}:${minutes}`
  }
}

onMounted(() => {
  updateTime()
  const timer = setInterval(updateTime, 60000)
  onUnmounted(() => clearInterval(timer))
})
</script>

<style scoped>
/* 基础消息样式 */
.welcome-message {
  display: flex;
  gap: 12px;
  margin-bottom: 24px;
  animation: fadeIn 0.5s ease;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.message-avatar {
  position: relative;
  flex-shrink: 0;
}

.ai-avatar-img {
  width: 36px;
  height: 36px;
  border-radius: 50%;
  border: 2px solid #5EB69C;
  background: white;
  box-shadow: 0 4px 12px rgba(94, 182, 156, 0.3);
}

.avatar-status {
  position: absolute;
  bottom: 0;
  right: 0;
  width: 10px;
  height: 10px;
  border-radius: 50%;
  border: 2px solid white;
  background: #28a745;
}

.avatar-status.online {
  background: #28a745;
  animation: pulse 2s infinite;
}

@keyframes pulse {
  0% {
    box-shadow: 0 0 0 0 rgba(40, 167, 69, 0.4);
  }
  70% {
    box-shadow: 0 0 0 4px rgba(40, 167, 69, 0);
  }
  100% {
    box-shadow: 0 0 0 0 rgba(40, 167, 69, 0);
  }
}

.message-content {
  flex: 1;
  max-width: 480px;
  display: flex;
  flex-direction: column;
}

.message-bubble {
  background: white;
  border-radius: 16px;
  padding: 20px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  border: 1px solid #e9ecef;
  position: relative;
}

.message-bubble::before {
  content: '';
  position: absolute;
  top: 12px;
  left: -8px;
  width: 16px;
  height: 16px;
  background: white;
  border-left: 1px solid #e9ecef;
  border-bottom: 1px solid #e9ecef;
  transform: rotate(45deg);
}

.welcome-bubble {
  background: linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
  border: 1px solid #e9ecef;
  border-top-left-radius: 4px;
}

.message-time {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 0.75rem;
  color: #6c757d;
  margin-top: 6px;
  opacity: 0.8;
  padding: 0 4px;
}

.message-time .iconfont {
  font-size: 0.7rem;
}

/* 欢迎头部样式 */
.welcome-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 20px;
  padding-bottom: 16px;
  border-bottom: 1px solid #e9ecef;
}

.welcome-avatar img {
  width: 48px;
  height: 48px;
  border-radius: 50%;
  border: 3px solid #5EB69C;
  background: white;
  box-shadow: 0 4px 12px rgba(94, 182, 156, 0.2);
}

.welcome-title h3 {
  margin: 0 0 4px 0;
  font-size: 1.2rem;
  font-weight: 600;
  color: #333;
  background: linear-gradient(135deg, #5EB69C 0%, #4da58a 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.welcome-subtitle {
  margin: 0;
  font-size: 0.9rem;
  color: #666;
  font-weight: 500;
}

/* 功能介绍样式 */
.features-header {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 16px;
}

.features-header .iconfont {
  color: #ffc107;
  font-size: 1rem;
}

.features-title {
  font-size: 1rem;
  font-weight: 600;
  color: #333;
  margin: 0;
}

.features-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 12px;
  margin-bottom: 20px;
}

.feature-item {
  background: white;
  border-radius: 12px;
  padding: 12px;
  transition: all 0.3s ease;
  border: 1px solid #e9ecef;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
}

.feature-item:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.08);
  border-color: #5EB69C;
}

.feature-icon {
  font-size: 1.5rem;
  margin-bottom: 8px;
  text-align: center;
}

.feature-content {
  text-align: center;
}

.feature-content h4 {
  margin: 0 0 4px 0;
  font-size: 0.9rem;
  font-weight: 600;
  color: #333;
}

.feature-content p {
  margin: 0;
  font-size: 0.75rem;
  color: #666;
  line-height: 1.4;
  opacity: 0.8;
}

/* 欢迎页脚样式 */
.welcome-footer {
  border-top: 1px solid #e9ecef;
  padding-top: 16px;
}

.welcome-question-container {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 12px;
}

.welcome-question-container .iconfont {
  color: #5EB69C;
  font-size: 1rem;
}

.welcome-question {
  margin: 0;
  font-size: 1rem;
  font-weight: 600;
  color: #333;
  text-align: center;
  flex: 1;
}

.welcome-tips {
  display: flex;
  align-items: center;
  gap: 8px;
  background: rgba(255, 193, 7, 0.1);
  border: 1px solid rgba(255, 193, 7, 0.2);
  border-radius: 8px;
  padding: 8px 12px;
  font-size: 0.85rem;
  color: #856404;
}

.tip-icon {
  font-size: 1rem;
}

.tip-text {
  font-size: 0.85rem;
  flex: 1;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .message-content {
    max-width: 100%;
  }
  
  .features-grid {
    grid-template-columns: 1fr;
    gap: 10px;
  }
  
  .welcome-header {
    flex-direction: column;
    text-align: center;
    gap: 8px;
  }
  
  .welcome-avatar img {
    width: 40px;
    height: 40px;
  }
  
  .welcome-title h3 {
    font-size: 1.1rem;
  }
  
  .welcome-subtitle {
    font-size: 0.85rem;
  }
  
  .welcome-bubble {
    padding: 16px;
  }
}

@media (max-width: 480px) {
  .welcome-message {
    gap: 8px;
  }
  
  .ai-avatar-img {
    width: 32px;
    height: 32px;
  }
  
  .welcome-bubble {
    padding: 12px;
  }
  
  .feature-item {
    padding: 10px;
  }
  
  .feature-content h4 {
    font-size: 0.85rem;
  }
  
  .feature-content p {
    font-size: 0.7rem;
  }
}
</style>