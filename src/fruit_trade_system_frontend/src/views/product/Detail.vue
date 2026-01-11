<template>
  <div id="app">
    <!-- PC端顶部导航 -->
    <HomeHeader class="pc-only" />
    
    <!-- 手机端返回按钮 -->
    <div class="mobile-header mobile-only">
      <div class="mobile-back-btn" @click="goBack">
        <span class="iconfont icon-arrow-left"></span>
        <span class="back-text">返回</span>
      </div>
      <div class="mobile-title">商品详情</div>
    </div>

    <!-- 商品信息 -->
    <div class="sell-header pc-only">
      <div class="sell">      
        <router-link :to="`/shop/${product.sellerId}`">         
          <img :src="getSellerAvatar" alt="店铺头像">
        </router-link>
        <div class="sell-desc">
          <div class="sname">{{ getSellerName }}</div>
          <button 
            @click="toggleFollow" 
            :class="{ 'followed': isFollowing }"
            :disabled="!authStore.isLoggedIn"
          >
            {{ isFollowing ? '已关注' : '关注' }}
          </button> 
        </div>     
      </div>
    
      <div class="collect pc-only" @click="toggleFavorite">
        <span 
          class="iconfont" 
          :class="isFavorite ? 'icon-xihuan' : 'icon-xihuan-xianxing'"
          :style="{ color: isFavorite ? '#e60012' : '#27ba9b' }"
        ></span>
        <div class="txt">
          {{ isFavorite ? '已收藏' : '收藏' }}
        </div>
      </div>
    </div>

    <!-- 加载状态 -->
    <div v-if="loading" class="loading-container">
      <el-skeleton :rows="10" animated />
    </div>

    <!-- 商品详情内容 -->
    <div v-else class="product-info">
      <div class="left">
        <!-- 商品图片展示 -->
        <div class="picture">
          <div class="middle" ref="middle" 
              @mouseenter="showLargeImage" 
              @mouseleave="hideLargeImage"
              @mousemove="moveLayerMask">
            <img :src="currentImage" alt="">
            <div class="layer" :style="layerStyle" v-show="showLayer"></div>
          </div>
          <div class="small">
            <ul>
              <li v-for="(img, index) in productImages" :key="index" 
                  :class="{ active: currentImageIndex === index }"
                  @mouseover="selectImage(index)">
                <img :src="img" alt="">
              </li>
            </ul>
          </div>
          <div class="large" v-show="showLarge" 
              :style="{ 
                backgroundImage: `url(${currentImage})`,
                backgroundPositionX: `${-largeBgPosition.x}px`,
                backgroundPositionY: `${-largeBgPosition.y}px`
              }">
          </div>
        </div>
      </div>

      <div class="right">
        <h2 class="title">{{ product.name }}</h2>
        <div class="rate">{{ productRate }}</div>
        <p class="desc">{{ product.detail }}</p>

        <div class="price">
          <span class="label">价格：</span>
          <span class="current">¥{{ currentPrice }}</span>
          <span class="old" v-if="showOriginalPrice">¥{{ product.originalPrice }}</span>
        </div>
        
        <div class="quantity">
          <span class="label">数量：</span>
          <div class="num-box">
            <button class="minus" @click="decreaseQuantity">-</button>
            <input type="text" v-model.number="quantity" @input="validateQuantity">
            <button class="plus" @click="increaseQuantity">+</button>
          </div>
          <div class="stock-info">库存: {{ product.stock || 0 }}{{ product.unit || '份' }}</div>
        </div>

        <!-- PC端按钮组 -->
        <div class="btn-group pc-only">
          <button class="add-cart" @click="addToCart" :disabled="!product.stock || product.stock <= 0">
            {{ (!product.stock || product.stock <= 0) ? '暂无库存' : '加入购物车' }}
          </button>
          <button class="buy-now" v-if="purchaseType === 'normal'" @click="buyNow" :disabled="!product.stock || product.stock <= 0">
            {{ (!product.stock || product.stock <= 0) ? '暂无库存' : '立即购买' }}
          </button>
        </div>
      </div>
    </div>

    <!-- 评论区 -->
    <div class="comment-area">
    <h3>评论（{{ comments.length }}+）</h3>
    <div class="comment-item" v-for="comment in displayedComments" :key="comment.id">
      <a href="javascript:;">
        <img :src="comment.customerAvatar" :alt="comment.customerName">
        <div class="sname">{{ comment.customerName }}</div>
      </a>
      <div class="comment-bd">
        <p>{{ comment.comment }}</p>
        <div class="comment-time">{{ formatDate(comment.createdAt) }}</div>
      </div>
    </div>
    
    <!-- 查看全部按钮 -->
    <div class="view-all-btn" v-if="comments.length > 3 && !showAllComments">
      <button @click="showAllComments = true">查看全部评论</button>
    </div>
    
    <!-- 收起按钮 -->
    <div class="collapse-btn" v-if="showAllComments && comments.length > 3">
      <button @click="showAllComments = false">收起评论</button>
    </div>
  </div>

    <!-- 手机端底部菜单栏 -->
    <div class="mobile-bottom-bar mobile-only">
      <div class="mobile-seller-info" @click="goToShop">
        <img :src="getSellerAvatar" alt="卖家头像" class="seller-avatar">
      </div>
      
      <div class="mobile-favorite" @click="toggleFavorite">
        <span 
          class="iconfont" 
          :class="isFavorite ? 'icon-xihuan' : 'icon-xihuan-xianxing'"
          :style="{ color: isFavorite ? '#e60012' : '#27ba9b' }"
        ></span>
        <span class="favorite-text">{{ isFavorite ? '已收藏' : '收藏' }}</span>
      </div>
      
      <div class="mobile-actions">
        <button 
          class="mobile-add-cart" 
          @click="addToCart" 
          :disabled="!product.stock || product.stock <= 0"
        >
          {{ (!product.stock || product.stock <= 0) ? '暂无库存' : '加入购物车' }}
        </button>
        <button 
          class="mobile-buy-now" 
          @click="buyNow" 
          :disabled="!product.stock || product.stock <= 0"
        >
          {{ (!product.stock || product.stock <= 0) ? '暂无库存' : '立即购买' }}
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/authStore'
import { fruitApi } from '@/apis/fruit'
import { userApi } from '@/apis/user'
import { useCartStore } from '@/stores/cartStore'
import { favoriteApi } from '@/apis/favorite'
import { followApi } from '@/apis/follow'
import type { Product, SellerInfo } from '@/types/fruitDetailType'
import type { commentDetailRes } from '@/types/commentType'
import { useCommentStore } from '@/stores/commentStore'
import { enhanceCommentsWithUserInfo } from '@/utils/commentUtils'
import { requestUtils } from '@/utils/request'

