<template>
  <header class="app-header">
    <!-- Logo区域 -->
    <div class="header-logo" @click="goToHome">
      <img src="../../assets/img/logo.png" alt="网站Logo" class="logo-img">
    </div>

    <!-- 导航菜单 -->
    <nav class="header-nav">
      <ul class="nav-list">
        <li class="nav-item user-item">
          <router-link to="/my" class="nav-link user-link">
            <div class="user-avatar">
              <img :src="userAvatar" alt="用户头像">
            </div>
            <span class="user-name">{{ userName }}</span>
          </router-link>
        </li>
        
        <li class="nav-item">
          <router-link to="/page/cart" class="nav-link cart-link">
            <span class="nav-icon iconfont icon-caigou-xianxing"></span>
            <span class="nav-text">购物车</span>
          </router-link>
        </li>
        
        <li class="nav-item">
          <div class="nav-link" @click="handleSellClick">
            <span class="nav-text">出售</span>
          </div>
        </li>
        
        <li class="nav-item">
          <router-link to="/rank" class="nav-link">
            <span class="nav-text">排行榜</span>
          </router-link>
        </li>
        
        <li class="nav-item">
          <router-link to="/classify" class="nav-link">
            <span class="nav-text">分类</span>
          </router-link>
        </li>
        
        <li class="nav-item">
          <router-link to="/knowledge" class="nav-link">
            <span class="nav-text">每日知识</span>
          </router-link>
        </li>
        
        <li class="nav-item">
          <router-link to="/chart" class="nav-link">
            <span class="nav-text">数据分析</span>
          </router-link>
        </li>
        
        <li class="nav-item ai-assistant">
          <router-link to="/page/ai" class="nav-link ai-link">
            <div class="ai-avatar">
              <img :src="aiAvatar" alt="AI助手">
            </div>
            <div class="ai-info">
              <span class="ai-name">果宝</span>
              <span class="ai-tag">随便问</span>
            </div>
          </router-link>
        </li>
      </ul>
    </nav>

    <!-- 搜索按钮和搜索模态框 -->
    <div class="header-search">
      <button class="search-btn" @click="openSearchModal">
        <span class="iconfont icon-search"></span>
      </button>
    </div>

    <!-- 搜索模态框 -->
    <div v-if="showSearchModal" class="search-modal-overlay" @click="closeSearchModal">
      <div class="search-modal" @click.stop>
        <div class="search-modal-header">
          <h3>搜索水果商品</h3>
          <button class="close-btn" @click="closeSearchModal">
            <i class="fas fa-times"></i>
          </button>
        </div>
        <div class="search-modal-content">
          <Searchbox 
            v-model="searchKeyword" 
            @search="handleSearch" 
            placeholder="请输入水果名称或关键词..."
            :autofocus="true"
          />
          <div class="search-hot">
            <span class="hot-title">热门搜索：</span>
            <span class="hot-tag" @click="searchHot('苹果')">苹果</span>
            <span class="hot-tag" @click="searchHot('香蕉')">香蕉</span>
            <span class="hot-tag" @click="searchHot('葡萄')">葡萄</span>
            <span class="hot-tag" @click="searchHot('西瓜')">西瓜</span>
            <span class="hot-tag" @click="searchHot('草莓')">草莓</span>
          </div>
        </div>
      </div>
    </div>
  </header>
</template>

<script setup name="HomeHeader" lang="ts">
import pitaya from '@/assets/img/pitaya.png'
import ai from '../../assets/img/ai.png'
import { useAuthStore } from '@/stores/authStore'
import { computed, ref, onMounted } from 'vue'
import Searchbox from '../common/Searchbox.vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { userApi } from '@/apis/user'
import type { verifyStatusRes } from '@/types/userType'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()

// 搜索相关
const searchKeyword = ref('')
const showSearchModal = ref(false)

// 从路由参数获取搜索关键词
onMounted(() => {
  if (route.path === '/search' && route.query.keyword) {
    searchKeyword.value = route.query.keyword as string
  }
})

// 监听路由变化
import { watch } from 'vue'
watch(
  () => route.query.keyword,
  (newKeyword) => {
    if (route.path === '/search' && newKeyword) {
      searchKeyword.value = newKeyword as string
    }
  }
)

// 用户头像
const userAvatar = computed(() => {
  return authStore.userInfo?.avatar || pitaya
})

const aiAvatar = ai

const userName = computed(() => {
  if (!authStore.isLoggedIn) {
    return '未登录'
  }
  return authStore.userInfo?.username || '用户'
})

const goToHome = () => {
  router.push('/home')
}

