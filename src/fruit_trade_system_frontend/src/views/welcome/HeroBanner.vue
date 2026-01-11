<template>
  <section class="hero-section">
    <div class="hero-content">
      <div class="hero-text">
        <!-- 第一行文字 -->
        <h2 class="hero-title">
          <span class="title-line line-1">
            <span class="word word-1">新鲜</span>
            <span class="word word-2">水果</span>
          </span>
          <span class="title-line line-2">
            <span class="word word-3 highlight">每日直达</span>
          </span>
          <span class="title-line line-3">
            <span class="word word-4">您的</span>
            <span class="word word-5">餐桌</span>
          </span>
        </h2>
        
        <!-- 副标题 -->
        <p class="hero-subtitle">
          <span class="subtitle-word" v-for="(word, index) in subtitleWords" :key="index" :style="`--i: ${index}`">
            {{ word }}
          </span>
        </p>
        
        <!-- 按钮 -->
        <div class="hero-actions">
          <router-link to="/home" class="primary-btn btn-animate">
            立即选购
          </router-link>
          <router-link to="/rank" class="secondary-btn btn-animate">
            查看热销
          </router-link>
        </div>
      </div>
      <div class="hero-image">
        <img :src="welcomeImg" alt="新鲜水果">
      </div>
    </div>
  </section>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import welcomeImg from '@/assets/img/welcome.png'
// 将副标题分割成单词用于逐词动画
const subtitleText = "来自全国各地的优质水果，新鲜采摘，快速配送"
const subtitleWords = ref([])

onMounted(() => {
  // 将副标题按标点和空格分割成单词数组
  subtitleWords.value = subtitleText.split(/(?<!^)(?=[，。、])|(?<=[\u4e00-\u9fa5])(?=[\u4e00-\u9fa5])/g).filter(word => word.trim())
  
  // 页面加载完成后开始动画
  setTimeout(() => {
    document.querySelector('.hero-text')?.classList.add('animate')
  }, 100)
})
</script>

<style scoped>
.hero-section {
  padding: 6rem 2rem;
  max-width: 1200px;
  margin: 0 auto;
  opacity: 0;
  animation: fadeIn 0.5s ease forwards;
}

@keyframes fadeIn {
  from {
    opacity: 0;
  }
  to {
    opacity: 1;
  }
}

.hero-content {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 4rem;
  align-items: center;
}

/* 标题动画 */
.hero-title {
  font-size: 3.5rem;
  line-height: 1.2;
  margin-bottom: 1.5rem;
  color: #333;
  overflow: hidden;
}

.title-line {
  display: block;
  overflow: hidden;
}

.title-line.line-1,
.title-line.line-2,
.title-line.line-3 {
  opacity: 0;
  transform: translateX(-100%);
}

.hero-text.animate .title-line.line-1 {
  animation: slideInLeft 0.8s ease forwards 0.3s;
}

.hero-text.animate .title-line.line-2 {
  animation: slideInLeft 0.8s ease forwards 0.6s;
}

.hero-text.animate .title-line.line-3 {
  animation: slideInLeft 0.8s ease forwards 0.9s;
}

/* 逐词动画 */
.word {
  display: inline-block;
  opacity: 0;
  transform: translateX(-30px);
}

.hero-text.animate .word-1 {
  animation: wordSlideIn 0.6s ease forwards 0.4s;
}

.hero-text.animate .word-2 {
  animation: wordSlideIn 0.6s ease forwards 0.5s;
}

.hero-text.animate .word-3 {
  animation: wordSlideIn 0.6s ease forwards 0.7s;
}

.hero-text.animate .word-4 {
  animation: wordSlideIn 0.6s ease forwards 1.0s;
}

.hero-text.animate .word-5 {
  animation: wordSlideIn 0.6s ease forwards 1.1s;
}