// 图片导入
import pitaya from '../../assets/img/pitaya.png'
import HomeHeader from '@/components/layout/AppHeader.vue'
import { ElMessage, ElLoading } from 'element-plus'

const authStore = useAuthStore()
const route = useRoute()
const router = useRouter()
const cartStore = useCartStore()
const commentStore = useCommentStore()

// 响应式数据
const loading = ref<boolean>(true)
const product = ref<Product>({} as Product)
const sellerInfo = ref<SellerInfo>({} as SellerInfo)
// 定义扩展的评论类型
interface CommentWithUser extends commentDetailRes {
  customerName: string
  customerAvatar: string
}

// 修改评论响应式数据
const comments = ref<CommentWithUser[]>([])
// 收藏和关注状态
const isFavorite = ref<boolean>(false)
const isFollowing = ref<boolean>(false)

// 当前选中的图片索引
const currentImageIndex = ref<number>(0)
const productImages = computed(() => {
  if (product.value.images && product.value.images.length > 0) {
    return product.value.images
  }
  // 如果没有多图，使用主图或默认图片
  return product.value.mainImage ? [product.value.mainImage] : [pitaya]
})

const currentImage = computed(() => productImages.value[currentImageIndex.value])
    
// 放大镜相关
const showLarge = ref<boolean>(false)
const showLayer = ref<boolean>(false)
const layerStyle = ref({
  left: '0px',
  top: '0px'
})

const largeBgPosition = ref({
  x: 0,
  y: 0
})

const middle = ref<HTMLElement | null>(null)

const quantity = ref<number>(1)  // 明确指定类型为 number
    
// 购买方式
const purchaseType = ref<'normal' | 'group'>('normal')
    
// 拼团相关
const grouponStatus = ref<'none' | 'grouping' | 'success' | 'failed'>('none')

let countdownInterval: number | null = null

// 是否显示所有评论
const showAllComments = ref<boolean>(false)

// 计算属性：显示的评论列表
const displayedComments = computed(() => {
  if (showAllComments.value) {
    return comments.value
  }
  return comments.value.slice(0, 3)
})

// 计算属性
const currentPrice = computed(() => {
  if (purchaseType.value === 'group' && grouponStatus.value === 'success') {
    return (product.value.price * 0.8).toFixed(2)
  }
  return product.value.price?.toFixed(2) || '0.00'
})

const showOriginalPrice = computed(() => {
  return purchaseType.value === 'group' && grouponStatus.value === 'success' && product.value.originalPrice
})

const productRate = computed(() => {
  const rating = product.value.rating || 4.5
  const percentage = (rating / 5) * 100
  return `好评率${percentage}%`
})

