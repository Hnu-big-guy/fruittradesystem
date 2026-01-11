<template>
  <!-- 新品上市 -->
  <div class="goods wrapper new">
    <!-- 标题 -->
    <div class="title">
      <div class="left">
        <h3>新品上市</h3>
        <p>新鲜采摘 果香浓郁</p>
      </div>
      <div class="right">
        <router-link to="/rank">
          <a href="#" class="more">查看全部<span class="iconfont icon-arrow-right"></span></a>
        </router-link>
      </div>
    </div>
    <!-- 内容 -->
    <div class="bd">
      <!-- 左侧最新商品 -->
      <div 
        class="bd-left" 
        v-if="latestProduct" 
        @click="goToDetail(latestProduct.id)"
        :style="{ backgroundImage: `url(${latestProduct.image})` }"
      >
        <div class="bd-left-content">
          <div class="txt main-title">新品尝鲜</div>
          <div class="txt product-name">{{ latestProduct.name }}</div>
          <div class="price">¥<span>{{ latestProduct.price }}</span>起</div>
          <button class="cart-btn" @click.stop="addToCart(latestProduct)">
            加入购物车
            <span class="iconfont icon-cart"></span>
          </button>
        </div>
      </div>
      
      <div class="bd-right">
        <!-- 加载状态 -->
        <div v-if="loading" class="loading">
          <span class="iconfont icon-loading"></span>
          加载中...
        </div>
        
        <!-- 空状态 -->
        <div v-else-if="rightProducts.length === 0" class="empty">
          暂无新品上市
        </div>
        
        <!-- 右侧商品列表（6个） -->
        <ul v-else>
          <li v-for="product in rightProducts" :key="product.id" class="pro-li">
            <router-link :to="`/detail/${product.id}`">
              <div class="frame">
                <div class="pic">
                  <img :src="product.image" :alt="product.name">
                  <span class="product-tag">{{ product.tag || '新品' }}</span>
                  <div class="icons">
                    <div class="iconback">
                      <span class="iconfont icon-icon-test"></span>
                    </div>
                    <div class="iconback">
                      <span class="iconfont icon-caigou-xianxing" @click.prevent="addToCart(product)"></span>
                    </div>
                    <div class="iconback">
                      <span class="iconfont icon-dianpu" @click.prevent="goToShop(product.sellerId)"></span>
                    </div>
                  </div>
                </div>
                <div class="txt">
                  <el-rate
                    :model-value="product.rating || 0"
                    :max="5"
                    disabled
                    void-color="#E4E7ED"
                    disabled-void-color="#E4E7ED"
                  />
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
      </div>
    </div>
  </div>
</template>

<script setup lang='ts'>
import { ref, onMounted, computed } from 'vue'
import { useRouter } from 'vue-router'
import { useFruitStore } from '@/stores/fruitStore'
import { ElMessage } from 'element-plus'
import { useCartStore } from '@/stores/cartStore'
const cartStore = useCartStore()
const router = useRouter()
const fruitStore = useFruitStore()

// 获取新品上市数据
const newProducts = ref<any[]>([])
const loading = ref(false)

// 计算属性：左侧最新商品（第一个）
const latestProduct = computed(() => {
  return newProducts.value.length > 0 ? newProducts.value[0] : null
})

// 计算属性：右侧商品列表（剩下的商品，最多6个）
const rightProducts = computed(() => {
  // 如果总商品数大于1，从第二个开始取，最多取6个
  return newProducts.value.length > 1 ? newProducts.value.slice(1, 7) : []
})
const goToShop = (sellerId:number) => {
    // router.push(`/shop/${sellerId}`)
  }
// 获取新品上市商品
const fetchNewProducts = async () => {
  try {
    loading.value = true
    
    // 假设我们获取最新商品，先获取6个（加上左侧就是7个）
    // 如果接口支持更多，可以调整为7个，然后左侧取第一个，右侧取剩下的6个
    const response = await fruitStore.fetchRankings('latest', 7) // 调整为7个
    
    if (response.code === 1 && response.data) {
      // 根据后端返回的数据结构调整
      const dataList = response.data.list || response.data
      
      // 处理数据，确保有7个商品
      const processedData = dataList.map((item: any, index: number) => {
        return {
          id: item.id,
          stock: item.stock,
          name: item.name,
          price: item.price,
          image: item.mainImage || "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png",
          rating: item.rating || 0,
          tag: index === 0 ? '最新' : getTagByIndex(index, item),
          description: item.description || '',
          createdAt: item.createdAt
        }
      })
      
      // 如果数据不足7个，用占位数据补充
      if (processedData.length < 7) {
        const placeholderCount = 7 - processedData.length
        for (let i = 0; i < placeholderCount; i++) {
          processedData.push(createPlaceholderProduct(processedData.length + i + 1))
        }
      }
      
      newProducts.value = processedData
    } else {
    }
  } catch (error) {
    console.error('获取新品上市商品失败:', error)
  } finally {
    loading.value = false
  }
}

// 根据索引和商品信息生成标签
const getTagByIndex = (index: number, item: any) => {
  const tags = ['新品', '热卖', '推荐', '特价', '限时', '精选']
  return tags[index % tags.length]
}

