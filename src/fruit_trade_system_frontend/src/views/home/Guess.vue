<template>
  <!-- 猜你喜欢商品 -->
  <div class="goods wrapper new">
    <!-- 标题 -->
    <div class="title">
      <div class="left">
        <h3>猜你喜欢</h3>
        <p>眼光独特 物美价廉</p>
      </div>
      <div class="right">
        <router-link to="/rank">
          <a href="#" class="more">查看全部<span class="iconfont icon-arrow-right"></span></a>
        </router-link>
      </div>
    </div>
    <!-- 内容 -->
    <div class="bd">
      <div class="bd-left">
        <ul>
          <li v-for="product in leftProducts" :key="product.id" class="pro-li">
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
                      <span class="iconfont icon-caigou-xianxing"></span>
                    </div>
                    <div class="iconback">
                      <span class="iconfont icon-dianpu"></span>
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
      </div>
      <div class="bd-right" v-if="rightProduct">
        <router-link :to="`/detail/${rightProduct.id}`">
          <div class="right-content">
            <div class="pic">
              <img :src="rightProduct.image" :alt="rightProduct.name">
              <span class="product-tag">{{ rightProduct.tag || '新品' }}</span>
            </div>
            <div class="txt">
              <div class="stars">
                <el-rate
                  :model-value="rightProduct.rating || 0"
                  :max="5"
                  disabled
                  void-color="#E4E7ED"
                  disabled-void-color="#E4E7ED"
                />
              </div>
              <h4>{{ rightProduct.name }}</h4>
              <p>¥<span>{{ rightProduct.price }}</span>起</p>
              <button class="cart-btn" @click.prevent="addToCart(rightProduct)">
                加入购物车
                <span class="iconfont icon-cart"></span>
              </button>
            </div>
          </div>
        </router-link>
      </div>
      <!-- 当没有第7个商品时的回退显示 -->
      <div class="bd-right" v-else>
        <div class="right-content fallback">
          <div class="txt">
            新品尝鲜
          </div>
          <div class="txt">
            果冻橙子
          </div>
          <button class="cart-btn">
            加入购物车
            <span class="iconfont icon-cart"></span>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang='ts' setup>
import { ref, onMounted, computed } from 'vue'
import { useFruitStore } from '@/stores/fruitStore'
import { ElMessage } from 'element-plus'
import { useCartStore } from '@/stores/cartStore'

const fruitStore = useFruitStore()
const cartStore = useCartStore()
const allProducts = ref<any[]>([])
const loading = ref(false)

// 计算左侧显示的商品（前6个）
const leftProducts = computed(() => {
  return allProducts.value.slice(0, 6)
})

// 计算右侧显示的商品（第7个）
const rightProduct = computed(() => {
  return allProducts.value[6] || null
})

// 获取猜你喜欢商品
const fetchGuessProducts = async () => {
  try {
    loading.value = true
    // 从接口获取推荐商品，获取7个以便右侧显示第7个
    const response = await fruitStore.getRecommendFruit(7)
    console.log(response);
    
    if (response.code === 1 && response.data) {
      allProducts.value = response.data.map((item: any, index: number) => ({
        id: item.id,
        name: item.name,
        price: item.price,
        stock: item.stock,
        image: item.mainImage || "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png",
        rating: item.rating || 0,
        tag: getProductTag(item, index)
      }))
      
      // 如果接口返回的商品数量不足7个，补充默认数据
      if (allProducts.value.length < 7) {
        const defaultProducts = getDefaultProducts()
        // 只补充缺少的商品，保持原有的商品
        for (let i = allProducts.value.length; i < 7; i++) {
          allProducts.value.push(defaultProducts[i] || defaultProducts[0])
        }
      }
    } else {
      // 如果接口没有返回数据，使用默认数据
      allProducts.value = getDefaultProducts()
    }
  } catch (error) {
    console.error('获取猜你喜欢商品失败:', error)
    // 如果接口出错，使用默认数据
    allProducts.value = getDefaultProducts()
  } finally {
    loading.value = false
  }
}

// 获取商品标签
const getProductTag = (item: any, index: number): string => {
  // 根据商品属性决定标签
  if (item.saleCount > 1000) return '爆款'
  if (item.rating >= 4.8) return '精品'
  if (item.price < 20) return '特价'
  // 为第7个商品设置特殊标签
  if (index === 6) return '新品'
  return '推荐'
}

// 获取默认商品数据（备用）
const getDefaultProducts = () => {
  return [
    {
      id: 1,
      name: '【特价】金钻菠萝 2个装',
      price: '32',
      stock: 100,
      image: 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/pineapple.jpg',
      rating: 4.9,
      sales: 1250,
      tag: '特价'
    },
    {
      id: 2,
      name: '【现货】夏日新鲜葡萄礼盒',
      price: '10.9',
      stock: 80,
      image: 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/grape.png',
      rating: 4.7,
      sales: 890,
      tag: '新品'
    },
    {
      id: 3,
      name: '【爆款】赣南脐橙 5斤装',
      price: '15.99',
      stock: 150,
      image: 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/orange.jpeg',
      rating: 4.8,
      sales: 2100,
      tag: '爆款'
    },
    {
      id: 4,
      name: '【精品】红富士苹果 12个装',
      price: '59.9',
      stock: 60,
      image: 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/apple.jpg',
      rating: 4.9,
      sales: 980,
      tag: '精品'
    },
    {
      id: 5,
      name: '【特价】迷你小苹果',
      price: '10.99',
      stock: 120,
      image: 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/smallapple.png',
      rating: 4.6,
      sales: 750,
      tag: '特价'
    },
    {
      id: 6,
      name: '【特价】红心火龙果',
      price: '25.99',
      stock: 90,
      image: 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/pitaya.png',
      rating: 4.7,
      sales: 680,
      tag: '特价'
    },
    {
      id: 7,
      name: '【新品】果冻橙子礼盒',
      price: '39.99',
      stock: 70,
      image: 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/orange2.jpg',
      rating: 4.8,
      sales: 520,
      tag: '新品'
    }
  ]
}

