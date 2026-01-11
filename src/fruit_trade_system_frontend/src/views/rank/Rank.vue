<template>
  <div class="fruit-ranking">
    <!-- 顶部品牌栏 -->
    <header class="cart-header">
      <div class="logo">
        <img src="../../assets/img/logo.png" alt="" @click="goToHome">
      </div>
      <div class="carttitle">
        <span>排行榜</span>
      </div>
    </header>

    <!-- 导航栏 -->
    <div class="rank-nav">
      <ul>
        <li 
          v-for="type in rankTypes" 
          :key="type.key"
          :class="{ active: currentRankType === type.key }"
          @click="switchRankType(type.key)"
        >
          {{ type.name }}
        </li>
      </ul>
      <Searchbox v-model="searchKeyword" @search="handleSearch" class="searchbox pc-only" />
    </div>

    <!-- 加载状态 -->
    <div v-if="rankingLoading" class="loading-container">
      <el-skeleton :rows="5" animated />
    </div>

    <!-- 内容区域 -->
    <div v-else class="brand-content-wrapper">
      <div 
        class="content-item" 
        v-for="(fruit, index) in displayedFruits" 
        :key="fruit.id"
        :class="getRankClass(index)"
        @click="goToDetail(fruit.id)"
      >
        <!-- 排名徽章 -->
        <div class="rank-badge">
          <div class="rank-number">{{ index + 1 }}</div>
          <div class="rank-text pc-only">{{ getRankBadgeText(index) }}</div>
        </div>
        
        <div class="item-main">
          <!-- 商品图片区域 -->
          <div class="product-image-container">
            <div class="product-image">
              <img :src="getImageUrl(fruit.mainImage)" :alt="fruit.name" @error="handleImageError">
              <div class="image-overlay pc-only">
                <div class="quick-actions">
                  <el-button 
                    type="primary" 
                    size="small" 
                    circle
                    @click.stop="handleAddToCart(fruit)"
                  >
                    <el-icon><ShoppingCart /></el-icon>
                  </el-button>
                  <el-button 
                    type="success" 
                    size="small" 
                    circle
                    @click.stop="handleBuyNow(fruit)"
                  >
                    <el-icon><ShoppingBag /></el-icon>
                  </el-button>
                </div>
              </div>
            </div>
            <div class="product-tags">
              <el-tag 
                v-if="index === 0" 
                type="danger" 
                size="small"
                class="hot-tag"
              >
                热销榜首
              </el-tag>
              <el-tag 
                v-else-if="index === 1" 
                type="warning" 
                size="small"
                class="hot-tag"
              >
                强力推荐
              </el-tag>
              <el-tag 
                v-else-if="index === 2" 
                type="success" 
                size="small"
                class="hot-tag"
              >
                新品上市
              </el-tag>
              <el-tag 
                v-else-if="fruit.isNew === 1"
                type="success" 
                size="small"
                class="hot-tag"
              >
                新品
              </el-tag>
              <el-tag 
                v-else-if="fruit.isHot === 1"
                type="danger" 
                size="small"
                class="hot-tag"
              >
                热销
              </el-tag>
              <el-tag 
                v-else
                type="info" 
                size="small"
                class="hot-tag"
              >
                精选好物
              </el-tag>
            </div>
          </div>
          
          <!-- 商品信息区域 -->
          <div class="product-info">
            <div class="product-header">
              <h3 class="product-name" @click.stop="goToDetail(fruit.id)">{{ fruit.name }}</h3>
              <div class="product-rating pc-only">
                <el-rate
                  :model-value="fruit.rating || 0"
                  disabled
                  show-score
                  text-color="#ff9900"
                  score-template="{value}"
                />
                <span class="rating-text">分</span>
              </div>
            </div>
            
            <div class="product-desc pc-only">
              {{ fruit.detail || '暂无描述' }}
            </div>
            
            <!-- 卖家信息 - PC端显示 -->
            <div class="seller-info pc-only">
              <div class="seller-avatar">
                <el-avatar :size="32" :src="getSellerAvatar(fruit.sellerId)" />
              </div>
              <div class="seller-details">
                <div class="seller-name">{{ getSellerName(fruit.sellerId) }}</div>
                <div class="seller-badge">金牌卖家</div>
              </div>
            </div>
            
            <!-- 指标信息 - PC端显示全部 -->
            <div class="indicator-info pc-only">
              <div class="indicator-item">
                <el-icon><Star /></el-icon>
                <span class="indicator-label">评分</span>
                <span class="indicator-value">{{ (fruit.rating || 0).toFixed(1) }}分</span>
              </div>
              <div class="indicator-item">
                <el-icon><TrendCharts /></el-icon>
                <span class="indicator-label">销量</span>
                <span class="indicator-value">{{ fruit.saleCount || 0 }}份</span>
              </div>
              <div class="indicator-item">
                <el-icon><Clock /></el-icon>
                <span class="indicator-label">浏览</span>
                <span class="indicator-value">{{ fruit.viewCount || 0 }}次</span>
              </div>
            </div>
            
            <!-- 手机端指标信息 - 根据排行类型显示不同指标 -->
            <div class="mobile-indicator mobile-only">
              <div class="indicator-item" v-if="currentRankType === 'sale'">
                <el-icon><TrendCharts /></el-icon>
                <span class="indicator-value">{{ fruit.saleCount || 0 }}份</span>
              </div>
              <div class="indicator-item" v-else-if="currentRankType === 'rating'">
                <el-icon><Star /></el-icon>
                <span class="indicator-value">{{ (fruit.rating || 0).toFixed(1) }}分</span>
              </div>
              <div class="indicator-item" v-else-if="currentRankType === 'latest'">
                <el-icon><Clock /></el-icon>
                <span class="indicator-value">{{ formatDate(fruit.createdAt) }}</span>
              </div>
            </div>
          </div>
          
          <!-- 价格和操作区域 -->
          <div class="price-action-section">
            <div class="price-section">
              <div class="current-price">￥{{ formatPrice(fruit.price) }}</div>
              <div class="original-price pc-only" v-if="fruit.originalPrice && fruit.originalPrice > fruit.price">
                ￥{{ formatPrice(fruit.originalPrice) }}
              </div>
              <div class="discount-tag pc-only" v-if="fruit.originalPrice && fruit.originalPrice > fruit.price">
                <el-tag type="danger" size="small">
                  {{ calculateDiscount(fruit) }}折
                </el-tag>
              </div>
            </div>
            
            <div class="stock-info pc-only">
              库存: {{ fruit.stock || 0 }}{{ fruit.unit || '份' }}
            </div>
            
            <div class="action-buttons ">
              <el-button 
                type="success" 
                class="buynow"
                @click.stop="handleBuyNow(fruit)"
                :icon="ShoppingBag"
                :disabled="!fruit.stock || fruit.stock <= 0"
              >
                立即购买
              </el-button>
              <el-button 
                type="primary" 
                class="tocart"
                @click.stop="handleAddToCart(fruit)"
                :icon="ShoppingCart"
                :disabled="!fruit.stock || fruit.stock <= 0"
              >
                加入购物车
              </el-button>
            </div>
          </div>
        </div>
      </div>

      <!-- 空状态 -->
      <div v-if="displayedFruits.length === 0" class="empty-state">
        <el-empty description="暂无排行榜数据" />
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRouter } from 'vue-router'
import { 
  ShoppingCart, 
  ShoppingBag, 
  Star, 
  TrendCharts,
  Clock
} from '@element-plus/icons-vue'
import { ElMessage,ElLoading } from 'element-plus'
import Searchbox from '@/components/common/Searchbox.vue'
import { useFruitStore } from '@/stores/fruitStore'
import { userApi } from '@/apis/user'
import { useCartStore } from '@/stores/cartStore'
import { useAuthStore } from '@/stores/authStore'

