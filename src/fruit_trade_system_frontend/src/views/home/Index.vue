<template>
  <div class="home-page">
    <HomeHeader />
    
    <GoWelcome/>
    
    <!-- 移动端AI助手按钮 -->
    <button 
      v-if="isMobile" 
      class="fixed-ai-btn" 
      @click="goToAI"
    >
      <img src="../../assets/img/ai.png" alt="">
    </button>
    
    <div style="height: 20px;"></div>

    <!-- banner -->
    <div class="banner">
      <div class="wrapper" 
           @mouseenter="stopAutoSlide" 
           @mouseleave="startAutoSlide">
        <!-- 左右切换按钮 -->
        <div class="prev" @click="prevSlide"></div>
        <div class="next" @click="nextSlide"></div>
        <!-- 图片 -->
        <ul class="pic" :style="slideStyle">
          <li v-for="(slide, index) in slides" :key="index">
            <a href="#"><img :src="slide.image" :alt="slide.alt"></a>
          </li>
        </ul>

        <!-- 圆点指示器 -->
        <ol>
          <li 
            v-for="(slide, index) in slides" 
            :key="index"
            :class="{ current: currentSlide === index }"
            @click="goToSlide(index)"
          ></li>
        </ol>
      </div>
    </div>
    
    <!-- 电梯导航 -->
    <div 
      v-show="showElevator" 
      class="elevator-nav"
      :class="{ 'elevator-fixed': isElevatorFixed }"
    >
      <div class="elevator-content">
        <div 
          v-for="(item, index) in elevatorItems" 
          :key="item.id"
          class="elevator-item"
          :class="{ 
            'active': activeElevator === item.id,
            'is-last': index === elevatorItems.length - 1
          }"
          @click="scrollToSection(item.id)"
        >
          <div class="elevator-icon">
            <span class="iconfont" :class="item.icon"></span>
          </div>
          <div class="elevator-text">{{ item.text }}</div>
        </div>
      </div>
      <div class="elevator-back-top" @click="scrollToTop">
        <span class="iconfont icon-arrow-up"></span>
        <span class="back-top-text">返回顶部</span>
      </div>
    </div>
    
    <!-- 添加id以便电梯导航定位 -->
     <div id="score-section">
      <Score />
    </div>
    
    <div id="sell-section">
      <Sell />
    </div>
    
    <div id="newgoods-section">
      <Newgoods />
    </div>
    
    <div id="guess-section">
      <Guess />
    </div>
    
    <Copyright /> 

    <div class="footer-line">
      <span>---我也是有底线的---</span>
    </div>
    <!-- 移动端底部菜单栏 -->
    <MobileBottomNav />

  </div>
</template>
<script setup>
  import { ref, reactive, computed, onMounted, onUnmounted, nextTick } from 'vue'
  import banner3 from '../../assets/img/banner3.png'
  import banner2 from '../../assets/img/banner2.png'
  import banner1 from '../../assets/img/banner1.jpg'
  import HomeHeader from '@/components/layout/AppHeader.vue'
  import Score from '@/views/home/Score.vue'
  import Sell from '@/views/home/Sell.vue'
  import Newgoods from '@/views/home/Newgoods.vue'
  import Guess from '@/views/home/Guess.vue'
  import Copyright from '@/views/home/Copyright.vue'
  import { useFruitStore } from '@/stores/fruitStore'
  import { useRouter } from 'vue-router'
  import GoWelcome from '@/components/common/GoWelcome.vue'
  import { useAuthStore } from '@/stores/authStore'
  import { userApi } from '@/apis/user'
  import { ElMessage, ElMessageBox } from 'element-plus'
  import MobileBottomNav from '@/components/layout/MobileBottomNav.vue'
  
  const router = useRouter()
  const fruitStore = useFruitStore()
  const authStore = useAuthStore()
  
  // 判断是否是移动端
  const isMobile = ref(window.innerWidth <= 768)
  
  // 监听窗口大小变化
  const handleResize = () => {
    isMobile.value = window.innerWidth <= 768
  }
  
  // AI助手跳转
  const goToAI = () => {
    router.push('/page/ai')
  }
  
  // 搜索功能
  const searchKeyword = ref('')
  const handleSearch = () => {
    if (searchKeyword.value.trim()) {
      console.log('搜索关键词:', searchKeyword.value)
    }
  }
  


