<template>
  <div class="search-page">
    <!-- 搜索框 -->
    <div class="search-header">
      <div class="logo-container">
        <img src="../../assets/img/logo.png" alt="" class="logo" @click="goToHome">
      </div>
      <Searchbox 
        v-model="searchKeyword" 
        @search="handleSearch" 
        placeholder="搜索水果商品..."
      />
    </div>

    <!-- 搜索结果 -->
    <div class="search-results wrapper">
      <!-- 搜索结果统计 -->
      <div class="search-stats" v-if="!loading && searchKeyword">
        <p>找到 {{ total }} 个相关商品</p>
      </div>

      <!-- 商品列表 -->
      <div class="goods wrapper new">
        <!-- 内容 -->
        <div class="bd">
          <ul>
            <li v-for="product in productList" :key="product.id" class="pro-li">
              <router-link :to="`/detail/${product.id}`">
                <div class="frame">
                  <div class="pic">
                    <img 
                      :src="product.image" 
                      :alt="product.name" 
                      @error="handleImageError"
                    />
                    <span class="product-tag" v-if="product.tag">{{ product.tag }}</span>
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
          <div v-else-if="productList.length === 0 && !loading && searchKeyword" class="empty">
            没有找到与"{{ searchKeyword }}"相关的商品
          </div>

          <!-- 初始状态 -->
          <div v-else-if="productList.length === 0 && !loading && !searchKeyword" class="empty">
            请输入关键词搜索水果商品
          </div>
        </div>

        <!-- 分页 -->
        <div class="pagination-wrapper" v-if="total > pageSize">
          <el-pagination
            v-model:current-page="pageNum"
            v-model:page-size="pageSize"
            :page-sizes="[10, 20, 30, 50]"
            :small="false"
            :disabled="false"
            :background="true"
            layout="total, sizes, prev, pager, next, jumper"
            :total="total"
            @size-change="handleSizeChange"
            @current-change="handleCurrentChange"
          />
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang='ts'>
import { ref, onMounted, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, ElPagination } from 'element-plus'
import Searchbox from '@/components/common/Searchbox.vue'
import { useFruitStore } from '@/stores/fruitStore'
import { useCartStore } from '@/stores/cartStore'

const route = useRoute()
const router = useRouter()
const cartStore = useCartStore()
const fruitStore = useFruitStore()

// 搜索关键词
const searchKeyword = ref('')
// 商品列表
const productList = ref<any[]>([])
// 分页参数
const pageNum = ref(1)
const pageSize = ref(10)
const total = ref(0)
// 加载状态
const loading = ref(false)

// 从路由参数获取搜索关键词
onMounted(() => {
  const keyword = route.query.keyword as string
  if (keyword) {
    searchKeyword.value = keyword
    const page = route.query.page as string
    if (page) {
      pageNum.value = parseInt(page) || 1
    }
    fetchSearchResults()
  }
})

// 监听路由变化
watch(
  () => route.query.keyword,
  (newKeyword) => {
    if (newKeyword && newKeyword !== searchKeyword.value) {
      searchKeyword.value = newKeyword as string
      pageNum.value = 1
      fetchSearchResults()
    }
  }
)

// 搜索处理
const handleSearch = () => {
  if (!searchKeyword.value.trim()) {
    ElMessage.warning('请输入搜索关键词')
    return
  }
  
  // 更新URL，保持搜索状态
  router.push({
    path: '/search',
    query: { 
      keyword: searchKeyword.value.trim(),
      page: 1
    }
  })
  
  pageNum.value = 1
  fetchSearchResults()
}

// 获取搜索结果
const fetchSearchResults = async () => {
  if (!searchKeyword.value.trim()) {
    productList.value = []
    total.value = 0
    return
  }

  try {
    loading.value = true
    const params = {
      keyword: searchKeyword.value.trim(),
      pageNum: pageNum.value,
      pageSize: pageSize.value
    }

    const response = await fruitStore.searchFruits(params)
    
    if (response.code === 1 && response.data) {
      // 映射数据格式
      productList.value = response.data.list.map((item: any) => ({
        id: item.id,
        name: item.name,
        price: item.price,
        stock: item.stock,
        image: item.mainImage || item.image || getDefaultImage(),
        rating: item.rating || 0,
        tag: item.tag || (item.rating >= 4.5 ? '高分' : '推荐'),
        description: item.description
      }))
      total.value = response.data.total || 0
    } else {
      productList.value = []
      total.value = 0
      if (response.msg) {
        ElMessage.warning(response.msg)
      }
    }
  } catch (error) {
    console.error('搜索失败:', error)
    ElMessage.error('搜索失败，请重试')
    productList.value = []
    total.value = 0
  } finally {
    loading.value = false
  }
}