// 创建占位商品
const createPlaceholderProduct = (id: number) => {
  const fruitNames = ['阳光玫瑰葡萄', '金钻菠萝', '红富士苹果', '赣南脐橙', '红心火龙果', '麒麟西瓜']
  const fruitImages = [
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/grape.jpg',
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/pineapple.jpg',
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/apple.jpg',
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/orange.jpeg',
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/pitaya.jpg',
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/watermelon.jpg'
  ]
  
  const index = (id - 1) % 6
  return {
    id: 1000 + id,
    stock:999,
    name: `【新品】${fruitNames[index]}`,
    price: (Math.random() * 50 + 10).toFixed(2),
    image: fruitImages[index],
    rating: (Math.random() * 1 + 4).toFixed(1),
    tag: '即将上市',
    description: '新品即将上市，敬请期待',
    isPlaceholder: true
  }
}


// 跳转到商品详情
const goToDetail = (id: number) => {
  router.push(`/detail/${id}`)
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
  fetchNewProducts()
})
</script>

<style scoped>
  @import '@/assets/css/mainpage.css';
  @import '../../assets/css/base.css';
  @import '../../assets/css/common.css';
  
  /* 左侧最新商品样式 */
  .bd-left {
    display: block;
    width: 420px;
    height: 700px;
    margin-right: 20px;
    background-size: cover;
    background-position: center;
    cursor: pointer;
    position: relative;
    border-radius: 8px;
    overflow: hidden;
    transition: transform 0.3s ease;
  }
  
  .bd-left:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
  }
  
  .bd-left-content {
    position: absolute;
    bottom: 40px;
    left: 40px;
    color: white;
    text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.5);
  }
  
  .bd-left .main-title {
    font-size: 36px;
    font-weight: 700;
    margin-bottom: 10px;
  }
  
  .bd-left .product-name {
    font-size: 28px;
    font-weight: 600;
    margin-bottom: 15px;
    max-width: 350px;
  }
  
  .bd-left .price {
    font-size: 24px;
    margin-bottom: 20px;
  }
  
  .bd-left .price span {
    font-size: 36px;
    font-weight: bold;
    color: #ffd700;
  }
  
  .bd-left .cart-btn {
    margin-left: 0;
    width: 140px;
    height: 50px;
    font-size: 16px;
    background: linear-gradient(135deg, #ff6b6b, #ff8e53);
    border: none;
    color: white;
    font-weight: bold;
    border-radius: 25px;
    transition: all 0.3s ease;
    cursor: pointer;
  }
  
  .bd-left .cart-btn:hover {
    background: linear-gradient(135deg, #ff5252, #ff7b39);
    transform: scale(1.05);
  }
  
  /* 右侧布局 */
  .bd {
    display: flex;
  }
  
  .bd-right {
    flex: 1;
  }
  
  .bd-right ul {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    gap: 10px;
    margin: 0;
    padding: 0;
    list-style: none;
  }
  
  .bd-right li {
    width: calc(33.333% - 10px); /* 每行3个 */
    height: 340px;
    margin-bottom: 10px;
  }
  
  /* 加载状态样式 */
  .loading {
    display: flex;
    justify-content: center;
    align-items: center;
    height: 300px;
    color: #666;
    font-size: 16px;
  }
  
  .loading .icon-loading {
    animation: spin 1s linear infinite;
    margin-right: 10px;
    font-size: 20px;
  }
  
  @keyframes spin {
    from { transform: rotate(0deg); }
    to { transform: rotate(360deg); }
  }
  
  /* 空状态样式 */
  .empty {
    display: flex;
    justify-content: center;
    align-items: center;
    height: 300px;
    color: #999;
    font-size: 18px;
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
    
    .bd {
      flex-direction: column;
    }
    
    .bd-left {
      display: none; /* 隐藏左侧商品 */
    }
    
    .bd-right {
      width: 100%;
    }
    
    .bd-right ul {
      display: flex;
      flex-wrap: wrap;
      gap: 12px;
      width: 100%;
    }
    
    /* 两列布局，每列占50% */
    .bd-right li {
      width: calc(50% - 6px) !important;
      height: auto !important;
      flex: 0 0 calc(50% - 6px);
      margin-bottom: 15px;
      background: white;
      border-radius: 12px;
      overflow: hidden;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
    }
    
    /* 调整内部布局为垂直方向 */
    .frame {
      flex-direction: column;
      height: 100%;
      padding-bottom: 0 !important;
    }
    
    .pic {
      width: 100% !important;
      max-height: 100px !important;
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
      -webkit-box-orient: vertical;
      overflow: hidden;
      text-overflow: ellipsis;
      height: 40px;
      line-height: 20px;
    }
    
    .cart-btn {
      display: none;
    }
    
    .stars {
      margin-bottom: 5px;
    }
    
    .stars .el-rate {
      --el-rate-icon-size: 16px;
    }
    
    .product-tag {
      font-size: 12px;
      padding: 2px 6px;
    }
  }
  
  /* 极窄屏幕（如竖屏手机）调整 */
  @media (max-width: 480px) {
    .bd-right li {
      width: calc(50% - 6px);
      flex: 0 0 calc(50% - 6px);
    }
    
    .bd-right ul {
      gap: 10px;
    }
  }
  
  /* 中等屏幕响应式调整 */
  @media (max-width: 1200px) {
    .bd-left {
      display: none;
    }
    
    .bd-right li {
      width: calc(50% - 10px); /* 中等屏幕每行2个 */
    }
  }
  </style>