// 轮播图功能
const currentSlide = ref(0)
const slides = ref([
  { image: banner3, alt: 'Banner 3' },
  { image: banner2, alt: 'Banner 2' },
  { image: banner1, alt: 'Banner 1' }
])

// 计算轮播图样式
const slideStyle = computed(() => {
  const offset = -currentSlide.value * 100
  return {
    transform: `translateX(${offset}%)`,
    transition: 'transform 0.5s ease'
  }
})

// 始终向左滑动
const nextSlide = () => {
  if (currentSlide.value < slides.value.length - 1) {
    currentSlide.value++
  } else {
    // 如果是最后一张，直接跳转到第一张，不使用过渡效果
    const style = slideStyle.value
    style.transition = 'none'
    currentSlide.value = 0
    // 强制重绘，确保无过渡效果
    setTimeout(() => {
      style.transition = 'transform 0.5s ease'
    }, 50)
  }
}

const prevSlide = () => {
  if (currentSlide.value > 0) {
    currentSlide.value--
  } else {
    // 如果是第一张，跳转到最后一张
    const style = slideStyle.value
    style.transition = 'none'
    currentSlide.value = slides.value.length - 1
    setTimeout(() => {
      style.transition = 'transform 0.5s ease'
    }, 50)
  }
}

const goToSlide = (index) => {
  currentSlide.value = index
}

// 自动轮播
let slideInterval = null
const startAutoSlide = () => {
  if (!slideInterval) {
    slideInterval = setInterval(() => {
      nextSlide()
    }, 3000)
  }
}

const stopAutoSlide = () => {
  if (slideInterval) {
    clearInterval(slideInterval)
    slideInterval = null
  }
}

// 电梯导航功能
const showElevator = ref(false)
const isElevatorFixed = ref(true)
const activeElevator = ref('')
const elevatorItems = ref([
  { id: 'score-section', text: '评分最高', icon: 'icon-top-raning-fill' },
  { id: 'sell-section', text: '销量最高', icon: 'icon-hot-for-atmosphere' },
  { id: 'newgoods-section', text: '新品上市', icon: 'icon-dianpu' },
  { id: 'guess-section', text: '猜你喜欢', icon: 'icon-xihuan' }
])

// 监听滚动
const handleScroll = () => {
  const scrollTop = window.pageYOffset || document.documentElement.scrollTop || document.body.scrollTop
  
  // 检查第一个组件是否到达顶部导航栏
  const scoreSection = document.getElementById('score-section')
  if (scoreSection) {
    const scoreRect = scoreSection.getBoundingClientRect()
    const headerHeight = 70 // 顶部导航栏高度
    
    // 当第一个组件顶部到达导航栏底部时显示电梯
    if (scoreRect.top <= headerHeight) {
      showElevator.value = true
    } else {
      showElevator.value = false
    }
    
    // 检查哪个组件在视口中
    const sections = ['score-section', 'sell-section', 'newgoods-section', 'guess-section']
    let currentActive = ''
    
    // 从下往上检查，找到最后一个在视口中的组件
    for (let i = sections.length - 1; i >= 0; i--) {
      const section = document.getElementById(sections[i])
      if (section) {
        const rect = section.getBoundingClientRect()
        // 如果组件的顶部在视口中（考虑导航栏高度）
        if (rect.top <= headerHeight + 100) {
          currentActive = sections[i]
          break
        }
      }
    }
    
    if (currentActive) {
      activeElevator.value = currentActive
    }
  }
}

// 滚动到指定区域
const scrollToSection = (sectionId) => {
  const element = document.getElementById(sectionId)
  if (element) {
    const headerHeight = 70 // 顶部导航栏高度
    const elementPosition = element.getBoundingClientRect().top + window.pageYOffset
    const offsetPosition = elementPosition - headerHeight - 10
    
    window.scrollTo({
      top: offsetPosition,
      behavior: 'smooth'
    })
  }
}

// 返回顶部
const scrollToTop = () => {
  window.scrollTo({
    top: 0,
    behavior: 'smooth'
  })
}