// Store
const fruitStore = useFruitStore()
const cartStore = useCartStore()
const authStore = useAuthStore()
const router = useRouter()

// 响应式数据
const currentRankType = ref('sale')
const searchKeyword = ref('')
const rankingLoading = ref(false)
const sellerInfoCache = ref({}) // 缓存卖家信息

// 排行类型配置 - 与后端对应
const rankTypes = ref([
  { name: '销量排行', key: 'sale', label: '销量' },
  { name: '评分排行', key: 'rating', label: '评分' },
  { name: '新品排行', key: 'latest', label: '最新' }
])

// 计算属性：显示的水果列表（支持搜索）
const displayedFruits = computed(() => {
  let fruits = fruitStore.getRankingByType(currentRankType.value)
  
  // 搜索过滤
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    fruits = fruits.filter(fruit => 
      fruit.name.toLowerCase().includes(keyword) || 
      (fruit.description && fruit.description.toLowerCase().includes(keyword))
    )
  }
  
  return fruits
})

// 跳转到商品详情页
const goToDetail = (fruitId) => {
  router.push(`/detail/${fruitId}`)
}

// 切换排行类型
const switchRankType = async (type) => {
  currentRankType.value = type
  await loadRankingData()
}

// 加载排行榜数据
const loadRankingData = async () => {
  const loadingInstance = ElLoading.service({
    lock: true,
    text: '加载中...',
  })
  try {
    rankingLoading.value = true
    await fruitStore.fetchRankings(currentRankType.value, 20)
    
    // 排行榜数据加载完成后立即关闭 loading
    loadingInstance.close()
    
    // 异步加载卖家信息，不阻塞页面显示
    setTimeout(() => {
      loadSellersInfo()
    }, 100)
    
  } catch (error) {
    ElMessage.error('加载排行榜数据失败')
    console.error('加载排行榜数据失败:', error)
    loadingInstance.close()
  } finally {
    rankingLoading.value = false
  }
}

