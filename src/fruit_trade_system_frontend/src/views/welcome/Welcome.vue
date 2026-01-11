<template>
  <div class="welcome-page">
    <!-- 导航栏 -->
    <header class="welcome-header">
      <div class="header-container">
        <div class="logo">
          <img src="../../assets/img/logo.png" alt="水果驿站">
        </div>
        <nav class="nav-menu">
          <a @click="showAboutModal" class="nav-link">关于我们</a>
          <a @click="showJoinUs" class="nav-link">合作加盟</a>
          <router-link to="/ai-services" class="nav-link">
            智能服务
          </router-link>
          <!-- 前往商城（主要CTA按钮） -->
          <router-link to="/home" class="nav-link go-shopping">
            <span>前往商城</span>
            <svg class="cart-icon" viewBox="0 0 24 24" fill="none">
              <path d="M6 2L3 6V20C3 20.5304 3.21071 21.0391 3.58579 21.4142C3.96086 21.7893 4.46957 22 5 22H19C19.5304 22 20.0391 21.7893 20.4142 21.4142C20.7893 21.0391 21 20.5304 21 20V6L18 2H6Z" stroke="currentColor" stroke-width="2"/>
              <path d="M16 10C16 12.2091 14.2091 14 12 14C9.79086 14 8 12.2091 8 10" stroke="currentColor" stroke-width="2"/>
            </svg>
          </router-link>
        </nav>
      </div>
    </header>

    <!-- 主横幅 -->
    <HeroBanner />

    <!-- 特色水果展示 -->
    <FeaturedFruits id="products" />

    <!-- 特色服务 -->
    <ServiceFeatures id="features" />

    <!-- 关于我们 -->
    <AboutSection id="about" />

    <!-- 底部 -->
    <CopyRight />

    <!-- 关于我们模态框 -->
    <div v-if="showAbout" class="modal-overlay" @click="closeAboutModal">
      <div class="modal-content" @click.stop>
        <div class="modal-header">
          <h2>关于水果驿站</h2>
          <button class="close-btn" @click="closeAboutModal">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor">
              <path d="M18 6L6 18M6 6l12 12" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
          </button>
        </div>
        
        <div class="modal-body">
          <!-- 公司介绍 -->
          <div class="about-section">
            <div class="section-header">
              <div class="section-icon">🍎</div>
              <h3>水果驿站简介</h3>
            </div>
            <div class="about-text">
              <p>水果驿站是一家专注于提供优质水果的创新型电商平台，致力于将最新鲜、最美味的水果直接送到消费者手中。</p>
              <p>我们通过先进的AI技术和严格的品控体系，确保每一份水果都达到最高标准，为用户带来极致的购物体验。</p>
            </div>
          </div>

          <!-- AI特色 -->
          <div class="about-section ai-section">
            <div class="section-header">
              <div class="section-icon">🤖</div>
              <h3>AI智能特色</h3>
            </div>
            <div class="ai-features-grid">
              <div class="ai-feature-item">
                <div class="ai-icon">💬</div>
                <h4>果宝AI助手</h4>
                <p>智能对话推荐，24小时在线服务</p>
              </div>
              <div class="ai-feature-item">
                <div class="ai-icon">📸</div>
                <h4>智能识别</h4>
                <p>AI图片识别，自动分类和质量分析</p>
              </div>
              <div class="ai-feature-item">
                <div class="ai-icon">📊</div>
                <h4>数据分析</h4>
                <p>市场预测与智能决策支持</p>
              </div>
              <div class="ai-feature-item">
                <div class="ai-icon">⚡</div>
                <h4>高效管理</h4>
                <p>自动化流程，提升运营效率</p>
              </div>
            </div>
          </div>

          <!-- 开发团队 -->
          <div class="about-section team-section">
            <div class="section-header">
              <div class="section-icon">👨‍💻</div>
              <h3>开发团队</h3>
            </div>
            <div class="team-info">
              <div class="team-location">
                <div class="location-icon">📍</div>
                <div>
                  <h4>湖南省长沙市岳麓区</h4>
                  <p>JS团队</p>
                </div>
              </div>
              <div class="team-description">
                <p>我们的团队由一群充满激情和创造力的年轻开发者组成，致力于通过技术创新提升用户体验。</p>
                <p class="highlight-text">
                  💪 认真奉献，追求卓越<br>
                  🚀 持续创新，永不满足<br>
                  🤝 团队协作，共创价值
                </p>
              </div>
            </div>
          </div>

          <!-- 团队价值观 -->
          <div class="values-section">
            <h3>团队价值观</h3>
            <div class="values-grid">
              <div class="value-item">
                <div class="value-icon">🎯</div>
                <h4>用户至上</h4>
                <p>始终以用户需求为导向，提供最佳体验</p>
              </div>
              <div class="value-item">
                <div class="value-icon">🔧</div>
                <h4>技术驱动</h4>
                <p>持续学习新技术，保持技术领先</p>
              </div>
              <div class="value-item">
                <div class="value-icon">❤️</div>
                <h4>真诚服务</h4>
                <p>用心服务每一位用户，建立长期信任</p>
              </div>
            </div>
          </div>
        </div>
        
        <div class="modal-footer">
          <button class="modal-close-btn" @click="closeAboutModal">
            关闭
          </button>
        </div>
      </div>
    </div>
    
    <!-- 返回顶部按钮 -->
    <button class="back-to-top" v-show="showBackToTop" @click="scrollToTop">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor">
        <path d="M5 15L12 8L19 15" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
      </svg>
    </button>
  </div>
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue'
import HeroBanner from './HeroBanner.vue'
import FeaturedFruits from './FeaturedFruits.vue'
import ServiceFeatures from './ServiceFeatures.vue'
import AboutSection from './AboutSection.vue'
import CopyRight from '@/views/home/Copyright.vue'