// 获取用户信息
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
const addToCart = async (fruit: any) => {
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
  fetchGuessProducts()
})
</script>

<style scoped>
@import '@/assets/css/mainpage.css';
@import '../../assets/css/base.css';
@import '../../assets/css/common.css';

.bd {
  display: flex;
  flex-direction: row;
}

.bd-right {
  display: block;
  width: 570px;
  height: 550px;
  margin-left: 20px;
  background: #f9f9f9;
  cursor: pointer;
  position: relative;
  flex: 1;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
}

.bd-right .right-content {
  display: flex;
  flex-direction: column;
  height: 100%;
  padding: 20px;
  box-sizing: border-box;
}

.bd-right .pic {
  width: 100%;
  height: 300px;
  overflow: hidden;
  border-radius: 8px;
  position: relative;
  margin-bottom: 20px;
}

.bd-right .pic img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.4s;
}

.bd-right:hover .pic img {
  transform: scale(1.05);
}

.bd-right .product-tag {
  position: absolute;
  top: 10px;
  left: 10px;
  background: #ff4d4f;
  color: white;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 14px;
  font-weight: bold;
}

.bd-right .icons {
  position: absolute;
  bottom: 10px;
  left: 0;
  right: 0;
  display: flex;
  justify-content: center;
  gap: 15px;
  opacity: 0;
  transition: opacity 0.3s;
}

.bd-right:hover .icons {
  opacity: 1;
}


.bd-right .txt {
  flex: 1;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}

.bd-right .txt h4 {
  font-size: 22px;
  font-weight: 700;
  margin: 10px 0;
  color: #333;
  line-height: 1.4;
}

.bd-right .txt p {
  font-size: 24px;
  color: #ff4d4f;
  font-weight: bold;
  margin: 15px 0;
}

.bd-right .cart-btn {
  width: 160px;
  height: 50px;
  background: linear-gradient(135deg, #27ba9b 0%, #1e9e85 100%);
  color: white;
  border: none;
  border-radius: 25px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  transition: all 0.3s;
  margin-top: auto;
}

.bd-right .cart-btn:hover {
  background: linear-gradient(135deg, #1e9e85 0%, #27ba9b 100%);
  transform: translateY(-3px);
  box-shadow: 0 6px 20px rgba(39, 186, 155, 0.4);
}

.bd-right .cart-btn .iconfont {
  font-size: 18px;
}

/* 回退样式 */
.bd-right .fallback {
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  height: 100%;
  background: linear-gradient(135deg, #f9f9f9 0%, #e9ecef 100%);
  color: #666;
}

.bd-right .fallback .txt {
  font-size: 32px;
  font-weight: 700;
  margin: 10px 0;
  text-align: center;
}

.bd-left {
  flex: 2;
}

.bd-left ul {
  display: flex;
  flex-wrap: wrap; 
  justify-content: space-between;
}

.bd-left li {
  width: 390px;
  height: 170px;
  margin-bottom: 20px;
}

.pic .icons {
  left: 70px;
}

.frame {
  display: flex;
}

.bd-left li .pic {
  width: 150px;
  height: 150px;
  overflow: hidden;
}

.bd-left li .pic img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.4s;
}

.bd-left li:hover .icons {
  opacity: 0;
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
    width: 100%;
    margin-bottom: 0;
  }
  
  .bd-left ul {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
    width: 100%;
  }
  
  .bd-left li {
    width: calc(50% - 6px) !important;
    height: auto !important;
    margin-bottom: 15px;
    background: white;
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  }
  
  /* 只显示前4个商品（两行） */
  .bd-left li:nth-child(n+7) {
    display: none;
  }
  
  .bd-left .frame {
    flex-direction: column;
    height: 100%;
    padding-bottom: 0 !important;
  }
  
  .bd-left li .pic {
    width: 100% !important;
    max-height: 100px !important;
  }
  
  .bd-left li .pic img {
    width: 100%;
    height: 100%;
    object-fit: cover;
  }
  
  .bd-left li .txt {
    padding: 0px;
    width: 100%;
  }
  
  .bd-left li .txt h4 {
    font-size: 15px;
    margin: 2px 0;
    display: -webkit-box;
    -webkit-box-orient: vertical;
    overflow: hidden;
    text-overflow: ellipsis;
    height: 40px;
    line-height: 20px;
  }
  
  .bd-left li .txt p {
    font-size: 18px;
    color: #ff4d4f;
    font-weight: bold;
    margin: 5px 0;
  }
  
  .bd-left .cart-btn {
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
  
  /* 隐藏右侧区域 */
  .bd-right {
    display: none !important;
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
}

/* 极窄屏幕（如竖屏手机）调整 */
@media (max-width: 480px) {
  .bd-left li {
    width: calc(50% - 6px);
    flex: 0 0 calc(50% - 6px);
  }
  
  .bd-left ul {
    gap: 10px;
  }
}
</style>