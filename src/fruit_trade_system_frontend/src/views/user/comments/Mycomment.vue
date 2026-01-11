<!-- Mycomment.vue -->
<template>
  <div class="my-comments">
    <h3>我的评价</h3>
    
    <!-- 选项卡导航 -->
    <div class="tab-nav">
      <ul>
        <li :class="{ active: activeTab === 'sent' }">
          <a href="javascript:;" @click="switchTab('sent')">发出的评价</a>
        </li>
        <li :class="{ active: activeTab === 'received' }">
          <a href="javascript:;" @click="switchTab('received')">收到的评价</a>
        </li>
      </ul>
    </div>

    <!-- 加载状态 -->
    <div v-if="loading" class="loading-container">
      <el-skeleton :rows="5" animated />
    </div>

    <!-- 错误状态 -->
    <div v-else-if="error" class="error-container">
      <el-alert
        :title="error"
        type="error"
        show-icon
        closable
        @close="clearError"
      />
      <button class="retry-button" @click="loadComments">重试</button>
    </div>

    <!-- 评价列表 -->
    <div v-else class="comments-content">
      <!-- 发出的评价 -->
      <div v-if="activeTab === 'sent'" class="comments-list">
        <div v-if="sentComments.length === 0" class="empty-state">
          <i class="fas fa-comment"></i>
          <p>暂无发出的评价</p>
          <router-link to="/page/order" class="go-order-btn">去订单列表</router-link>
        </div>
        
        <div v-else v-for="comment in sentComments" :key="comment.id" class="comment-card">
          <div class="comment-header">
            <span class="comment-time">{{ formatDate(comment.createdAt) }}</span>
            <span class="order-id">订单号：{{ comment.orderNo }}</span>
            <span class="product-id">商品ID：{{ comment.fruitId }}</span>
          </div>
          
          <div class="comment-body">
            <div class="product-info">
              <div class="product-image" @click="goToProductDetail(comment.fruitId)">
                <img 
                  :src="getProductImage(comment.fruitId)" 
                  :alt="getProductName(comment.fruitId)"
                  @error="handleImageError"
                />
              </div>
              <div class="product-details">
                <div class="product-name" @click="goToProductDetail(comment.fruitId)">
                  {{ getProductName(comment.fruitId) || `商品 ${comment.fruitId}` }}
                </div>
                <div class="product-price" v-if="getProductPrice(comment.fruitId)">
                  ¥{{ getProductPrice(comment.fruitId) }}
                </div>
                <div class="seller-info">
                  <span class="seller-label">卖家：</span>
                  <span class="seller-name">{{ getSellerName(comment.sellerId) || `卖家 ${comment.sellerId}` }}</span>
                </div>
              </div>
            </div>
            
            <div class="comment-content">
              <div class="comment-label">我的评价：</div>
              <div class="comment-text" :class="{ 'empty-comment': !comment.comment }">
                {{ comment.comment || '（暂未填写评价内容）' }}
              </div>
              <div class="comment-stats">
                <span class="comment-date">
                  <i class="fas fa-clock"></i> {{ formatTime(comment.createdAt) }}
                </span>
              </div>
            </div>
          </div>
          
          <div class="comment-actions">
            <button 
              class="action-btn view-product-btn" 
              @click="goToProductDetail(comment.fruitId)"
            >
              <i class="fas fa-eye"></i> 查看
            </button>
            <button 
              class="action-btn delete-btn" 
              @click="deleteComment(comment)"
            >
              <i class="fas fa-trash"></i> 删除
            </button>
          </div>
        </div>
      </div>

      <!-- 收到的评价 -->
      <div v-if="activeTab === 'received'" class="comments-list">
        <div v-if="receivedComments.length === 0" class="empty-state">
          <i class="fas fa-comments"></i>
          <p>暂无收到的评价</p>
          <p class="empty-hint">您作为卖家还没有收到买家评价</p>
        </div>
        
        <div v-else v-for="comment in receivedComments" :key="comment.id" class="comment-card">
          <div class="comment-header">
            <span class="comment-time">{{ formatDate(comment.createdAt) }}</span>
            <span class="order-id">订单号：{{ comment.orderNo }}</span>
            <span class="product-id">商品ID：{{ comment.fruitId }}</span>
          </div>
          
          <div class="comment-body">
            <div class="product-info">
              <div class="product-image" @click="goToProductDetail(comment.fruitId)">
                <img 
                  :src="getProductImage(comment.fruitId)" 
                  :alt="getProductName(comment.fruitId)"
                  @error="handleImageError"
                />
              </div>
              <div class="product-details">
                <div class="product-name" @click="goToProductDetail(comment.fruitId)">
                  {{ getProductName(comment.fruitId) || `商品 ${comment.fruitId}` }}
                </div>
                <div class="buyer-info">
                  <span class="buyer-label">买家：</span>
                  <span class="buyer-name">{{ getBuyerName(comment.customerId) || `用户 ${comment.customerId}` }}</span>
                </div>
              </div>
            </div>
            
            <div class="comment-content">
              <div class="comment-label">买家评价：</div>
              <div class="comment-text">
                {{ comment.comment || '（用户未填写评价内容）' }}
              </div>
              <div class="comment-stats">
                <span class="comment-date">
                  <i class="fas fa-clock"></i> {{ formatTime(comment.createdAt) }}
                </span>
              </div>
            </div>
          </div>
          
          <div class="comment-actions">
            <button 
              class="action-btn view-product-btn" 
              @click="goToProductDetail(comment.fruitId)"
            >
              <i class="fas fa-eye"></i> 查看
            </button>
            <button 
              class="action-btn reply-btn" 
              @click="replyComment(comment)"
            >
              <i class="fas fa-reply"></i> 回复
            </button>
          </div>
        </div>
      </div>
    </div>
    
    <!-- 分页组件 -->
    <div class="pagination-container" v-if="sentComments.length > 0 || receivedComments.length > 0">
      <el-pagination
        v-model:current-page="currentPage"
        :page-size="pageSize"
        :total="totalCount"
        layout="total, prev, pager, next, jumper"
        @current-change="handlePageChange"
      />
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElLoading, ElMessageBox } from 'element-plus'
import { useCommentStore } from '@/stores/commentStore'
import { useAuthStore } from '@/stores/authStore'
import { commentApi } from '@/apis/comment'
import { fruitApi } from '@/apis/fruit'
import { userApi } from '@/apis/user'