// 获取卖家头像
const getSellerAvatar = computed(() => {
  if (sellerInfo.value.avatar) {
    if (sellerInfo.value.avatar.startsWith('http')) {
      return sellerInfo.value.avatar
    }
    return sellerInfo.value.avatar
  }
  // 默认头像
  return "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png"
})

// 计算属性：获取卖家名称
const getSellerName = computed(() => {
  if (sellerInfo.value.shopName) {
    return sellerInfo.value.shopName
  }
  if (sellerInfo.value.username) {
    return `${sellerInfo.value.username}的小店`
  }
  return '小店'
})

// 检查收藏状态
const checkFavoriteStatus = async () => {
  if (!authStore.isLoggedIn) return
  
  try {
    const response = await favoriteApi.checkFavorite(product.value.id)
    if (response.code === 1) {
      isFavorite.value = response.data
    }
  } catch (error) {
    console.error('检查收藏状态失败:', error)
  }
}

// 检查关注状态
const checkFollowStatus = async () => {
  if (!authStore.isLoggedIn) return
  
  try {
    const response = await followApi.checkFollow(product.value.sellerId)
    if (response.code === 1) {
      isFollowing.value = response.data
    }
  } catch (error) {
    console.error('检查关注状态失败:', error)
  }
}

// 切换收藏
const toggleFavorite = async () => {
  if (!authStore.isLoggedIn) {
    ElMessage.warning('请先登录')
    router.push('/')
    return
  }

  try {
    if (isFavorite.value) {
      // 取消收藏
      const response = await favoriteApi.removeFavorite(product.value.id)
      requestUtils.clearAllCache()
      if (response.code === 1) {
        isFavorite.value = false
        ElMessage.success({
          message: '取消收藏成功',
          offset: 80,
          duration: 2000
        })
      }
    } else {
      // 添加收藏
      const response = await favoriteApi.addFavorite(product.value.id)
      requestUtils.clearAllCache()
      if (response.code === 1) {
        isFavorite.value = true
        ElMessage.success({
        message: '收藏成功',
        offset: 80,
        duration: 2000
      })
      }
    }
  } catch (error) {
    console.error('操作失败:', error)
    ElMessage.error('操作失败，请重试')
  }
}

// 切换关注
const toggleFollow = async () => {
  if (!authStore.isLoggedIn) {
    ElMessage.warning('请先登录')
    router.push('/')
    return
  }

  try {
    if (isFollowing.value) {
      // 取消关注
      const response = await followApi.removeFollow(product.value.sellerId)
      requestUtils.clearAllCache()
      if (response.code === 1) {
        isFollowing.value = false
        ElMessage.success({
        message: '取消关注成功',
        offset: 80,
        duration: 2000
      })
      }
    } else {
      // 添加关注
      const response = await followApi.addFollow(product.value.sellerId)
      requestUtils.clearAllCache()
      if (response.code === 1) {
        isFollowing.value = true
        ElMessage.success({
        message: '关注成功',
        offset: 80,
        duration: 2000
      })
      } else {
        ElMessage.warning(response.msg)
      }
    }
  } catch (error) {
    console.error('操作失败:', error)
    ElMessage.error('操作失败，请重试')
  }
}

// 加载评论
const loadComments = async (fruitId: number) => {
  if (!authStore.isLoggedIn) {
    ElMessage.warning('请先登录')
    router.push('/')
    return
  }
  
  try {
    const response = await commentStore.loadCommentsByProId(fruitId)
    if (response.code === 1) {
      // 过滤掉空评论
      const filteredComments = response.data.filter((item: commentDetailRes) => {
        return item.comment !== ""
      })
      
      // 使用工具函数添加用户信息
      comments.value = await enhanceCommentsWithUserInfo(filteredComments)
    } else {
      ElMessage.error('加载评论失败')
    }
  } catch (error) {
    console.error('加载评论失败:', error)
    ElMessage.error('加载评论失败')
  }
}

// 格式化日期函数
const formatDate = (dateString: string) => {
  const date = new Date(dateString)
  return date.toLocaleDateString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
    hour: '2-digit',
    minute: '2-digit'
  })
}

// 获取商品详情
const loadProductDetail = async () => {
  const loadingInstance = ElLoading.service({
    lock: true,
    text: '加载中...',
  })
  try {
    loading.value = true
    const productId = route.params.id as string
    
    if (!productId) {
      ElMessage.error('商品ID不存在')
      return
    }

    const response = await fruitApi.getFruitDetail(Number(productId))
    
    if (response.code === 1 && response.data) {
      product.value = response.data
      
      // 加载卖家信息
      await loadSellerInfo(response.data.sellerId)
      
      // 检查收藏和关注状态
      await checkFavoriteStatus()
      await checkFollowStatus()
    } else {
      ElMessage.error('获取商品详情失败')
    }
  } catch (error) {
    console.error('获取商品详情失败:', error)
    ElMessage.error('获取商品详情失败')
  } finally {
    loading.value = false
    loadingInstance.close()
  }
}