// 加载卖家信息
const loadSellersInfo = async () => {
  const fruits = displayedFruits.value
  const sellerIds = [...new Set(fruits.map(fruit => fruit.sellerId))] // 去重
  
  // 过滤已缓存的卖家
  const uncachedSellerIds = sellerIds.filter(sellerId => !sellerInfoCache.value[sellerId])
  
  if (uncachedSellerIds.length === 0) return
  
  try {
    // 使用 Promise.all 并行请求所有卖家信息
    const requests = uncachedSellerIds.map(sellerId => 
      userApi.getUserInfoById(sellerId).then(response => {
        if (response.code === 1 && response.data) {
          sellerInfoCache.value[sellerId] = response.data
        } else {
          // 设置默认值
          sellerInfoCache.value[sellerId] = {
            username: `卖家${sellerId}`,
            avatar: '/src/assets/img/pitaya.png'
          }
        }
        return sellerId
      }).catch(error => {
        console.error(`获取卖家 ${sellerId} 信息失败:`, error)
        sellerInfoCache.value[sellerId] = {
          username: `卖家${sellerId}`,
          avatar: '/src/assets/img/pitaya.png'
        }
        return sellerId
      })
    )
    
    await Promise.all(requests)
  } catch (error) {
    console.error('批量获取卖家信息失败:', error)
  }
}

const getUserInfo = () => {
  try {
    const userInfoStr = localStorage.getItem('userInfo')
    if (userInfoStr) {
      return JSON.parse(userInfoStr)
    }
    return null
  } catch (error) {
    console.error('获取用户信息失败:', error)
    return null
  }
}

const goToHome=()=>{
  router.push('/home')
}

// 获取图片URL
const getImageUrl = (imagePath) => {
  if (!imagePath) return "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png"
  if (imagePath.startsWith('http')) return imagePath
  return imagePath
}

// 图片加载失败处理
const handleImageError = (event) => {
  event.target.src = "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png"
}

// 获取卖家头像
const getSellerAvatar = (sellerId) => {
  const sellerInfo = sellerInfoCache.value[sellerId]
  if (sellerInfo && sellerInfo.avatar) {
    return getImageUrl(sellerInfo.avatar)
  }
  return "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png"
}

// 获取卖家名称
const getSellerName = (sellerId) => {
  const sellerInfo = sellerInfoCache.value[sellerId]
  if (sellerInfo) {
    if (sellerInfo.shopName) {
      return sellerInfo.shopName
    }
    if (sellerInfo.username) {
      return `${sellerInfo.username}的小店`
    }
  }
  // 如果卖家信息不存在，返回默认值
  return `卖家${sellerId}的小店`
}