const router = useRouter()
const authStore = useAuthStore()
const commentStore = useCommentStore()

// 响应式数据
const activeTab = ref('sent')
const loading = ref(false)
const error = ref('')
const sentComments = ref([])
const receivedComments = ref([])
const productCache = ref({}) // 缓存商品信息 {fruitId: {name, mainImage, price}}
const userCache = ref({}) // 缓存用户信息 {userId: {username, shopName, avatar}}
const currentPage = ref(1)
const pageSize = ref(10)
const totalCount = ref(0)

// 计算属性
const hasSentComments = computed(() => sentComments.value.length > 0)
const hasReceivedComments = computed(() => receivedComments.value.length > 0)

// 方法
const switchTab = (tab) => {
  activeTab.value = tab
  currentPage.value = 1
  if (tab === 'sent') {
    loadSentComments()
  } else {
    loadReceivedComments()
  }
}

const clearError = () => {
  error.value = ''
}

const loadComments = () => {
  if (activeTab.value === 'sent') {
    loadSentComments()
  } else {
    loadReceivedComments()
  }
}

const loadSentComments = async () => {
  loading.value = true
  clearError()
  const loadingInstance = ElLoading.service({
    lock: true,
    text: '加载中...',
  })
  try {
    const userId = authStore.userInfo?.id
    if (!userId) {
      error.value = '请先登录'
      return
    }
    
    const response = await commentApi.getCommentsByUserId(userId)
    console.log('发出的评价响应:', response)
    
    if (response.code === 1 && response.data) {
      sentComments.value = response.data
      totalCount.value = response.data.length
      
      // 加载商品信息和用户信息
      await loadProductInfo(response.data)
      await loadUserInfo(response.data.map(comment => comment.sellerId))
    } else {
      error.value = response.msg || '获取评价列表失败'
    }
  } catch (err) {
    error.value = err.response?.data?.msg || err.message || '网络错误'
    console.error('获取发出的评价失败:', err)
  } finally {
    loading.value = false
    loadingInstance.close()
  }
}