// 打开搜索模态框
const openSearchModal = () => {
  showSearchModal.value = true
  document.body.style.overflow = 'hidden'
}

// 关闭搜索模态框
const closeSearchModal = () => {
  showSearchModal.value = false
  document.body.style.overflow = ''
}

// 搜索处理
const handleSearch = (keyword: string) => {
  if (!keyword.trim()) {
    ElMessage.warning('请输入搜索关键词')
    return
  }
  
  router.push({
    path: '/search',
    query: { 
      keyword: keyword.trim(),
      page: 1
    }
  })
  
  closeSearchModal()
}

// 搜索热门标签
const searchHot = (keyword: string) => {
  searchKeyword.value = keyword
  handleSearch(keyword)
}

// 处理出售按钮点击
const handleSellClick = async () => {
  // 检查是否登录
  if (!authStore.isLoggedIn) {
    ElMessage.warning('请先登录')
    // 可以跳转到登录页面
    router.push('/login')
    return
  }
  
  try {
    // 获取用户的认证状态
    const response: verifyStatusRes = await userApi.getVertifyStatus()
    
    if (response.code === 1 && response.data) {
      const { licenseStatus, rejectReason } = response.data
      
      // 检查营业执照审核状态
      if (licenseStatus === 2) {
        // 审核通过，跳转到出售页面
        router.push('/sell')
      } else {
        // 根据不同的状态给出不同的提示
        let message = ''
        let title = '店铺申请未通过'
        
        switch (licenseStatus) {
          case 0:
            message = '您尚未提交店铺申请，请先提交申请才能进行出售操作。'
            title = '未提交店铺申请'
            break
          case 1:
            message = '您的店铺申请正在审核中，请耐心等待审核结果。'
            title = '审核中'
            break
          case 3:
            message = `您的店铺申请已被拒绝${rejectReason ? `，拒绝原因：${rejectReason}` : ''}。请重新提交申请。`
            title = '审核被拒绝'
            break
          default:
            message = '您的店铺申请状态异常，请联系客服处理。'
            title = '状态异常'
        }
        
        // 显示提示对话框
        ElMessageBox.confirm(
          message,
          title,
          {
            confirmButtonText: '前往个人中心',
            cancelButtonText: '取消',
            type: 'warning',
            showClose: false,
            closeOnClickModal: false
          }
        ).then(() => {
          // 用户点击确定，跳转到个人中心页面
          router.push('/my/shop')
        }).catch(() => {
          // 用户点击取消，不做任何操作
        })
      }
    } else {
      ElMessage.error('获取店铺状态失败，请稍后重试')
    }
  } catch (error) {
    console.error('获取店铺状态失败:', error)
    ElMessage.error('获取店铺状态失败，请检查网络连接')
  }
}
</script>