// 获取默认图片
const getDefaultImage = () => {
  return "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png"
}

// 分页大小变化
const handleSizeChange = (newSize: number) => {
  pageSize.value = newSize
  pageNum.value = 1
  fetchSearchResults()
  
  // 更新URL中的页码和页大小
  router.push({
    path: '/search',
    query: { 
      keyword: searchKeyword.value.trim(),
      page: 1
    }
  })
}

// 当前页变化
const handleCurrentChange = (newPage: number) => {
  pageNum.value = newPage
  fetchSearchResults()
  
  // 更新URL中的页码
  router.push({
    path: '/search',
    query: { 
      keyword: searchKeyword.value.trim(),
      page: newPage
    }
  })
}

const goToHome=()=>{
  router.push('/home')
}

// 图片加载失败处理
const handleImageError = (event: Event) => {
  const img = event.target as HTMLImageElement
  img.src = getDefaultImage()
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
  if (!fruit.stock || fruit.stock <= 0) {
    ElMessage.warning('该商品暂无库存')
    return
  }
  
  // 检查用户是否登录
  const userInfo = getUserInfo()
  if (!userInfo) {
    ElMessage.warning('请先登录')
    router.push('/login')
    return
  }

  try {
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
</script>

<style scoped>
@import '@/assets/css/mainpage.css';
@import '@/assets/css/base.css';
@import '@/assets/css/common.css';

.search-page {
  min-height: calc(100vh - 200px);
  padding: 20px 0 40px;
  background-color: var(--bg-main);
}

.search-header {
  background: white;
  padding: 15px 0;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
  margin-bottom: 20px;
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 40px;
  flex-wrap: nowrap;
}

.search-header .nav-search {
  flex: 1;
  max-width: 600px;
  margin: 0;
}

.search-header input {
  width: 400px !important;
}

.logo-container {
  flex-shrink: 0;
}

.logo {
  width: 175px;
  height: 80px;
  cursor: pointer;
  object-fit: contain;
}

.search-results {
  background: white;
  border-radius: 8px;
  /* padding: 20px; */
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
  min-height: 400px;
}

.search-stats {
  padding: 15px 0;
  border-bottom: 1px solid #eee;
  margin-bottom: 20px;
}
.pro-li{
  width: 232px !important;
}
.search-stats p {
  color: #666;
  font-size: 14px;
  margin: 0;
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
  width: 100%;
  grid-column: 1 / -1;
}

/* 分页样式 */
.pagination-wrapper {
  margin-top: 30px;
  padding-top: 20px;
  border-top: 1px solid #eee;
  display: flex;
  justify-content: center;
}

/* 星星评分样式 - 从Score.vue复制 */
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

/* 商品列表网格布局 */
.bd ul {
  display: flex;
  justify-content: flex-start;
  flex-wrap: wrap;
  gap: 20px;
}

.bd li {
  width: 240px;
  height: 340px;
}

/* 响应式设计 */
@media (max-width: 1240px) {
  .wrapper {
    width: 100%;
    padding: 0 20px;
  }

  .bd ul {
    justify-content: center;
  }

  .bd li {
    width: calc(50% - 20px);
    margin-bottom: 20px;
  }

  .search-header input {
    width: 300px !important;
  }
  
  .search-header {
    gap: 30px;
  }
}

@media (max-width: 992px) {
  .search-header {
    flex-direction: column;
    gap: 15px;
    padding: 20px 0;
  }
  
  .search-header .nav-search {
    width: 100%;
    max-width: 500px;
  }
  
  .logo {
    width: 150px;
    height: 70px;
  }
}

@media (max-width: 768px) {
  .bd ul {
    flex-direction: column;
    align-items: center;
  }

  .bd li {
    width: 100%;
    max-width: 300px;
    height: auto;
    margin-bottom: 20px;
  }

  .bd li .pic {
    height: 200px;
  }

  .search-header input {
    width: 250px !important;
  }
  
  .search-header {
    padding: 15px 10px;
  }
  
  .search-header .nav-search {
    padding: 6px 10px;
  }
  
  .logo {
    width: 130px;
    height: 60px;
  }
}

@media (max-width: 480px) {
  .search-header input {
    width: 180px !important;
  }
  
  .search-header .nav-search {
    max-width: 100%;
  }
  
  .logo {
    width: 110px;
    height: 50px;
  }
}
</style>