const userId = computed(() => {
  return authStore.userInfo.id
})

// 获取排名徽章的文本
const getRankBadgeText = (index) => {
  if (index === 0) return '冠军'
  if (index === 1) return '亚军'
  if (index === 2) return '季军'
  return '优选'
}

// 获取排名类名
const getRankClass = (index) => {
  if (index === 0) return 'top1'
  if (index === 1) return 'top2'
  if (index === 2) return 'top3'
  return 'other'
}

// 计算折扣
const calculateDiscount = (fruit) => {
  if (!fruit.originalPrice || fruit.originalPrice <= fruit.price) return 10
  const discount = Math.round((fruit.price / fruit.originalPrice) * 10)
  return Math.max(1, Math.min(10, discount))
}

// 格式化价格
const formatPrice = (price) => {
  if (price === null || price === undefined || isNaN(price)) {
    return '0.00'
  }
  // 确保 price 是数字
  const numPrice = typeof price === 'string' ? parseFloat(price) : Number(price)
  return numPrice.toFixed(2)
}

// 格式化日期
const formatDate = (dateString) => {
  if (!dateString) return '未知时间'
  const date = new Date(dateString)
  // 只显示年月日，避免太长
  return date.toLocaleDateString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  })
}

// 搜索处理
const handleSearch = () => {
  // 搜索逻辑已经在计算属性中处理
}

// 购买按钮点击事件
const handleBuyNow = async (fruit) => {
  if (!fruit.stock || fruit.stock <= 0) {
    ElMessage.warning('该商品暂无库存')
    return
  }
  
  // 检查用户是否登录
  const userInfo = getUserInfo()
  if (!userInfo || !userInfo.id) {
    ElMessage.warning('请先登录')
    router.push('/')
    return
  }

  try {
    // 从排行榜购买，数量固定为1
    const quantity = 1
    
    // 跳转到结算页面，标记为直接购买
    // 添加时间戳确保每次都是新的请求
    const timestamp = new Date().getTime()
    router.push({
      path: '/settle',
      query: {
        productId: fruit.id,  // 改为单个商品ID
        quantity: quantity,
        directBuy: 'true',
        source: 'rank',
        t: timestamp  // 添加时间戳
      }
    })
  } catch (error) {
    console.error('跳转结算页面失败:', error)
    ElMessage.error('操作失败，请重试')
  }
}

// 加入购物车按钮点击事件
const handleAddToCart = async (fruit) => {
  if (!fruit.stock || fruit.stock <= 0) {
    ElMessage.warning('该商品暂无库存')
    return
  }
  
  // 检查用户是否登录
  const userInfo = getUserInfo()

  try {
    // 确保使用原始值
    const addToCartData = {
      userId: userInfo.id,
      productId: fruit.id,
      quantity: 1
    }
    
    const response = await cartStore.addToCart(addToCartData)
    if (response.code === 1) {
      ElMessage.success(`已成功将 ${fruit.name} 加入购物车`)
    } else {
      ElMessage.error(response?.msg || '加入购物车失败')
    }
  } catch (error) {
    console.error('提交失败:', error)
    ElMessage.error('加入购物车失败，请重试')
  }
}

// 监听排行榜数据变化，自动加载卖家信息
watch(displayedFruits, (newFruits) => {
  if (newFruits.length > 0) {
    loadSellersInfo()
  }
})

// 组件挂载后的初始化
onMounted(async () => {
  window.scrollTo(0, 0)
  await loadRankingData()
})
</script>

<style scoped>
/* 原有样式保持不变，只添加点击相关的样式 */

.content-item {
  cursor: pointer;
  transition: all 0.3s ease;
}

.content-item:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

.product-name {
  cursor: pointer;
  transition: color 0.3s ease;
}

.product-name:hover {
  color: #27ba9b;
}

/* 手机端专属元素 */
.mobile-only {
  display: none;
}

/* 其他样式保持不变 */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
}

.cart-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px;
  background-color: var(--bg-card);
  border-bottom: 1px solid #eee;
  margin: 0 auto;
  width: 1000px;
  background-color: rgba(0,0,0,0);
  position: relative;
}