const showAbout = ref(false)
const showBackToTop = ref(false)

// 显示关于我们模态框
const showAboutModal = () => {
  showAbout.value = true
  // 禁止页面滚动
  document.body.style.overflow = 'hidden'
}

// 关闭关于我们模态框
const closeAboutModal = () => {
  showAbout.value = false
  // 恢复页面滚动
  document.body.style.overflow = 'auto'
}

// 显示合作加盟提示
const showJoinUs = () => {
  const email = '2944528150@qq.com'
  if (window.confirm(`合作加盟请联系：${email}\n\n点击确定将复制邮箱地址到剪贴板`)) {
    // 复制邮箱到剪贴板
    navigator.clipboard.writeText(email)
      .then(() => {
        alert('邮箱地址已复制到剪贴板！')
      })
      .catch(() => {
        // 如果剪贴板API失败，提示用户手动复制
        prompt('请手动复制邮箱地址：', email)
      })
  }
}

// 滚动到顶部
const scrollToTop = () => {
  window.scrollTo({
    top: 0,
    behavior: 'smooth' // 平滑滚动
  })
}

// 监听滚动事件，显示/隐藏返回顶部按钮
const handleScroll = () => {
  showBackToTop.value = window.scrollY > 300
}

onMounted(() => {
  // 页面加载时立即滚动到顶部
  window.scrollTo(0, 0)
  
  // 添加滚动事件监听
  window.addEventListener('scroll', handleScroll)
  
  // 初始检查一次
  handleScroll()
})

onUnmounted(() => {
  // 组件销毁时移除事件监听
  window.removeEventListener('scroll', handleScroll)
})
</script>

