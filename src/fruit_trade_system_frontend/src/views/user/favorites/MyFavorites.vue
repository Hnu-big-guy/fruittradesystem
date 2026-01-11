<template>
  <div class="my-favorites">
    <h3>我的收藏</h3>
    <span>{{ favorites.length }}件商品</span>

    <!-- 加载状态 -->
    <div v-if="loading" class="loading-container">
      <el-skeleton :rows="5" animated />
    </div>

    <!-- 收藏商品列表 -->
    <div v-else class="favorites-list">
      <ul>
        <li 
          v-for="(favorite, index) in favorites" 
          :key="favorite.id"
          :style="{ animationDelay: `${(index + 1) * 0.1}s` }"
        >
          <div class="product-info">
            <!-- 商品图片 -->
            <div class="product-img">
              <img :src="favorite.mainImage" :alt="favorite.name" @click="goToProductDetail(favorite.id)">
            </div>
            
            <!-- 商品信息 -->
            <div class="product-details">
              <h4 @click="goToProductDetail(favorite.id)">{{ favorite.name }}</h4>
              <p class="product-desc">{{ favorite.detail || '暂无描述' }}</p>
              <div class="product-meta">
                <span class="price">¥{{ favorite.price }}</span>
                <span class="rating">评分: {{ favorite.rating || 0 }}/5</span>
                <span class="sales">销量: {{ favorite.saleCount || 0 }}</span>
              </div>
            </div>
            
            <!-- 操作按钮 -->
            <div class="actions">
              <button class="add-cart" @click="addToCart(favorite)">
                <i class="iconfont icon-caigou-xianxing"></i>
                加入购物车
              </button>
              <button class="remove-favorite" @click="removeFavorite(favorite.id)">
                <i class="fas fa-trash"></i>
                取消收藏
              </button>
            </div>
          </div>
        </li>
      </ul>

      <!-- 空状态 -->
      <div v-if="favorites.length === 0 && !loading" class="empty-state">
        <span class="iconfont icon-star"></span>
        <h4>暂无收藏</h4>
        <p>您还没有收藏任何商品</p>
        <button class="action-btn" @click="goToDiscover">去发现</button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage,ElLoading } from 'element-plus'
import { favoriteApi } from '@/apis/favorite'
import { useCartStore } from '@/stores/cartStore'
import { useAuthStore } from '@/stores/authStore'
import { requestUtils } from '@/utils/request'
const router = useRouter()
const cartStore = useCartStore()
const authStore = useAuthStore()

// 响应式数据
const favorites = ref([])
const loading = ref(false)

// 加载收藏列表
const loadFavorites = async () => {
  const loadingInstance = ElLoading.service({
    lock: true,
    text: '加载中...',
  })
  try {
    loading.value = true
    const response = await favoriteApi.getFavoriteList()
    
    if (response.code === 1 && response.data) {
      favorites.value = response.data
    } else {
      ElMessage.error(response.msg || '获取收藏列表失败')
    }
  } catch (error) {
    console.error('获取收藏列表失败:', error)
    ElMessage.error('获取收藏列表失败')
  } finally {
    loading.value = false
    loadingInstance.close()
  }
}

// 取消收藏
const removeFavorite = async (fruitId) => {
  try {
    const response = await favoriteApi.removeFavorite(fruitId)
    
    if (response.code === 1) {
      // 从列表中移除
      favorites.value = favorites.value.filter(item => item.id !== fruitId)
      requestUtils.clearAllCache()
      ElMessage.success('取消收藏成功')
    } else {
      ElMessage.error(response.msg || '取消收藏失败')
    }
  } catch (error) {
    console.error('取消收藏失败:', error)
    ElMessage.error('取消收藏失败')
  }
}

// 加入购物车
const addToCart = async (product) => {
  if (!authStore.isLoggedIn) {
    ElMessage.warning('请先登录')
    router.push('/login')
    return
  }

  try {
    const addToCartData = {
      userId: authStore.userInfo.id,
      productId: product.id,
      quantity: 1
    }
    
    const response = await cartStore.addToCart(addToCartData)
    if (response.code === 1) {
      ElMessage.success(`已添加 ${product.name} 到购物车`)
    } else {
      ElMessage.error(response?.msg || '加入购物车失败')
    }
  } catch (error) {
    console.error('加入购物车失败:', error)
    ElMessage.error('加入购物车失败，请重试')
  }
}

