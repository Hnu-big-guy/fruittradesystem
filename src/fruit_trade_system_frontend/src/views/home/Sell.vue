<template>
  <!-- 销量最高商品 -->
  <div class="goods wrapper new">
    <!-- 标题 -->
    <div class="title">
      <div class="left">
        <h3>销量最高</h3>
        <p>热门水果 欢乐促销</p>
      </div>
      <div class="right">
        <a href="#" class="more">查看全部<span class="iconfont icon-arrow-right"></span></a>
      </div>
    </div>
    <!-- 内容 -->
    <div class="bd">
      <ul>
        <li v-for="product in bestSellingProducts" :key="product.id">
          <router-link :to="`/detail/${product.id}`">
            <div class="frame">
              <div class="pic">
                <img :src="product.image" :alt="product.name">
                <span class="product-tag">{{ product.tag || '热销' }}</span>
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
                <div class="stars">
                  <el-rate
                    :model-value="product.rating || 0"
                    :max="5"
                    disabled
                    void-color="#E4E7ED"
                    disabled-void-color="#E4E7ED"
                  />
                  <span class="sales-text">销量: {{ product.sales || 0 }}</span>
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
      <div v-else-if="bestSellingProducts.length === 0" class="empty">
        暂无销量最高商品
      </div>
    </div>
  </div>
  </template>
  
  <script lang='ts' setup>
  import { ref, onMounted } from 'vue'
  import { useFruitStore } from '@/stores/fruitStore'
  import { ElMessage } from 'element-plus'
  import { useCartStore } from '@/stores/cartStore'

  const cartStore = useCartStore()
  const fruitStore = useFruitStore()
  const bestSellingProducts = ref<any[]>([])
  const loading = ref(false)
  
  // 获取销量最高商品
  const fetchBestSellingProducts = async () => {
    try {
      loading.value = true
      // 从排行榜获取销量最高的商品
      const response = await fruitStore.fetchRankings('sale', 5)
      
      if (response.code === 1 && response.data) {
        bestSellingProducts.value = response.data.map((item: any) => ({
          id: item.id,
          name: item.name,
          price: item.price,
          stock: item.stock,
          image: item.mainImage || "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png",
          rating: item.rating || 0,
          sales: item.saleCount || 0,
          tag: item.sales > 1000 ? '爆款' : '热销'
        }))
      }
    } catch (error) {
      console.error('获取销量最高商品失败:', error)
      bestSellingProducts.value = []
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
    fetchBestSellingProducts()
  })
  </script>
  
  <style scoped>
  @import '@/assets/css/mainpage.css';
  @import '@/assets/iconfont/iconfont.css';
  @import '../../assets/css/base.css';
  @import '../../assets/css/common.css';
  
  /* 销量样式 */
  .sales-text {
    color: #e4393c;
    font-size: 12px;
    margin-left: 8px;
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
    .sales-text{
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
    .title{
      display: flex;
    }
    .left p{
      display: none;
    }
    .left h3{
      font-size: 14px !important;
    }
    .right{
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