// 生命周期
// 自动查询低库存商品
const checkLowStock = async () => {
  try {
    // 只有在用户登录且未显示过低库存提醒时才查询
    if (authStore.isLoggedIn && !authStore.lowStockAlertShown) {
      const response = await fruitStore.fetchLowStockFruits()
      if (response.code === 1 && response.data && response.data.length > 0) {
        // 有低库存商品，显示弹窗
        let message = '您有以下商品库存不足：<br><br>'
        response.data.forEach((fruit, index) => {
          message += `${index + 1}. ${fruit.name} - 库存: ${fruit.stock}<br>`
        })
        message += '<br>请及时补充库存！'
        
        await ElMessageBox.alert(message, '库存预警', {
          confirmButtonText: '确定',
          type: 'warning',
          dangerouslyUseHTMLString: true
        })
        
        // 设置低库存提醒已显示
        authStore.setLowStockAlertShown()
      }
    }
  } catch (error) {
    console.error('查询低库存商品失败:', error)
  }
}

onMounted(() => {
  // 启动自动轮播
  startAutoSlide()
  // 添加滚动监听
  window.addEventListener('scroll', handleScroll)
  // 添加窗口大小变化监听
  window.addEventListener('resize', handleResize)
  // 初始检查一次
  nextTick(() => {
    setTimeout(handleScroll, 100)
  })
  
  // 调用低库存查询
  checkLowStock()
})
  
  onUnmounted(() => {
    stopAutoSlide()
    // 移除滚动监听
    window.removeEventListener('scroll', handleScroll)
    // 移除窗口大小变化监听
    window.removeEventListener('resize', handleResize)
  })
</script>

<style scoped>
  @import '../../assets/css/base.css';
  @import '../../assets/css/common.css';

/* Vue组件特有样式 */
.home-page {
  min-height: 100vh;
  background-color: var(--bg-main);
  position: relative;
}

.banner {
  height: 500px;
  background-color: var(--banner-color);
  position: relative;
}

.banner .wrapper {
  margin-top: 70px;
  position: relative;
  height: 500px;
  overflow: hidden;
  border-radius: 8px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

/* 修复轮播图样式 */
.banner .pic {
  display: flex;
  width: 100%; /* 修改为100%而不是固定宽度 */
  transition: transform 0.5s ease;
}

.banner .pic li {
  flex: 0 0 100%; /* 每个li占据100%宽度 */
  width: 100%;
}

.banner .pic img {
  width: 100%;
  height: 500px;
  object-fit: cover;
}

.banner .wrapper {
  background-color: var(--bg-card);
  box-shadow: 0 4px 12px var(--shadow-color);
}

/* 轮播图控制按钮样式 */
.banner .prev,
.banner .next {
  position: absolute;
  top: 50%;
  transform: translateY(-50%);
  width: 40px;
  height: 40px;
  background-color: rgba(255, 255, 255, 0.7);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  z-index: 10;
  transition: background-color 0.3s;
}

.banner .prev:hover,
.banner .next:hover {
  background-color: rgba(255, 255, 255, 0.9);
  transform: translateY(-50%) scale(1.1);
}

.banner .prev {
  left: 15px;
}

.banner .next {
  right: 15px;
}

.banner .prev::before,
.banner .next::before {
  content: '';
  width: 10px;
  height: 10px;
  border-left: 2px solid #333;
  border-bottom: 2px solid #333;
}

.banner .prev::before {
  transform: rotate(45deg);
  margin-left: 4px;
}

.banner .next::before {
  transform: rotate(-135deg);
  margin-right: 4px;
}

/* 圆点指示器样式 - 添加底部阴影 */
.banner ol {
  position: absolute;
  bottom: 15px;
  left: 50%;
  transform: translateX(-50%);
  display: flex;
  gap: 8px;
  z-index: 10;
  padding: 8px 16px;
  border-radius: 20px;
  /* 添加黑色渐变背景 */
  background: linear-gradient(
    to top,
    rgba(0, 0, 0, 0.6) 0%,
    rgba(0, 0, 0, 0.4) 50%,
    rgba(0, 0, 0, 0.2) 100%
  );
  backdrop-filter: blur(2px);
}

.banner ol li {
  width: 10px;
  height: 10px;
  border-radius: 50%;
  background-color: rgba(255, 255, 255, 0.6);
  cursor: pointer;
  transition: all 0.3s ease;
  border: 1px solid rgba(255, 255, 255, 0.3);
}

.banner ol li.current {
  background-color: #fff;
  transform: scale(1.2);
  box-shadow: 0 0 8px rgba(255, 255, 255, 0.8);
}

.banner ol li:hover {
  background-color: rgba(255, 255, 255, 0.9);
  transform: scale(1.1);
}

/* 电梯导航样式 */
.elevator-nav {
  position: fixed;
  right: 10px;
  top: 50%;
  transform: translateY(-50%);
  z-index: 900;
  opacity: 0;
  animation: fadeIn 0.5s forwards;
  animation-delay: 0.3s;
}

.elevator-fixed {
  opacity: 1;
}

/* 移动端AI助手按钮样式 */
.fixed-ai-btn {
  position: fixed;
  bottom: 80px; /* 放在底部菜单栏上方 */
  left: 20px;
  width: 56px;
  height: 56px;
  border-radius: 50%;
  border: none;
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  z-index: 999;
  box-shadow: 0 6px 20px rgba(255, 107, 107, 0.4);
  transition: all 0.3s ease;
  animation: pulse 2s infinite;
}

.fixed-ai-btn:hover {
  background: linear-gradient(135deg, #ff4757 0%, #ff3838 100%);
  transform: scale(1.1);
  box-shadow: 0 8px 25px rgba(255, 107, 107, 0.6);
}


@keyframes pulse {
  0% {
    box-shadow: 0 0 0 0 rgba(137, 107, 255, 0.7);
  }
  70% {
    box-shadow: 0 0 0 10px rgba(255, 107, 107, 0);
  }
  100% {
    box-shadow: 0 0 0 0 rgba(255, 107, 107, 0);
  }
}
  .footer-line{
  display: none;
}
 /* 移动端底部菜单栏样式 */
 .mobile-bottom-nav {
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    height: 60px;
    background: white;
    display: flex;
    align-items: center;
    justify-content: space-around;
    border-top: 1px solid rgba(0, 0, 0, 0.1);
    z-index: 999;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.05);
    display: none; /* 默认隐藏，在媒体查询中显示 */
  }
  
  .nav-item {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    flex: 1;
    height: 100%;
    cursor: pointer;
    transition: all 0.3s ease;
  }
  
  .nav-item.active {
    color: #27ba9b;
  }
  
  .nav-item.active .nav-icon {
    color: #27ba9b;
  }
  
  .nav-icon {
    font-size: 22px;
    margin-bottom: 4px;
    color: #666;
    transition: all 0.3s ease;
  }
  
  .nav-text {
    font-size: 12px;
    color: #666;
    transition: all 0.3s ease;
  }
  
  .nav-item.active .nav-text {
    color: #27ba9b;
    font-weight: 500;
  }
  
  .nav-item:hover {
    background-color: rgba(39, 186, 155, 0.05);
  }
@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(-50%) translateX(20px);
  }
  to {
    opacity: 1;
    transform: translateY(-50%) translateX(0);
  }
}