<style scoped>
.welcome-page {
  min-height: 100vh;
  background: linear-gradient(180deg, #f9f7f3 0%, #ffffff 100%);
  position: relative;
}

.welcome-header {
  background: rgba(255, 255, 255, 0.95);
  backdrop-filter: blur(10px);
  position: sticky;
  top: 0;
  z-index: 1000;
  box-shadow: 0 2px 20px rgba(0, 0, 0, 0.05);
}

.header-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 1rem 2rem;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.logo {
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.logo img {
  height: 50px;
  width: auto;
}

.nav-menu {
  display: flex;
  gap: 2rem;
  align-items: center;
}

.nav-link {
  color: #555;
  text-decoration: none;
  font-weight: 500;
  transition: all 0.3s ease;
  padding: 0.5rem 1rem;
  border-radius: 25px;
  cursor: pointer;
  user-select: none;
}

.nav-link:hover {
  color: #ff6b6b;
  background: rgba(255, 107, 107, 0.1);
}

.go-shopping {
  background: linear-gradient(135deg, #5eb69c 0%, #34AD54 100%);
  color: white !important;
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.75rem 1.5rem;
}

.go-shopping:hover {
  transform: translateY(-2px);
  color: white !important;
  background: linear-gradient(135deg, #5eb69c 0%, #34AD54 100%);
  box-shadow: 0 10px 20px rgba(94, 182, 156, 0.3);
}

.cart-icon {
  width: 20px;
  height: 20px;
}

/* 模态框样式 */
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.5);
  backdrop-filter: blur(5px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 2000;
  padding: 1rem;
  animation: fadeIn 0.3s ease;
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

.modal-content {
  background: white;
  border-radius: 25px;
  width: 100%;
  max-width: 800px;
  max-height: 90vh;
  overflow-y: auto;
  box-shadow: 0 30px 60px rgba(0, 0, 0, 0.2);
  animation: slideIn 0.3s ease;
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(50px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 2rem 2rem 1.5rem;
  border-bottom: 1px solid #f0f0f0;
  position: sticky;
  top: 0;
  background: white;
  border-radius: 25px 25px 0 0;
  z-index: 1;
}

.modal-header h2 {
  font-size: 2rem;
  color: #333;
  margin: 0;
  background: linear-gradient(135deg, #ff6b6b 0%, #4ecdc4 100%);
  background-clip: text;
  -webkit-background-clip: text;
  color: transparent;
  -webkit-text-fill-color: transparent;
}

.close-btn {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  border: none;
  background: #f8f9ff;
  color: #666;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.3s ease;
}

.close-btn:hover {
  background: #ff6b6b;
  color: white;
  transform: rotate(90deg);
}

.close-btn svg {
  width: 20px;
  height: 20px;
}

.modal-body {
  padding: 0 2rem 1rem;
}

.about-section {
  margin-bottom: 2.5rem;
  padding: 1.5rem;
  background: #f8f9fa;
  border-radius: 15px;
}

.section-header {
  display: flex;
  align-items: center;
  gap: 1rem;
  margin-bottom: 1.5rem;
}

.section-icon {
  font-size: 2.5rem;
}

.section-header h3 {
  font-size: 1.5rem;
  color: #333;
  margin: 0;
}

.about-text p {
  color: #555;
  line-height: 1.7;
  margin-bottom: 1rem;
  font-size: 1.05rem;
}

/* AI特色部分 */
.ai-section {
  background: linear-gradient(135deg, #667eea15 0%, #764ba215 100%);
  border: 1px solid #667eea30;
}

.ai-features-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  gap: 1.5rem;
}

.ai-feature-item {
  text-align: center;
  padding: 1.5rem 1rem;
  background: white;
  border-radius: 12px;
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
  transition: all 0.3s ease;
}

.ai-feature-item:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
}

.ai-icon {
  font-size: 2.5rem;
  margin-bottom: 1rem;
}

.ai-feature-item h4 {
  font-size: 1.1rem;
  color: #333;
  margin-bottom: 0.5rem;
}

.ai-feature-item p {
  color: #666;
  font-size: 0.9rem;
  line-height: 1.4;
}

/* 团队部分 */
.team-section {
  background: linear-gradient(135deg, #ff6b6b15 0%, #4ecdc415 100%);
  border: 1px solid #ff6b6b30;
}

.team-info {
  display: grid;
  grid-template-columns: 1fr 2fr;
  gap: 2rem;
  align-items: start;
}


.team-location {
  display: flex;
  gap: 1rem;
  align-items: center;
  background: white;
  padding: 1.5rem;
  border-radius: 12px;
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
}

.location-icon {
  font-size: 2.5rem;
}

.team-location h4 {
  font-size: 1.2rem;
  color: #333;
  margin-bottom: 0.25rem;
}

.team-location p {
  color: #ff6b6b;
  font-weight: 600;
  font-size: 1.1rem;
}

.team-description p {
  color: #555;
  line-height: 1.6;
  margin-bottom: 1rem;
}

.highlight-text {
  background: linear-gradient(135deg, #ff6b6b10 0%, #4ecdc410 100%);
  padding: 1.5rem;
  border-radius: 12px;
  border-left: 4px solid #ff6b6b;
  font-weight: 500;
  color: #333;
  line-height: 1.8;
}

/* 价值观部分 */
.values-section {
  padding: 1.5rem;
  background: #f8f9fa;
  border-radius: 15px;
}

.values-section h3 {
  font-size: 1.5rem;
  color: #333;
  margin-bottom: 1.5rem;
  text-align: center;
}

.values-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 1.5rem;
}

.value-item {
  text-align: center;
  padding: 1.5rem;
  background: white;
  border-radius: 12px;
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
  transition: all 0.3s ease;
}

.value-item:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
}

.value-icon {
  font-size: 2.5rem;
  margin-bottom: 1rem;
}

.value-item h4 {
  font-size: 1.2rem;
  color: #333;
  margin-bottom: 0.5rem;
}

.value-item p {
  color: #666;
  font-size: 0.9rem;
  line-height: 1.4;
}

/* 模态框底部按钮 */
.modal-footer {
  padding: 1.5rem 2rem;
  border-top: 1px solid #f0f0f0;
  display: flex;
  justify-content: flex-end;
  gap: 1rem;
  position: sticky;
  bottom: 0;
  background: white;
  border-radius: 0 0 25px 25px;
}

.modal-close-btn, .modal-ai-btn {
  padding: 0.75rem 2rem;
  border-radius: 25px;
  font-weight: 600;
  cursor: pointer;
  border: none;
  font-size: 1rem;
  transition: all 0.3s ease;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  justify-content: center;
}

.modal-close-btn {
  background: #f8f9ff;
  color: #666;
}

.modal-close-btn:hover {
  background: #eef0ff;
}

.modal-ai-btn {
  background: linear-gradient(135deg, #667eea 0%, #4ba29b 100%);
  color: white;
}

.modal-ai-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 10px 20px rgba(102, 126, 234, 0.2);
}

/* 返回顶部按钮 */
.back-to-top {
  position: fixed;
  bottom: 80px;
  right: 30px;
  width: 50px;
  height: 50px;
  background: linear-gradient(135deg, #5eb69c 0%, #34AD54 100%);
  border: none;
  border-radius: 50%;
  color: white;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.5rem;
  box-shadow: 0 5px 15px rgba(94, 182, 156, 0.4);
  transition: all 0.3s ease;
  z-index: 999;
  opacity: 0;
  transform: translateY(20px);
}

.back-to-top.show {
  opacity: 1;
  transform: translateY(0);
}

.back-to-top:hover {
  transform: translateY(-5px) scale(1.1);
  box-shadow: 0 10px 25px rgba(94, 182, 156, 0.6);
}

.back-to-top svg {
  width: 24px;
  height: 24px;
}

.user-icon {
  width: 20px;
  height: 20px;
}


.shield-icon {
  width: 16px;
  height: 16px;
}

/* 前往商城按钮（主CTA） */
.go-shopping {
  background: linear-gradient(135deg, #5eb69c 0%, #34AD54 100%);
  color: white !important;
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.75rem 1.5rem;
  order: 4;
}

/* 调整导航菜单的顺序和间距 */
.nav-menu {
  display: flex;
  gap: 1rem;
  align-items: center;
}

/* 响应式调整 */
@media (max-width: 1024px) {
  .nav-menu {
    flex-wrap: wrap;
    justify-content: center;
    gap: 0.75rem;
  }
  
  .admin-portal {
    order: 5;
    margin-left: 0;
  }
}
@media (max-width: 768px) {
  .welcome-header {
    position: relative; /* 改为相对定位 */
  }
  
  .header-container {
    padding: 0.75rem 1rem; /* 减小边距 */
    width: 100%; /* 确保占满宽度 */
  }
  
  .nav-menu {
    width: 100%;
    display: flex;
    flex-wrap: wrap; /* 允许换行 */
    justify-content: center; /* 居中排列 */
    gap: 0.5rem; /* 减小间距 */
    margin: 0;
    padding: 0;
  }
  
  .nav-link {
    flex: 1; /* 让每个链接平均分配空间 */
    min-width: 120px; /* 设置最小宽度 */
    text-align: center;
    padding: 0.5rem 0.75rem;
    font-size: 0.85rem;
    white-space: nowrap; /* 防止文字换行 */
  }
  
  .go-shopping {
    order: 5; /* 确保这个按钮在最后 */
    margin-top: 0.5rem;
    width: 100%; /* 占据整行 */
    justify-content: center;
  }
}

/* 进一步优化小屏幕 */
@media (max-width: 480px) {
  .header-container {
    padding: 0.5rem 0.75rem;
  }
  
  .nav-menu {
    gap: 0.25rem;
  }
  
  .nav-link {
    min-width: 100px;
    padding: 0.4rem 0.5rem;
    font-size: 0.8rem;
  }
  
  .go-shopping {
    padding: 0.6rem 1rem;
  }
}
</style>