// 获取卖家信息
const loadSellerInfo = async (sellerId: number) => {
  try {
    const response = await userApi.getUserInfoById(sellerId)
    if (response.code === 1 && response.data) {
      sellerInfo.value = response.data
    }
  } catch (error) {
    console.error('获取卖家信息失败:', error)
  }
}

// 选择图片
const selectImage = (index: number): void => {
  currentImageIndex.value = index
}
    
// 显示大图
const showLargeImage = (): void => {
  showLarge.value = true
  showLayer.value = true
}
    
// 隐藏大图
const hideLargeImage = (): void => {
  showLarge.value = false
  showLayer.value = false
}
    
// 移动遮罩层
const moveLayerMask = (e: MouseEvent): void => {
  if (!middle.value || !showLayer.value) return
      
  const rect = middle.value.getBoundingClientRect()
  let x = e.clientX - rect.left
  let y = e.clientY - rect.top
      
  // 约束坐标在middle内
  if (x < 0) x = 0
  if (x > rect.width) x = rect.width
  if (y < 0) y = 0
  if (y > rect.height) y = rect.height
      
  // 计算遮罩层位置（遮罩层大小为200x200）
  let mx = x - 125
  let my = y - 125

  // 约束遮罩层不超出边界
  if (mx < 0) mx = 0
  if (mx > 250) mx = 250
  if (my < 0) my = 0
  if (my > 250) my = 250
  
  layerStyle.value.left = mx + 'px'
  layerStyle.value.top = my + 'px'
      
  // 大图背景位置，2倍关系
  largeBgPosition.value = {
    x: 2 * mx,
    y: 2 * my
  }
}
    
// 修改数量
const decreaseQuantity = (): void => {
  if (quantity.value > 1) {
    quantity.value--
  }
}
    
const increaseQuantity = (): void => {
  quantity.value++
}
    
const validateQuantity = (): void => {
  if (isNaN(quantity.value) || quantity.value < 1) {
    quantity.value = 1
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

// 加入购物车
const addToCart = async()=> {
  if (!product.value.stock || product.value.stock <= 0) {
    ElMessage.warning('商品暂无库存')
    return
  }
  
  if (!authStore.isLoggedIn) {
    ElMessage.warning('请先登录')
    router.push('/login')
    return
  }
  
  const userInfo = getUserInfo()
  try {
    // 确保使用原始值
    const addToCartData = {
      userId: userInfo.id,
      productId: product.value.id,
      quantity: quantity.value
    }
    
    console.log('添加购物车数据:', addToCartData) // 调试用
    
    const response = await cartStore.addToCart(addToCartData)
    if (response.code === 1) {
      ElMessage.success({
        message: `已添加 ${quantity.value} 件 ${product.value.name} 到购物车`,
        offset: 80,
        duration: 2000
      })
    } else {
      ElMessage.error(response?.msg || '加入购物车失败')
    }
  } catch (error) {
    console.error('提交失败:', error)
    ElMessage.error('加入购物车失败，请重试')
  }
}
    
// 立即购买
const buyNow = async (): Promise<void> => {
  if (!product.value.stock || product.value.stock <= 0) {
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
    // 从详情页购买，数量为用户选择的数量
    const selectedQuantity: number = quantity.value  // 明确指定类型
    
    // 添加时间戳确保每次都是新的请求
    const timestamp = new Date().getTime()
    
    // 跳转到结算页面，标记为直接购买
    router.push({
      path: '/settle',
      query: {
        productId: product.value.id,  // 改为单个商品ID
        quantity: selectedQuantity.toString(),  // 转换为字符串
        directBuy: 'true',
        source: 'detail',
        t: timestamp  // 添加时间戳
      }
    })
    
  } catch (error) {
    console.error('跳转结算页面失败:', error)
    ElMessage.error('操作失败，请重试')
  }
}

// 返回上一页或商城首页
const goBack = () => {
  if (window.history.length > 1) {
    router.go(-1)
  } else {
    router.push('/home')
  }
}

// 跳转到店铺
const goToShop = () => {
  if (product.value.sellerId) {
    router.push(`/shop/${product.value.sellerId}`)
  }
}

onMounted(async () => {
  window.scrollTo(0, 0)
  await loadProductDetail()
  await loadComments(Number(route.params.id as string))
})
    
onUnmounted(() => {
  if (countdownInterval) {
    clearInterval(countdownInterval)
  }
})
</script>

<style scoped>
  @import './Detail.css';
</style>