.elevator-content {
  background: white;
  border-radius: 12px;
  box-shadow: 0 6px 24px rgba(0, 0, 0, 0.12);
  overflow: hidden;
  margin-bottom: 10px;
}

.elevator-item {
  display: flex;
  align-items: center;
  padding: 12px 16px;
  cursor: pointer;
  transition: all 0.3s ease;
  border-bottom: 1px solid rgba(0, 0, 0, 0.05);
  position: relative;
}

.elevator-item:last-child {
  border-bottom: none;
}

.elevator-item:hover {
  background-color: rgba(39, 186, 155, 0.08);
}

.elevator-item.active {
  background-color: rgba(39, 186, 155, 0.15);
}

.elevator-item.active .elevator-icon {
  background: linear-gradient(135deg, #27ba9b 0%, #1e9e85 100%);
}

.elevator-item.active .elevator-icon .iconfont {
  color: white;
}

.elevator-item.active .elevator-text {
  color: #27ba9b;
  font-weight: 600;
}

.elevator-item.active::before {
  content: '';
  position: absolute;
  left: 0;
  top: 50%;
  transform: translateY(-50%);
  width: 4px;
  height: 60%;
  background: linear-gradient(135deg, #27ba9b 0%, #1e9e85 100%);
  border-radius: 0 4px 4px 0;
}

.elevator-icon {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  background-color: rgba(39, 186, 155, 0.1);
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 12px;
  transition: all 0.3s ease;
}

.elevator-icon .iconfont {
  font-size: 16px;
  color: #27ba9b;
  transition: all 0.3s ease;
}

.elevator-text {
  font-size: 13px;
  color: #666;
  font-weight: 500;
  white-space: nowrap;
  transition: all 0.3s ease;
}

.elevator-back-top {
  background: white;
  border-radius: 12px;
  box-shadow: 0 6px 24px rgba(0, 0, 0, 0.12);
  padding: 14px 16px;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-direction: column;
  transition: all 0.3s ease;
}

.elevator-back-top:hover {
  background-color: rgba(39, 186, 155, 0.1);
  transform: translateY(-2px);
  box-shadow: 0 8px 28px rgba(0, 0, 0, 0.16);
}

.elevator-back-top:hover .iconfont {
  color: #27ba9b;
  transform: translateY(-3px);
}

.elevator-back-top:hover .back-top-text {
  color: #27ba9b;
}

.elevator-back-top .iconfont {
  font-size: 22px;
  color: #888;
  margin-bottom: 4px;
  transition: all 0.3s ease;
}

.back-top-text {
  font-size: 12px;
  color: #666;
  font-weight: 500;
  transition: all 0.3s ease;
}

/* 响应式设计增强 */
@media (max-width: 768px) {
  /* 移动端调整返回按钮 */
  .fixed-home-btn {
    top: 75px;
    left: 10px;
    width: 40px;
    height: 40px;
  }
  
  .fixed-home-btn .iconfont {
    font-size: 20px;
  }
  
  .home-page .shortcut .wrapper {
    flex-direction: column;
    gap: 15px;
  }
  
  .home-page .shortcut ul {
    order: 2;
    flex-wrap: wrap;
    justify-content: center;
  }
  
  .home-page .search {
    order: 1;
    width: 90%;
    max-width: 400px;
  }
  
  /* 移动端轮播图调整 */
  .banner {
    max-height: 200px;
  }
  .banner .wrapper {
    height: 200px;
    padding: 0;
  }
  .banner .pic{
    width: 100%;
    height: 100%;
  }
  .banner .pic img {
    height: 100%;
    width: 100%;
  }
  
  /* 移动端AI按钮调整 */
  .fixed-ai-btn {
    width: 50px;
    height: 50px;
    bottom: 70px;
    left: 15px;
  }
  .footer-line{
  display: flex;
  justify-content: center;
  }
  .footer-line span{
    margin: 8px;
  }
  .fixed-ai-btn .iconfont {
    font-size: 24px;
  }
  
  /* 显示底部菜单栏 */
  .mobile-bottom-nav {
      display: flex;
    }
    
    /* 为页面内容添加底部内边距，避免被底部菜单栏遮挡 */
    .home-page {
      padding-bottom: 60px;
    }
    
    /* 隐藏电梯导航在移动端，避免重叠 */
    .elevator-nav {
      display: none !important;
    }
  /* 移动端按钮调整 */
  .banner .prev,
  .banner .next {
    width: 30px;
    height: 30px;
    /* display: none; */
  }
  
  .banner .prev::before,
  .banner .next::before {
    width: 8px;
    height: 8px;
  }
  
  /* 移动端圆点指示器调整 */
  .banner ol {
    padding: 6px 12px;
    bottom: 10px;
  }
  
  .banner ol li {
    width: 8px;
    height: 8px;
  }
  
  /* 移动端电梯导航调整 */
  .elevator-nav {
    right: 10px;
    transform: translateY(-50%) scale(0.9);
    transform-origin: right center;
  }
  
  .elevator-content {
    border-radius: 10px;
  }
  
  .elevator-item {
    padding: 10px 12px;
  }
  
  .elevator-icon {
    width: 28px;
    height: 28px;
    margin-right: 10px;
  }
  
  .elevator-icon .iconfont {
    font-size: 14px;
  }
  
  .elevator-text {
    font-size: 12px;
  }
  
  .elevator-back-top {
    padding: 12px;
    border-radius: 10px;
  }
  
  .elevator-back-top .iconfont {
    font-size: 20px;
  }
  
  .back-top-text {
    font-size: 11px;
  }
  
}

@media (max-width: 576px) {
  .elevator-nav {
    right: 8px;
    transform: translateY(-50%) scale(0.85);
  }
  
  .elevator-item {
    padding: 8px 10px;
  }
  
  .elevator-text {
    display: none;
  }
  
  .elevator-icon {
    margin-right: 0;
  }
  
  .elevator-back-top .back-top-text {
    display: none;
  }
  
  .elevator-back-top {
    padding: 10px;
  }
  
  /* 小屏幕AI按钮调整 */
  .fixed-ai-btn {
    width: 48px;
    height: 48px;
    bottom: 65px;
    left: 12px;
  }
  
  .fixed-ai-btn .iconfont {
    font-size: 22px;
  }
}
</style>