<style scoped>
  /* ==================== 基础样式 ==================== */
  .app-header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    height: 70px;
    background: linear-gradient(135deg, var(--primary-color, #27ba9b) 0%, var(--primary-dark, #1e9e85) 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 0 20px;
    z-index: 1000;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
    gap: 30px;
    box-sizing: border-box;
  }
  
  .header-logo {
    flex: 0 0 auto;
    cursor: pointer;
    transition: transform 0.3s ease;
    order: 1;
  }
  
  .header-logo:hover {
    transform: scale(1.05);
  }
  
  .logo-img {
    height: 45px;
    width: auto;
    object-fit: contain;
  }
  
  .header-nav {
    flex: 0 0 auto;
    order: 2;
  }
  
  .nav-list {
    display: flex;
    align-items: center;
    list-style: none;
    margin: 0;
    padding: 0;
    gap: 15px;
    max-width: 100%;
    overflow-x: auto;
    padding-bottom: 4px;
  }
  
  .nav-list::-webkit-scrollbar {
    height: 4px;
  }
  
  .nav-list::-webkit-scrollbar-track {
    background: rgba(255, 255, 255, 0.1);
    border-radius: 2px;
  }
  
  .nav-list::-webkit-scrollbar-thumb {
    background: rgba(255, 255, 255, 0.3);
    border-radius: 2px;
  }
  
  .nav-item {
    margin: 0;
    flex-shrink: 0;
  }
  
  .nav-link {
    display: flex;
    align-items: center;
    text-decoration: none;
    color: rgba(255, 255, 255, 0.9);
    font-size: 14px;
    font-weight: 500;
    padding: 6px 12px;
    border-radius: 8px;
    transition: all 0.3s ease;
    position: relative;
    white-space: nowrap;
    cursor: pointer;
  }
  
  .nav-link:hover {
    background: rgba(255, 255, 255, 0.15);
    color: white;
    transform: translateY(-2px);
  }
  
  .user-link {
    gap: 8px;
  }
  
  .user-avatar {
    width: 34px;
    height: 34px;
    border-radius: 50%;
    overflow: hidden;
    border: 2px solid white;
  }
  
  .user-avatar img {
    width: 100%;
    height: 100%;
    object-fit: cover;
  }
  
  .user-name {
    font-weight: 600;
    max-width: 100px;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
  }
  
  .cart-link {
    position: relative;
  }
  
  .nav-icon {
    font-size: 20px;
    margin-right: 6px;
  }
  
  .nav-text {
    white-space: nowrap;
  }
  
  .ai-assistant {
    border-radius: 10px;
    padding: 5px;
  }
  
  .ai-link {
    gap: 8px;
  }
  
  .ai-avatar {
    width: 36px;
    height: 36px;
    border-radius: 50%;
    overflow: hidden;
    border: 2px solid #ff6b6b;
  }
  
  .ai-avatar img {
    width: 100%;
    height: 100%;
    object-fit: cover;
  }
  
  .ai-info {
    display: flex;
    flex-direction: column;
    align-items: flex-start;
  }
  
  .ai-name {
    font-weight: 700;
    font-size: 13px;
    color: white;
  }
  
  .ai-tag {
    font-size: 11px;
    color: rgba(255, 255, 255, 0.8);
    background: rgba(255, 107, 107, 0.2);
    padding: 2px 6px;
    border-radius: 10px;
    margin-top: 2px;
  }
  
  .header-search {
    flex: 0 0 auto;
    order: 3;
  }
  
  .search-btn {
    width: 48px;
    height: 48px;
    border-radius: 50%;
    background: white;
    border: none;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  }
  
  .search-btn:hover {
    background: #f8f9fa;
    transform: scale(1.1);
    box-shadow: 0 6px 20px rgba(26, 234, 3, 0.5);
  }
  
  .search-btn .iconfont {
    font-size: 20px;
    color: var(--primary-color, #27ba9b);
  }
  
  /* ==================== 搜索模态框样式 ==================== */
  .search-modal-overlay {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: rgba(0, 0, 0, 0.7);
    display: flex;
    align-items: flex-start;
    justify-content: center;
    padding-top: 100px;
    z-index: 2000;
    animation: fadeIn 0.3s ease;
    box-sizing: border-box;
  }
  
  @keyframes fadeIn {
    from {
      opacity: 0;
    }
    to {
      opacity: 1;
    }
  }
  
  .search-modal {
    width: 90%;
    max-width: 700px;
    background: white;
    border-radius: 16px;
    overflow: hidden;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
    animation: slideDown 0.4s ease;
    box-sizing: border-box;
  }
  
  @keyframes slideDown {
    from {
      transform: translateY(-50px);
      opacity: 0;
    }
    to {
      transform: translateY(0);
      opacity: 1;
    }
  }
  
  .search-modal-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 20px 30px;
    background: var(--bg-third, #f8f9fa);
    border-bottom: 1px solid var(--border-color, #e0e0e0);
    box-sizing: border-box;
  }
  
  .search-modal-header h3 {
    margin: 0;
    font-size: 22px;
    color: var(--text-primary, #333333);
    font-weight: 600;
  }
  
  .close-btn {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    border: none;
    background: var(--bg-secondary, #f0f0f0);
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.3s ease;
  }
  
  .close-btn:hover {
    background: var(--bg-main);
    transform: rotate(90deg);
  }
  
  .close-btn .iconfont {
    font-size: 18px;
    color: var(--text-secondary, #666666);
  }
  
  .search-modal-content {
    padding: 40px;
    box-sizing: border-box;
  }
  
  .search-hot {
    margin-top: 30px;
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 12px;
  }
  
  .hot-title {
    font-size: 15px;
    color: var(--text-secondary, #666666);
    font-weight: 500;
  }
  
  .hot-tag {
    padding: 6px 15px;
    background: var(--bg-third, #f8f9fa);
    color: var(--text-secondary, #666666);
    border-radius: 20px;
    font-size: 14px;
    cursor: pointer;
    transition: all 0.3s ease;
  }
  
  .hot-tag:hover {
    background: var(--primary-light, rgba(39, 186, 155, 0.1));
    color: var(--primary-color, #27ba9b);
    transform: translateY(-2px);
  }
  
  /* ==================== 响应式设计 ==================== */
  @media (max-width: 1200px) {
    .app-header {
      gap: 20px;
      padding: 0 15px;
    }
    
    .nav-list {
      gap: 12px;
    }
    
    .nav-link {
      font-size: 13px;
      padding: 5px 10px;
    }
    
    .user-avatar {
      width: 32px;
      height: 32px;
    }
    
    .ai-avatar {
      width: 34px;
      height: 34px;
    }
  }
  
  @media (max-width: 992px) {
    .app-header {
      height: 60px;
      gap: 15px;
    }
    
    .logo-img {
      height: 40px;
    }
    
    .nav-list {
      gap: 8px;
    }
    
    .nav-link {
      font-size: 12px;
      padding: 4px 8px;
    }
    
    .user-name {
      max-width: 80px;
    }
    
    .search-btn {
      width: 42px;
      height: 42px;
    }
    
    .search-btn .iconfont {
      font-size: 18px;
    }
  }
  
  /* ==================== 手机端 (768px以下) ==================== */
  @media (max-width: 768px) {
    .app-header {
      width: 100vw;
      max-width: 100vw;
      justify-content: space-between;
      padding: 0 12px;
      gap: 5px;
      overflow: hidden;
      height: 60px;
    }
  
    /* Logo 调整 */
    .header-logo {
      flex: 0 0 auto;
      order: 1;
      margin-right: 0;
    }
  
    .logo-img {
      height: 32px;
    }
  
    /* 导航菜单调整 - 只显示分类和每日知识 */
    .header-nav {
      flex: 1;
      order: 2;
      margin: 0 5px;
      min-width: 0;
      overflow: hidden;
    }
  
    .nav-list {
      width: 100%;
      display: flex;
      justify-content: center;
      align-items: center;
      gap: 10px;
      padding: 0;
      margin: 0;
      overflow: visible;
    }
  
    /* 隐藏所有导航项 */
    .nav-list .nav-item {
      display: none !important;
    }
  
    /* 只显示分类（第5个li）和每日知识（第6个li） */
    .nav-list .nav-item:nth-child(4),
    .nav-list .nav-item:nth-child(5),
    .nav-list .nav-item:nth-child(6) {
      display: flex !important;
      flex: 0 0 auto;
    }
  
    /* 调整这两个项的样式 */
    .nav-item:nth-child(4) .nav-link,
    .nav-item:nth-child(5) .nav-link,
    .nav-item:nth-child(6) .nav-link {
      padding: 6px 10px !important;
      font-size: 13px !important;
      color: white !important;
      background: rgba(255, 255, 255, 0.1);
      border-radius: 20px;
      min-width: 70px;
      max-width: 90px;
      justify-content: center;
      text-align: center;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }
  
    /* 隐藏其他元素 */
    .nav-item:nth-child(4) .nav-icon,
    .nav-item:nth-child(5) .nav-icon,
    .nav-item:nth-child(6) .nav-icon,
    .user-avatar,
    .user-name,
    .ai-avatar,
    .ai-info {
      display: none !important;
    }
  
    /* 显示文本 */
    .nav-item:nth-child(4) .nav-text,
    .nav-item:nth-child(5) .nav-text,
    .nav-item:nth-child(6) .nav-text {
      display: inline !important;
      font-size: 13px;
      font-weight: 500;
      overflow: hidden;
      text-overflow: ellipsis;
      white-space: nowrap;
    }
  
    /* 搜索按钮调整 */
    .header-search {
      flex: 0 0 auto;
      order: 3;
    }
  
    .search-btn {
      width: 38px;
      height: 38px;
      flex-shrink: 0;
    }
  
    .search-btn .iconfont {
      font-size: 18px;
    }
  
    /* 手机端搜索模态框修复 */
    .search-modal-overlay {
      padding-top: 80px;
      align-items: flex-start;
      justify-content: center;
      padding: 20px;
    }
    
    .search-modal {
      width: 95vw !important;
      max-width: 95vw !important;
      margin: 0;
      position: relative;
      overflow-y: auto;
      max-height: 80vh;
    }
    
    .search-modal-header {
      padding: 15px 20px;
      position: sticky;
      top: 0;
      background: white;
      z-index: 1;
    }
    
    .search-modal-header h3 {
      font-size: 18px;
    }
    
    .close-btn {
      width: 36px;
      height: 36px;
    }
    
    .search-modal-content {
      padding: 20px;
    }
    
    .search-hot {
      margin-top: 20px;
      justify-content: center;
    }
    
    .hot-title {
      font-size: 14px;
      margin-bottom: 8px;
      width: 100%;
      text-align: center;
    }
    
    .hot-tag {
      padding: 5px 12px;
      font-size: 13px;
      margin: 3px;
    }
  }
  
  /* ==================== 小屏幕手机优化 (480px以下) ==================== */
  @media (max-width: 480px) {
    .app-header {
      padding: 0 8px;
      gap: 3px;
    }
  
    .logo-img {
      height: 30px;
    }
  
    /* 导航项调整 */
    .nav-item:nth-child(4) .nav-text,
    .nav-item:nth-child(5) .nav-link,
    .nav-item:nth-child(6) .nav-link {
      padding: 5px 8px !important;
      font-size: 12px !important;
      min-width: 60px;
      max-width: 75px;
    }
    .nav-item:nth-child(4) .nav-text,
    .nav-item:nth-child(5) .nav-text,
    .nav-item:nth-child(6) .nav-text {
      font-size: 12px;
    }
  
    .nav-list {
      gap: 5px;
    }
  
    /* 搜索按钮 */
    .search-btn {
      width: 36px;
      height: 36px;
    }
  
    .search-btn .iconfont {
      font-size: 16px;
    }
  
    /* 小屏幕搜索模态框优化 */
    .search-modal-overlay {
      padding: 15px;
      padding-top: 60px;
    }
    
    .search-modal {
      width: 100vw !important;
      max-width: 100vw !important;
      border-radius: 12px 12px 0 0;
      max-height: 85vh;
      animation: slideUp 0.4s ease;
    }
    
    @keyframes slideUp {
      from {
        opacity: 0;
        transform: translateY(100px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }
    
    .search-modal-header {
      padding: 12px 15px;
    }
    
    .search-modal-header h3 {
      font-size: 16px;
    }
    
    .search-modal-content {
      padding: 15px;
    }
    
    .search-hot {
      flex-direction: column;
      align-items: center;
      gap: 8px;
    }
    
    .hot-title {
      margin-bottom: 5px;
    }
    
    .hot-tag {
      width: 100%;
      text-align: center;
      padding: 8px;
      margin: 2px 0;
    }
  }
  
  /* ==================== 极窄屏幕 (375px以下，如iPhone SE) ==================== */
  @media (max-width: 375px) {
    .app-header {
      padding: 0 6px;
    }
  
    .logo-img {
      height: 28px;
    }
    .nav-item:nth-child(4) .nav-link,
    .nav-item:nth-child(5) .nav-link,
    .nav-item:nth-child(6) .nav-link {
      padding: 4px 6px !important;
      font-size: 11px !important;
      min-width: 55px;
      max-width: 65px;
    }
    .nav-item:nth-child(4) .nav-link,
    .nav-item:nth-child(5) .nav-text,
    .nav-item:nth-child(6) .nav-text {
      font-size: 11px;
    }
  
    .search-btn {
      width: 34px;
      height: 34px;
    }
  
    /* 极窄屏幕搜索模态框优化 */
    .search-modal-overlay {
      padding: 10px;
      padding-top: 50px;
    }
    
    .search-modal {
      max-height: 90vh;
    }
    
    .search-modal-header {
      padding: 10px 12px;
    }
    
    .search-modal-header h3 {
      font-size: 15px;
    }
    
    .close-btn {
      width: 32px;
      height: 32px;
    }
    
    .search-modal-content {
      padding: 12px;
    }
    
    .hot-tag {
      padding: 6px;
      font-size: 12px;
    }
  }
  
  /* ==================== 确保所有元素不超出屏幕 ==================== */
  @media (max-width: 768px) {
    .app-header * {
      max-width: 100%;
      box-sizing: border-box;
    }
    
    /* 确保三个部分的比例分配 */
    .header-logo,
    .header-nav,
    .header-search {
      flex-shrink: 1 !important;
      min-width: 0 !important;
    }
    
    /* 强制导航项不换行 */
    .nav-list {
      flex-wrap: nowrap !important;
      white-space: nowrap !important;
    }
    
    /* 确保导航列表不滚动 */
    .nav-list {
      overflow-x: visible !important;
      padding-bottom: 0 !important;
    }
    
    /* 隐藏滚动条 */
    .nav-list::-webkit-scrollbar {
      display: none;
    }
  }
  
  /* ==================== 额外安全措施 ==================== */
  @media (max-width: 768px) {
    /* 防止横向滚动 */
    html, body {
      overflow-x: hidden;
      width: 100%;
    }
    
    /* 确保AppHeader不会导致页面横向滚动 */
    .app-header {
      position: fixed;
      left: 0;
      right: 0;
      width: 100vw;
    }
  }
  </style>