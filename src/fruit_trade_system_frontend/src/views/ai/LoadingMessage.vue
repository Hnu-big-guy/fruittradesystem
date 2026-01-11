<!-- LoadingMessage.vue -->
<template>
  <div class="message ai-message">
    <div class="message-avatar">
      <img :src="aiAvatar" alt="果宝AI">
    </div>
    <div class="message-content">
      <div class="message-bubble loading-bubble">
        <div class="typing-indicator">
          <div class="typing-dots">
            <div class="dot"></div>
            <div class="dot"></div>
            <div class="dot"></div>
          </div>
          <p class="typing-text">{{ loadingText }}</p>
        </div>
        <div class="loading-tips">
          <span class="tip-icon">💭</span>
          <span class="tip-text">正在为您仔细思考中...</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue'
import ai from '../../assets/img/ai.png'

const aiAvatar = ai
const loadingText = ref('果宝AI正在思考')
const loadingPhrases = [
  '果宝AI正在思考...',
  '正在分析您的问题...',
  '为您准备最佳答案...',
  '即将完成回答...'
]

let phraseIndex = 0
let intervalId: number

onMounted(() => {
  intervalId = setInterval(() => {
    phraseIndex = (phraseIndex + 1) % loadingPhrases.length
    // loadingText.value = loadingPhrases[phraseIndex]
  }, 2000)
})

onUnmounted(() => {
  if (intervalId) clearInterval(intervalId)
})
</script>

<style scoped>
.loading-bubble {
  background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
  border: 1px solid #dee2e6;
  border-radius: 20px;
  padding: 20px;
  max-width: 300px;
}

.typing-indicator {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 12px;
}

.typing-dots {
  display: flex;
  gap: 4px;
}

.dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: linear-gradient(135deg, #5EB69C 0%, #4da58a 100%);
  animation: bounce 1.4s infinite ease-in-out;
}

.dot:nth-child(1) { animation-delay: -0.32s; }
.dot:nth-child(2) { animation-delay: -0.16s; }

@keyframes bounce {
  0%, 80%, 100% { 
    transform: translateY(0);
    opacity: 0.5;
  }
  40% { 
    transform: translateY(-6px);
    opacity: 1;
  }
}

.typing-text {
  margin: 0;
  font-size: 0.95rem;
  color: #333;
  font-weight: 500;
  background: linear-gradient(135deg, #5EB69C 0%, #4da58a 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.loading-tips {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 0.85rem;
  color: #666;
  padding: 8px 12px;
  background: white;
  border-radius: 12px;
  border: 1px solid #e9ecef;
}

.tip-icon {
  font-size: 1rem;
}

.tip-text {
  font-size: 0.85rem;
}
.message {
  display: flex;
  margin-bottom: 24px;
  gap: 16px;
  animation: fadeIn 0.3s ease;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.ai-message {
  justify-content: flex-start;
}

.user-message {
  justify-content: flex-end;
}

.message-avatar img {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  flex-shrink: 0;
  border: 2px solid #fff;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.ai-message .message-avatar img {
  border-color: #5EB69C;
}

.user-message .message-avatar img {
  border-color: #5eb68b;
}

.message-content {
  max-width: 75%;
  display: flex;
  flex-direction: column;
}

.user-message .message-content {
  align-items: flex-end;
}

.ai-message .message-content {
  align-items: flex-start;
}

.message-bubble {
  padding: 16px 20px;
  border-radius: 20px;
  position: relative;
  line-height: 1.6;
  font-size: 0.95rem;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

.ai-message .message-bubble {
  background: linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
  border: 1px solid #e9ecef;
  border-top-left-radius: 4px;
  color: #333;
}

.user-message .message-bubble {
  background: linear-gradient(135deg, #5eb68b 0%, #4da58a 100%);
  color: white;
  border-top-right-radius: 4px;
}
</style>