.logo img{
  width: 175px;
  height: 80px;
  cursor: pointer;
}

.carttitle {
  font-size: 18px;
  font-weight: bold;
  position: absolute;
  left: 210px;
  border-left: 2px solid #5EB69C;
}

.carttitle span{
  margin-left: 15px;
}

.fruit-ranking {
  background-color: var(--bg-main);
  color: #333;
  line-height: 1.6;
  min-height: 100vh;
}

.rank-nav {
  max-width: 1000px;
  margin: 0 auto;
  background-color: var(--bg-card);
  padding: 15px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-bottom: 1px solid #eaeaea;
  overflow-x: auto;
}

.rank-nav ul {
  display: flex;
  list-style: none;
  gap: 20px;
}

.rank-nav li {
  padding: 8px 15px;
  cursor: pointer;
  transition: all 0.3s ease;
  font-weight: 500;
  white-space: nowrap;
  background: transparent;
  border-bottom: 2px solid transparent;
}

.rank-nav li.active {
  color: #27ba9b;
  border-bottom: 2px solid #27ba9b;
}

.brand-content-wrapper {
  max-width: 1000px;
  margin: 20px auto;
  padding: 0 15px;
}

.content-item {
  background-color: var(--bg-card);
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  overflow: hidden;
  transition: all 0.3s ease;
  position: relative;
  margin-bottom: 20px;
  display: flex;
  padding: 20px;
  border-left: 4px solid transparent;
}

.content-item:hover {
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

/* 排名特殊样式 */
.content-item.top1 {
  border-left-color: #ffd700;
  background: linear-gradient(to right, #fffaf0, var(--bg-card));
}

.content-item.top2 {
  border-left-color: #c0c0c0;
  background: linear-gradient(to right, #f8f8f8, var(--bg-card));
}

.content-item.top3 {
  border-left-color: #cd7f32;
  background: linear-gradient(to right, #fef8f0, var(--bg-card));
}

/* 排名徽章 */
.rank-badge {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  width: 70px;
  margin-right: 20px;
  flex-shrink: 0;
}

.rank-number {
  font-size: 28px;
  font-weight: bold;
  height: 50px;
  width: 50px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  margin-bottom: 8px;
}

.content-item.top1 .rank-number {
  background: #ffd700;
  color: #fff;
  box-shadow: 0 4px 10px rgba(255, 215, 0, 0.3);
}

.content-item.top2 .rank-number {
  background: #c0c0c0;
  color: #fff;
  box-shadow: 0 4px 10px rgba(192, 192, 192, 0.3);
}

.content-item.top3 .rank-number {
  background: #cd7f32;
  color: #fff;
  box-shadow: 0 4px 10px rgba(205, 127, 50, 0.3);
}

.content-item.other .rank-number {
  background: #27ba9b;
  color: #fff;
  box-shadow: 0 4px 10px rgba(39, 186, 155, 0.3);
}

.rank-text {
  font-size: 14px;
  font-weight: 500;
  color: #666;
}

/* 主内容区域 */
.item-main {
  display: flex;
  flex: 1;
  gap: 20px;
}

/* 商品图片区域 */
.product-image-container {
  position: relative;
  flex-shrink: 0;
}

.product-image {
  width: 160px;
  height: 160px;
  border-radius: 10px;
  overflow: hidden;
  position: relative;
}

.product-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.5s ease;
}

.image-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.3);
  display: flex;
  align-items: center;
  justify-content: center;
  opacity: 0;
  transition: opacity 0.3s ease;
}

.content-item:hover .image-overlay {
  opacity: 1;
}

.content-item:hover .product-image img {
  transform: scale(1.1);
}

.quick-actions {
  display: flex;
  gap: 10px;
}

.product-tags {
  margin-top: 10px;
  display: flex;
  justify-content: center;
}

/* 商品信息区域 */
.product-info {
  flex: 1;
  display: flex;
  flex-direction: column;
}

.product-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 10px;
}

.product-name {
  font-size: 18px;
  font-weight: bold;
  margin: 0;
  flex: 1;
}