const loadReceivedComments = async () => {
  loading.value = true
  clearError()
  
  try {
    const userId = authStore.userInfo?.id
    if (!userId) {
      error.value = '请先登录'
      return
    }
    
    // 作为卖家，需要获取买家对我们商品的评价
    // 这里需要一个新的API来获取卖家收到的评价
    // 暂时使用占位实现
    const response = await commentApi.getCommentsByUserId(userId)
    if (response.code === 1 && response.data) {
      // 过滤出用户作为卖家收到的评价
      const received = response.data.filter(comment => comment.sellerId === userId)
      receivedComments.value = received
      totalCount.value = received.length
      
      // 加载商品信息和用户信息
      await loadProductInfo(received)
      await loadUserInfo(received.map(comment => comment.customerId))
    } else {
      error.value = response.msg || '获取评价列表失败'
    }
    
  } catch (err) {
    error.value = err.response?.data?.msg || err.message || '网络错误'
    console.error('获取收到的评价失败:', err)
  } finally {
    loading.value = false
  }
}

// 加载商品信息
const loadProductInfo = async (comments) => {
  if (!comments || comments.length === 0) return
  
  // 提取所有不重复的商品ID
  const productIds = [...new Set(comments.map(c => c.fruitId))]
  
  console.log('需要加载的商品ID:', productIds)
  
  // 并行加载所有商品信息
  const promises = productIds.map(async (productId) => {
    if (!productCache.value[productId]) {
      try {
        console.log('正在加载商品信息，ID:', productId)
        const response = await fruitApi.getFruitDetail(productId)
        console.log('商品详情响应:', response)
        
        if (response.code === 1 && response.data) {
          productCache.value[productId] = {
            name: response.data.fruitName || response.data.name,
            mainImage: response.data.mainImage,
            price: response.data.price
          }
          console.log(`商品 ${productId} 信息已缓存`, productCache.value[productId])
        } else {
          // 如果获取失败，使用默认信息
          productCache.value[productId] = {
            name: `商品 ${productId}`,
            mainImage: 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/default-product.jpg',
            price: 0
          }
          console.warn(`获取商品 ${productId} 信息失败，使用默认信息`)
        }
      } catch (err) {
        console.error(`加载商品 ${productId} 信息失败:`, err)
        // 失败时使用默认信息
        productCache.value[productId] = {
          name: `商品 ${productId}`,
          mainImage: 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/default-product.jpg',
          price: 0
        }
      }
    }
  })
  
  // 等待所有商品信息加载完成
  await Promise.all(promises)
  console.log('所有商品信息加载完成:', productCache.value)
}

// 加载用户信息
const loadUserInfo = async (userIds) => {
  if (!userIds || userIds.length === 0) return
  
  // 去重
  const uniqueUserIds = [...new Set(userIds.filter(id => id))]
  console.log('需要加载的用户ID:', uniqueUserIds)
  
  // 并行加载所有用户信息
  const promises = uniqueUserIds.map(async (userId) => {
    if (!userCache.value[userId]) {
      try {
        console.log('正在加载用户信息，ID:', userId)
        const response = await userApi.getUserInfoById(userId)
        console.log('用户信息响应:', response)
        
        if (response.code === 1 && response.data) {
          userCache.value[userId] = {
            username: response.data.username,
            shopName: response.data.shopName,
            avatar: response.data.avatar
          }
          console.log(`用户 ${userId} 信息已缓存`, userCache.value[userId])
        } else {
          // 如果获取失败，使用默认信息
          userCache.value[userId] = {
            username: `用户 ${userId}`,
            shopName: `店铺 ${userId}`,
            avatar: null
          }
          console.warn(`获取用户 ${userId} 信息失败，使用默认信息`)
        }
      } catch (err) {
        console.error(`加载用户 ${userId} 信息失败:`, err)
        // 失败时使用默认信息
        userCache.value[userId] = {
          username: `用户 ${userId}`,
          shopName: `店铺 ${userId}`,
          avatar: null
        }
      }
    }
  })
  
  // 等待所有用户信息加载完成
  await Promise.all(promises)
  console.log('所有用户信息加载完成:', userCache.value)
}

// 获取商品信息
const getProductName = (productId) => {
  return productCache.value[productId]?.name
}

const getProductImage = (productId) => {
  return productCache.value[productId]?.mainImage
}

const getProductPrice = (productId) => {
  const price = productCache.value[productId]?.price
  return price ? parseFloat(price).toFixed(2) : null
}

