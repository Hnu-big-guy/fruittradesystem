<template>
  <!-- 评分最高商品 -->
  <div class="goods wrapper new">
    <!-- 标题 -->
    <div class="title">
      <div class="left">
        <h3>评分最高</h3>
        <p>超高评分 品质靠谱</p>
      </div>
      <div class="right">
        <router-link to="/rank">
          <a href="#" class="more">查看全部<span class="iconfont icon-arrow-right"></span></a>
        </router-link>
      </div>
    </div>
    <!-- 内容 -->
    <div class="bd">
      <ul>
        <li v-for="product in topRatedProducts" :key="product.id" class="pro-li">
          <router-link :to="`/detail/${product.id}`">
            <div class="frame">
              <div class="pic">
                <img :src="product.image" :alt="product.name">
                <span class="product-tag">{{ product.tag || '推荐' }}</span>
                <div class="icons">
                  <div class="iconback">
                    <span class="iconfont icon-icon-test"></span>
                  </div>
                  <div class="iconback">
                    <span class="iconfont icon-caigou-xianxing" @click.prevent="addToCart(product)"></span>
                  </div>
                  <div class="iconback">
                    <span class="iconfont icon-dianpu"  @click.prevent="goToShop(product.sellerId)"></span>
                  </div>
                </div>
              </div>
              <div class="txt">
                <div class="stars">
                  <el-rate
                    :model-value="product.rating || 0"
                    :max="5"
                    disabled
                    void-color="#E4E7ED"
                    disabled-void-color="#E4E7ED"
                  />
                  <span class="rating-text">{{ (product.rating || 0).toFixed(1) }}</span>
                </div>
                <h4>{{ product.name }}</h4>
                <p>¥<span>{{ product.price }}</span>起</p>
                <button class="cart-btn" @click.prevent="addToCart(product)">
                  加入购物车
                  <span class="iconfont icon-cart"></span>
                </button>
              </div>
            </div>
          </router-link>
        </li>
      </ul>
      
      <!-- 加载状态 -->
      <div v-if="loading" class="loading">
        <span class="iconfont icon-loading"></span>
        加载中...
      </div>
      
      <!-- 空状态 -->
      <div v-else-if="topRatedProducts.length === 0" class="empty">
        暂无评分最高商品
      </div>
    </div>
  </div>
  </template>
  
  <script setup lang='ts'>
  import { ref, onMounted } from 'vue'
  import { useFruitStore } from '@/stores/fruitStore'
  import { ElMessage } from 'element-plus'
  import { useCartStore } from '@/stores/cartStore'
import router from '@/router'
  const cartStore = useCartStore()
  const fruitStore = useFruitStore()
  const topRatedProducts = ref<any[]>([])
  const loading = ref(false)
  
  // 获取评分最高商品
  const fetchTopRatedProducts = async () => {
    try {
      loading.value = true
      // 从排行榜获取评分最高的商品
      const response = await fruitStore.fetchRankings('rating', 5)
      
      if (response.code === 1 && response.data) {
        topRatedProducts.value = response.data.map((item: any) => ({
          id: item.id,
          name: item.name,
          price: item.price,
          stock: item.stock,
          image: item.mainImage || "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png",
          rating: item.rating || 0,
          tag: '高分',
          sellerId: item.sellerId
        }))
      }
    } catch (error) {
      console.error('获取评分最高商品失败:', error)
      topRatedProducts.value = []
    } finally {
      loading.value = false
    }
  }
  const goToShop = (sellerId:number) => {
    // router.push(`/shop/${sellerId}`)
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
  // 添加到购物车
  const addToCart = async (fruit:any) => {
    console.log(fruit);
    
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
      ElMessage.success({
        message: `已成功将 ${fruit.name} 加入购物车`,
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
  
  onMounted(() => {
    fetchTopRatedProducts()
  })
  </script>
  
  <style scoped>
    @import '@/assets/css/mainpage.css';
    @import '../../assets/css/base.css';
    @import '../../assets/css/common.css';
    
    /* 添加星星评分样式 */
    .stars {
      display: flex;
      align-items: center;
      gap: 8px;
      margin-bottom: 8px;
    }
    
    .rating-text {
      color: #ff9900;
      font-weight: bold;
      font-size: 14px;
    }
    
    /* 加载状态样式 */
    .loading {
      text-align: center;
      padding: 40px;
      color: #666;
    }
    
    .loading .icon-loading {
      animation: spin 1s linear infinite;
      margin-right: 8px;
    }
    
    @keyframes spin {
      from { transform: rotate(0deg); }
      to { transform: rotate(360deg); }
    }
    
    /* 空状态样式 */
    .empty {
      text-align: center;
      padding: 40px;
      color: #999;
      font-size: 16px;
    }
    
    /* ==================== 移动端响应式样式 ==================== */
    @media (max-width: 768px) {
      .goods.wrapper.new {
        padding: 0 15px;
        width: 100vw;
        max-width: 100vw;
        overflow: hidden;
        box-sizing: border-box;
        margin: 0 auto;
      }
      
      .sales-text {
        display: none;
      }
      
      .bd ul {
        display: flex;
        flex-wrap: wrap;
        gap: 12px;
        width: 100%;
      }
      
      /* 两列布局，每列占50% */
      .bd ul li {
        width: calc(50% - 6px); /* 50%宽度减去一半的gap */
        flex: 0 0 calc(50% - 6px);
        margin-bottom: 15px;
        background: white;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
      }
      
      /* 只显示前4个商品（两行） */
      .bd ul li:nth-child(n+5) {
        display: none;
      }
      
      /* 调整内部布局为垂直方向 */
      .frame {
        flex-direction: column;
        height: 100%;
        padding-bottom: 0 !important;
      }
      
      .pic {
        width: 100% !important;
        max-height: 150px !important;
      }
      
      .pic img {
        width: 100%;
        height: 100%;
        object-fit: cover;
      }
      
      .txt {
        padding: 0px;
        width: 100%;
      }
      
      .title {
        display: flex;
      }
      
      .left p {
        display: none;
      }
      
      .right {
        display: none;
      }
      
      /* 调整其他样式以适应移动端 */
      .txt h4 {
        font-size: 15px;
        margin: 2px 0;
        display: -webkit-box;
        /* -webkit-line-clamp: 2; */
        -webkit-box-orient: vertical;
        overflow: hidden;
        text-overflow: ellipsis;
        height: 40px;
        line-height: 20px;
      }
      
      .cart-btn {
        display: none;
      }
    }
    
    /* 极窄屏幕（如竖屏手机）调整 */
    @media (max-width: 480px) {
      .bd ul li {
        width: calc(50% - 6px);
        flex: 0 0 calc(50% - 6px);
      }
      .pic {
        max-height: 100px !important;
      }
    }
    </style>