.product-rating {
  display: flex;
  align-items: center;
  gap: 5px;
}

.rating-text {
  font-size: 14px;
  color: #666;
}

.product-desc {
overflow: hidden;
text-overflow: ellipsis;
display: -webkit-box;
-webkit-line-clamp: 2;
-webkit-box-orient: vertical;
color: #666;
font-size: 14px;
margin-bottom: 15px;
line-height: 1.5;
}

/* 卖家信息 */
.seller-info {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 15px;
}

.seller-details {
  flex: 1;
}

.seller-name {
  font-weight: 500;
  font-size: 14px;
  margin-bottom: 4px;
}

.searchbox{
  max-width: 40%;
}

.seller-badge {
  background: #fff8e6;
  color: #ffb300;
  padding: 2px 6px;
  border-radius: 4px;
  font-size: 12px;
  display: inline-block;
}

/* 指标信息 - PC端 */
.indicator-info {
  display: flex;
  gap: 20px;
  background: #f8f9fa;
  padding: 12px;
  border-radius: 8px;
  margin-bottom: 10px;
}

.indicator-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
}

.indicator-label {
  color: #666;
}

.indicator-value {
  font-weight: 500;
  color: #333;
}

/* 手机端指标信息 */
.mobile-indicator {
  margin-top: 8px;
  margin-bottom: 8px;
}

.mobile-indicator .indicator-item {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 13px;
  color: #666;
}

.mobile-indicator .indicator-item .el-icon {
  font-size: 14px;
  color: #27ba9b;
}

.mobile-indicator .indicator-value {
  font-weight: 500;
  color: #333;
}

/* 价格和操作区域 */
.price-action-section {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  justify-content: space-between;
  width: 180px;
  flex-shrink: 0;
}

.price-section {
  text-align: right;
}

.current-price {
  font-size: 22px;
  font-weight: bold;
  color: #e74c3c;
  margin-bottom: 5px;
}

.original-price {
  font-size: 14px;
  color: #999;
  text-decoration: line-through;
  margin-bottom: 8px;
}

.discount-tag {
  margin-top: 5px;
}

.action-buttons {
  display: flex;
  flex-direction: column;
  gap: 10px;
  width: 100%;
}

.buynow, .tocart {
  width: 100%;
  transition: all 0.5s;
  font-weight: 600;
  border: 1px solid transparent;
}

.tocart:hover{
  color: #fff;
  background-color: #1e9e85;
  transform: translateY(-5px);
}

.buynow:hover{
  color: #fff;
  background-color: #064f81;
  transform: translateY(-5px);
}

.tocart{
  background-color: rgb(145, 224, 204);
  color:#187460;
  margin-left: 0px;
}