// 获取卖家信息（显示店铺名）
const getSellerName = (sellerId) => {
  if (!sellerId) return '未知卖家'
  const userInfo = userCache.value[sellerId]
  if (userInfo) {
    // 优先显示店铺名，如果没有店铺名则显示用户名
    return userInfo.shopName || userInfo.username || `卖家 ${sellerId}`
  }
  return `卖家 ${sellerId}`
}

// 获取买家信息（显示用户名）
const getBuyerName = (buyerId) => {
  if (!buyerId) return '未知买家'
  const userInfo = userCache.value[buyerId]
  if (userInfo) {
    // 显示用户名
    return userInfo.username || `用户 ${buyerId}`
  }
  return `用户 ${buyerId}`
}

const formatDate = (dateString) => {
  if (!dateString) return ''
  const date = new Date(dateString)
  return date.toLocaleDateString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  })
}

const formatTime = (dateString) => {
  if (!dateString) return ''
  const date = new Date(dateString)
  return date.toLocaleTimeString('zh-CN', {
    hour: '2-digit',
    minute: '2-digit'
  })
}

const handleImageError = (event) => {
  event.target.src = 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png'
}

const goToProductDetail = (productId) => {
  router.push(`/detail/${productId}`)
}

const deleteComment = async (comment) => {
  try {
    const confirm = await ElMessageBox.confirm(
      '确定要删除这条评价吗？删除后不可恢复。',
      '提示',
      {
        type: 'warning',
        confirmButtonText: '确定删除',
        cancelButtonText: '取消'
      }
    )
    
    if (confirm) {
      loading.value = true
      // TODO: 调用删除评价的API
      // const response = await commentApi.deleteComment(comment.id)
      // if (response.code === 1) {
      //   ElMessage.success('删除成功')
      //   loadSentComments()
      // }
      
      // 模拟删除成功
      setTimeout(() => {
        ElMessage.success('删除成功（演示功能）')
        if (activeTab.value === 'sent') {
          sentComments.value = sentComments.value.filter(c => c.id !== comment.id)
        } else {
          receivedComments.value = receivedComments.value.filter(c => c.id !== comment.id)
        }
        loading.value = false
      }, 1000)
    }
  } catch (err) {
    // 用户取消删除
    console.log('用户取消删除')
  }
}

const replyComment = (comment) => {
  ElMessage.info('回复评价功能正在开发中')
  // TODO: 实现回复评价功能
}

const handlePageChange = (page) => {
  currentPage.value = page
  // 这里可以添加分页加载逻辑
  console.log('切换到第', page, '页')
}

onMounted(async () => {
  // 检查用户是否登录
  if (!authStore.userInfo) {
    ElMessage.warning('请先登录')
    router.push('/')
    return
  }
  
  // 加载发出的评价
  await loadSentComments()
})
</script>

<style scoped>
/* 我的评价页面样式 */
.my-comments {
  flex: 1;
  background: var(--bg-card);
  border-radius: 8px;
}

.my-comments h3 {
  font-size: 22px;
  color: var(--text-primary);
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid var(--bd-card);
}

/* 选项卡导航 */
.tab-nav {
  border-bottom: 1px solid var(--bd-card);
  margin-bottom: 20px;
}

.tab-nav ul {
  display: flex;
  list-style: none;
  margin: 0;
  padding: 0;
}

.tab-nav li {
  margin-right: 30px;
  padding-bottom: 12px;
  position: relative;
}

.tab-nav li a {
  color: #666;
  text-decoration: none;
  font-size: 16px;
  font-weight: 500;
  padding: 5px 0;
  transition: color 0.3s;
  cursor: pointer;
}

.tab-nav li a:hover,
.tab-nav li.active a {
  color: #27ba9b;
}

.tab-nav li.active::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  width: 100%;
  height: 2px;
  background-color: #27ba9b;
}

/* 加载状态 */
.loading-container {
  text-align: center;
  padding: 40px 0;
}

.error-container {
  text-align: center;
  padding: 40px 0;
}

.retry-button {
  margin-top: 20px;
  padding: 10px 20px;
  background: #27ba9b;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

.retry-button:hover {
  background: #1e9e85;
}

/* 评价卡片 */
.comment-card {
  background: white;
  border-radius: 8px;
  padding: 20px;
  margin-bottom: 20px;
  border: 1px solid var(--bd-card);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
}

.comment-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-bottom: 12px;
  margin-bottom: 15px;
  border-bottom: 1px solid var(--bd-card);
  flex-wrap: wrap;
  gap: 10px;
}