// 跳转到商品详情
const goToProductDetail = (productId) => {
  router.push(`/detail/${productId}`)
}

// 去发现页面
const goToDiscover = () => {
  router.push('/home')
}

// 组件挂载时加载数据
onMounted(() => {
  loadFavorites()
})
</script>

<style scoped>
.my-favorites {
  flex: 1;
  background: var(--bg-card);
  border-radius: 8px;
}

.my-favorites h3 {
  font-size: 22px;
  color: var(--text-primary);
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid #e9ecef;
}

.my-favorites > span {
  color: #666;
  font-size: 14px;
  margin-left: 10px;
}

/* 收藏列表样式 */
.favorites-list ul {
  margin-top: 20px;
  list-style: none;
  padding: 0;
}
.favorites-list li {
  background: var(--bg-third);
  border: 1px solid var(--bd-card);
  border-radius: 8px;
  padding: 20px;
  margin-bottom: 15px;
  transition: all 0.3s ease;
  opacity: 0; /* 初始状态为透明，用于动画 */
  animation: fadeInUp 0.5s ease forwards;
}

.favorites-list li:hover {
  transform: translateY(-3px);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
  border-color: #27ba9b;
}

/* 商品信息布局 */
.product-info {
  display: flex;
  align-items: center;
  gap: 20px;
}

/* 商品图片 */
.product-img {
  width: 100px;
  height: 100px;
  border-radius: 8px;
  overflow: hidden;
  cursor: pointer;
  flex-shrink: 0;
}

.product-img img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s;
}

.product-img:hover img {
  transform: scale(1.05);
}

/* 商品详情 */
.product-details {
  flex: 1;
  min-width: 0;
}

.product-details h4 {
  font-size: 18px;
  color: var(--text-primary);
  margin-bottom: 8px;
  cursor: pointer;
  transition: color 0.3s;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.product-details h4:hover {
  color: #27ba9b;
}

.product-desc {
  color: #666;
  font-size: 14px;
  margin-bottom: 10px;
  line-height: 1.4;
  display: -webkit-box;
  /* -webkit-line-clamp: 2; */
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.product-meta {
  display: flex;
  gap: 20px;
  align-items: center;
}

.price {
  color: #e60012;
  font-size: 18px;
  font-weight: 600;
}

.rating, .sales {
  color: #666;
  font-size: 14px;
}

/* 操作按钮 */
.actions {
  display: flex;
  flex-direction: column;
  gap: 10px;
  flex-shrink: 0;
}

.add-cart {
  background: #e5f3ef;
  color: #27ba9b;
  border: none;
  border-radius: 6px;
  padding: 10px 16px;
  cursor: pointer;
  transition: background 0.3s;
  font-size: 14px;
  white-space: nowrap;
}

.add-cart:hover {
  background: #aff2cf;
}

.remove-favorite {
  background: #fff1f0;
  color: #ff4d4f;
  border: 0px solid #ddd;
  border-radius: 6px;
  padding: 8px 12px;
  cursor: pointer;
  transition: all 0.3s;
  font-size: 14px;
  display: flex;
  align-items: center;
  gap: 5px;
  white-space: nowrap;
}

.remove-favorite:hover {
  background: #ffccc7;
}

/* 空状态样式 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #999;
}

.empty-state .iconfont {
  font-size: 60px;
  margin-bottom: 15px;
  display: block;
}

.empty-state h4 {
  font-size: 18px;
  margin-bottom: 10px;
  color: #666;
}

.empty-state p {
  font-size: 14px;
  margin-bottom: 20px;
}

.action-btn {
  background: #27ba9b;
  color: white;
  border: none;
  border-radius: 4px;
  padding: 10px 20px;
  cursor: pointer;
  transition: background 0.3s;
  font-size: 14px;
}

.action-btn:hover {
  background: #1e9e85;
}

/* 加载状态 */
.loading-container {
  padding: 40px 0;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .my-favorites {
    padding: 15px;
  }

  .product-info {
    flex-direction: column;
    align-items: flex-start;
    text-align: left;
  }
  .my-favorites h3{
    display: none;
  }
  .actions {
    flex-direction: row;
    width: 100%;
    justify-content: space-between;
  }

  .add-cart, .remove-favorite {
    flex: 1;
  }

  .product-meta {
    flex-wrap: wrap;
    gap: 10px;
  }
}

/* 动画效果 */
@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}
</style>