.buynow{
  background-color: rgb(145, 196, 224);
  color:#1c76ae;
}
@media (max-width: 1024px){
  .cart-header{
    width: 100%;
  }
}
/* ========== 手机端适配 ========== */
@media (max-width: 768px) {
  /* 隐藏PC端元素 */
  .pc-only {
    display: none !important;
  }
  
  .mobile-only {
    display: flex !important;
  }
  
  /* 调整顶部栏 */
  .cart-header {
    width: 100%;
    padding: 10px 16px;
    justify-content: flex-start;
  }
  
  .carttitle {
    position: static;
    margin-left: 16px;
    border-left: none;
    text-align: end;
  }
  
  .carttitle span {
    margin-left: 0;
    font-size: 16px;
  }
  
  /* 导航栏适配 */
  .rank-nav {
    flex-direction: column;
    gap: 15px;
    padding: 12px;
  }
  
  .rank-nav ul {
    width: 100%;
    justify-content: space-between;
    gap: 10px;
  }
  
  .rank-nav li {
    padding: 6px 12px;
    font-size: 0.9rem;
    flex: 1;
    text-align: center;
  }
  
  .searchbox {
    display: none;
  }
  
  /* 内容区域适配 */
  .brand-content-wrapper {
    padding: 0 12px;
    margin: 12px auto;
  }
  
  .content-item {
    flex-direction: row;
    padding: 12px;
    align-items: flex-start;
  }
  
  /* 排名徽章适配 */
  .rank-badge {
    flex-direction: column;
    width: 40px;
    margin-right: 12px;
    flex-shrink: 0;
    align-items: center;
  }
  
  .rank-number {
    height: 36px;
    width: 36px;
    font-size: 18px;
    margin-bottom: 4px;
  }
  
  .rank-text {
    display: none;
  }
  
  /* 主内容区域横向排列 */
  .item-main {
    flex: 1;
    display: flex;
    flex-direction: row;
    align-items: flex-start;
    gap: 12px;
  }
  
  /* 商品图片适配 */
  .product-image-container {
    flex-shrink: 0;
  }
  
  .product-image {
    width: 80px;
    height: 80px;
    border-radius: 6px;
  }
  
  .product-tags {
    margin-top: 6px;
  }
  
  .hot-tag {
    font-size: 10px !important;
    padding: 2px 6px !important;
  }
  
  /* 商品信息区域适配 */
  .product-info {
    flex: 1;
    display: flex;
    flex-direction: column;
    gap: 4px;
    min-width: 0; /* 防止文本溢出 */
  }
  
  .product-header {
    margin-bottom: 4px;
  }
  
  .product-name {
    font-size: 14px;
    line-height: 1.3;
    margin-bottom: 4px;
    overflow: hidden;
    text-overflow: ellipsis;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
  }
  
  /* 手机端指标信息 */
  .mobile-indicator {
    margin-top: 4px;
    margin-bottom: 4px;
  }
  
  .mobile-indicator .indicator-item {
    font-size: 12px;
    gap: 4px;
  }
  
  .mobile-indicator .indicator-item .el-icon {
    font-size: 12px;
  }
  
  .mobile-indicator .indicator-value {
    font-size: 12px;
    font-weight: 600;
    color: #333;
  }
  
  /* 价格区域适配 */
  .price-action-section {
    width: auto;
    flex-shrink: 0;
    align-items: flex-end;
    justify-content: flex-start;
    min-width: 70px;
  }
  
  .price-section {
    text-align: right;
  }
  
  .current-price {
    font-size: 16px;
    color: #e74c3c;
    font-weight: bold;
    margin-bottom: 0;
    white-space: nowrap;
  }
  
  /* 调整边距 */
  .content-item + .content-item {
    margin-top: 8px;
  }
  .action-buttons{
    align-items: end;
  }
  .buynow, .tocart{
    width: 5rem;
    font-size: 10px !important;
  }
  /* 空状态适配 */
  .empty-state {
    padding: 40px 20px;
  }
  
  .empty-state :deep(.el-empty__description) {
    font-size: 14px;
  }
  
  .empty-state :deep(.el-empty__image) {
    width: 80px;
    height: 80px;
  }
}

/* 小屏幕手机进一步优化 */
@media (max-width: 375px) {
  .rank-nav li {
    padding: 5px 8px;
    font-size: 12px;
  }
  
  .content-item {
    padding: 10px;
  }
  
  .rank-badge {
    width: 36px;
    margin-right: 8px;
  }
  
  .rank-number {
    height: 32px;
    width: 32px;
    font-size: 16px;
  }
  
  .item-main {
    gap: 8px;
  }
  
  .product-image {
    width: 70px;
    height: 70px;
  }
  
  .product-name {
    font-size: 13px;
    -webkit-line-clamp: 2;
  }
  
  .mobile-indicator .indicator-item {
    font-size: 11px;
  }
  
  .mobile-indicator .indicator-value {
    font-size: 11px;
  }
  
  .current-price {
    font-size: 15px;
  }
}

/* 中屏幕手机优化 */
@media (min-width: 376px) and (max-width: 768px) {
  .rank-badge {
    width: 40px;
  }
  
  .rank-number {
    height: 38px;
    width: 38px;
    font-size: 20px;
  }
  
  .product-image {
    width: 85px;
    height: 85px;
  }
  
  .product-name {
    font-size: 15px;
  }
  
  .mobile-indicator .indicator-item {
    font-size: 13px;
  }
  
  .mobile-indicator .indicator-value {
    font-size: 13px;
  }
  
  .current-price {
    font-size: 18px;
  }
}
</style>