.comment-time {
  color: #666;
  font-size: 14px;
  flex: 1;
}

.order-id,
.product-id {
  color: #27ba9b;
  font-size: 14px;
  font-weight: 500;
  margin-left: 15px;
}

.comment-body {
  display: flex;
  gap: 20px;
  margin-bottom: 15px;
}

/* 商品信息 */
.product-info {
  display: flex;
  gap: 15px;
  width: 300px;
  padding-right: 20px;
  border-right: 1px solid var(--bd-card);
}

.product-image {
  width: 80px;
  height: 80px;
  border-radius: 8px;
  overflow: hidden;
  cursor: pointer;
  flex-shrink: 0;
}

.product-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.product-details {
  flex: 1;
  min-width: 0;
}

.product-name {
  font-size: 16px;
  font-weight: 600;
  color: var(--text-primary);
  margin-bottom: 8px;
  cursor: pointer;
  transition: color 0.3s;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.product-name:hover {
  color: #27ba9b;
}

.product-price {
  font-size: 18px;
  color: #e60012;
  font-weight: bold;
  margin-bottom: 8px;
}

.seller-info,
.buyer-info {
  font-size: 14px;
  color: #666;
}

.seller-label,
.buyer-label {
  color: #999;
}

.seller-name,
.buyer-name {
  color: #27ba9b;
  font-weight: 500;
}

/* 评价内容 */
.comment-content {
  flex: 1;
  min-width: 0;
}

.comment-label {
  font-size: 14px;
  color: #999;
  margin-bottom: 8px;
}

.comment-text {
  font-size: 15px;
  line-height: 1.6;
  color: #333;
  margin-bottom: 15px;
  padding: 12px;
  background: #f9f9f9;
  border-radius: 6px;
  border: 1px solid #eee;
  min-height: 60px;
}

.comment-text.empty-comment {
  color: #999;
  font-style: italic;
}

.comment-stats {
  display: flex;
  gap: 20px;
  font-size: 14px;
  color: #666;
}

.comment-date {
  display: flex;
  align-items: center;
  gap: 5px;
}

.comment-date i {
  color: #999;
}

/* 操作按钮 */
.comment-actions {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
  padding-top: 15px;
  border-top: 1px solid #eee;
}

.action-btn {
  padding: 8px 16px;
  border-radius: 4px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  border: none;
  display: flex;
  align-items: center;
  gap: 6px;
  transition: all 0.3s ease;
}

.view-product-btn {
  background: #e5f3ef;
  color: #27ba9b;
}

.view-product-btn:hover {
  background: #aff2cf;
}

.delete-btn {
  background: #fff1f0;
  color: #ff4d4f;
}

.delete-btn:hover {
  background: #ffccc7;
}

.reply-btn {
  background: #f6ffed;
  color: #52c41a;
}

.reply-btn:hover {
  background: #d9f7be;
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #999;
}

.empty-state i {
  font-size: 60px;
  margin-bottom: 20px;
  opacity: 0.5;
}

.empty-state p {
  font-size: 16px;
  margin-bottom: 15px;
}

.empty-hint {
  font-size: 14px;
  color: #666;
}

.go-order-btn {
  display: inline-block;
  padding: 10px 20px;
  background: #27ba9b;
  color: white;
  text-decoration: none;
  border-radius: 4px;
  font-size: 14px;
  transition: background 0.3s;
}

.go-order-btn:hover {
  background: #1e9e85;
}

/* 分页样式 */
.pagination-container {
  margin-top: 30px;
  display: flex;
  justify-content: center;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .comment-body {
    flex-direction: column;
  }
  
  .product-info {
    width: 100%;
    border-right: none;
    padding-right: 0;
    padding-bottom: 15px;
    border-bottom: 1px solid var(--bd-card);
    margin-bottom: 15px;
  }
  .my-comments h3{
    display: none;
  }
  .comment-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }
  
  .order-id,
  .product-id {
    margin-left: 0;
    margin-right: 15px;
  }
  
  .comment-actions {
    justify-content: center;
    flex-wrap: wrap;
  }
  
  .comment-text {
    min-height: 40px;
  }
}
</style>