.highlight {
  background: linear-gradient(135deg, #34AD54, #ff9933);
  background-clip: text;
  -webkit-background-clip: text;
  color: transparent;
  -webkit-text-fill-color: transparent;
  display: inline-block;
}

/* 副标题动画 */
.hero-subtitle {
  font-size: 1.2rem;
  color: #666;
  margin-bottom: 2.5rem;
  line-height: 1.6;
  overflow: hidden;
  height: 1.6em;
}

.subtitle-word {
  display: inline-block;
  opacity: 0;
  transform: translateX(-20px);
  margin-right: 0.2em;
}

.hero-text.animate .subtitle-word {
  animation: wordSlideIn 0.5s ease forwards calc(var(--i) * 0.05s + 1.3s);
}

/* 按钮动画 */
.hero-actions {
  display: flex;
  gap: 1rem;
  opacity: 0;
  transform: translateY(20px);
}

.hero-text.animate .hero-actions {
  animation: fadeUpIn 0.8s ease forwards 1.8s;
}

.btn-animate {
  opacity: 0;
  transform: translateY(20px);
}

.hero-text.animate .btn-animate {
  animation: fadeUpIn 0.6s ease forwards;
}

.hero-text.animate .btn-animate:nth-child(1) {
  animation-delay: 2.0s;
}

.hero-text.animate .btn-animate:nth-child(2) {
  animation-delay: 2.2s;
}

.primary-btn, .secondary-btn {
  padding: 1rem 2rem;
  border-radius: 30px;
  text-decoration: none;
  font-weight: 600;
  transition: all 0.3s ease;
  display: inline-block;
}

.primary-btn {
  background: linear-gradient(135deg, #ff6b6b 0%, #ff8e53 100%);
  color: white;
  box-shadow: 0 10px 20px rgba(255, 107, 107, 0.2);
}

.primary-btn:hover {
  transform: translateY(-2px) scale(1.05);
  box-shadow: 0 15px 30px rgba(255, 107, 107, 0.3);
}

.secondary-btn {
  border: 2px solid #ff6b6b;
  color: #ff6b6b;
}

.secondary-btn:hover {
  background: rgba(255, 107, 107, 0.1);
  transform: translateY(-2px) scale(1.05);
}

/* 图片区域 */
.hero-image {
  position: relative;
  /* opacity: 0; */
  transform: translateX(50px);
}

.hero-content.animate .hero-image {
  animation: slideInRight 1s ease forwards 0.5s;
}

.hero-image img {
  height: 400px;
  width: auto;
  border-radius: 20px;
  transition: transform 0.5s ease;
}

.hero-image img:hover {
  transform: scale(1.03);
}

/* 动画关键帧 */
@keyframes slideInLeft {
  0% {
    opacity: 0;
    transform: translateX(-100%);
  }
  100% {
    opacity: 1;
    transform: translateX(0);
  }
}

@keyframes slideInRight {
  0% {
    opacity: 0;
    transform: translateX(50px);
  }
  100% {
    opacity: 1;
    transform: translateX(0);
  }
}

@keyframes wordSlideIn {
  0% {
    opacity: 0;
    transform: translateX(-30px);
  }
  100% {
    opacity: 1;
    transform: translateX(0);
  }
}

@keyframes fadeUpIn {
  0% {
    opacity: 0;
    transform: translateY(20px);
  }
  100% {
    opacity: 1;
    transform: translateY(0);
  }
}

/* 添加打字机效果的光标（可选） */
@keyframes blink {
  0%, 100% { opacity: 1; }
  50% { opacity: 0; }
}

/* 响应式设计 */
@media (max-width: 768px) {
  .hero-content {
    grid-template-columns: 1fr;
    text-align: center;
    gap: 3rem;
  }
  
  .hero-title {
    font-size: 2.5rem;
  }
  
  .hero-subtitle {
    font-size: 1.1rem;
  }
  
  .hero-actions {
    justify-content: center;
    flex-wrap: wrap;
  }
  .hero-image{
    display: none;
  }
  
  /* 移动端减少动画延迟 */
  .hero-text.animate .title-line.line-1 {
    animation-delay: 0.1s;
  }
  
  .hero-text.animate .title-line.line-2 {
    animation-delay: 0.3s;
  }
  
  .hero-text.animate .title-line.line-3 {
    animation-delay: 0.5s;
  }
  
  .hero-text.animate .hero-actions {
    animation-delay: 1.2s;
  }
}
</style>