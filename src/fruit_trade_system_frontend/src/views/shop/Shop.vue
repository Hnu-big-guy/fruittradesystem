<template>
  <div class="seller-wrapper">
    <div class="seller-detail">
      <!-- 卖家基本信息 -->
      <div class="seller-header">
        <div class="seller-basic-info">
          <div class="seller-avatar">
            <img :src="getSellerAvatar" :alt="seller.shopName || seller.username" />
          </div>
          <div class="seller-info">
            <div class="seller-name-wrapper">
              <h1 class="seller-name">{{ seller.shopName || seller.username + '的小店' }}</h1>
              <button
                v-if="isOwner"
                class="edit-btn"
                @click="showEditModal = true"
                title="编辑店铺信息"
              >
                <i class="fas fa-edit"></i>
              </button>
            </div>
            
            <!-- 店铺描述 (slogan) -->
            <div class="seller-slogan">
              <i class="iconfont icon-icon-test2"></i>
              <span>{{ seller.slogan || '这个用户很懒，什么都没有写' }}</span>
            </div>
            
            <!-- 卖家电话 -->
            <div class="seller-contact" v-if="seller.phone">
              <i class="iconfont icon-tianxuangouren"></i>
              <span>{{ seller.phone }}</span>
            </div>
            
            <!-- 在售商品数量 -->
            <div class="seller-stats">
              <div class="stat-item">
                <span class="stat-value">{{ totalProducts }}</span>
                <span class="stat-label">在售商品</span>
              </div>
              <div class="stat-item">
                <span class="stat-value">{{ totalPages }}</span>
                <span class="stat-label">总页数</span>
              </div>
            </div>
          </div>
        </div>
        
        <!-- 关注和联系按钮 -->
        <div class="seller-actions" v-if="!isOwner">
          <button
            class="follow-btn"
            :class="{ following: isFollowing }"
            @click="toggleFollow"
            :disabled="followLoading || !authStore.isLoggedIn"
          >
            <i
              class="fas"
              :class="
                followLoading
                  ? 'fa-spinner fa-spin'
                  : isFollowing
                  ? 'fa-check'
                  : 'fa-plus'
              "
            ></i>
            {{
              followLoading
                ? "处理中..."
                : !authStore.isLoggedIn
                ? "请先登录"
                : isFollowing
                ? "已关注"
                : "加关注"
            }}
          </button>
          <button class="contact-btn" @click="contactSeller">
            <i class="iconfont icon-xiaoxi-zhihui"></i>
            联系卖家
          </button>
        </div>
      </div>

      <!-- 在售水果 -->
      <div class="seller-products">
        <h2 class="section-title">在售水果 ({{ totalProducts }})</h2>
        <div v-if="productsLoading" class="loading">
          <i class="fas fa-spinner fa-spin"></i> 加载中...
        </div>
        <div v-else-if="allProducts.length === 0" class="empty-state">
          <p>暂无在售商品</p>
        </div>

        <div v-else>
          <!-- 商品列表 -->
          <div class="products-grid">
            <ul class="product-list">
              <ShopProductCard
                v-for="product in paginatedProducts"
                :key="product.id"
                :product="product"
                @add-to-cart="handleAddToCart(product)"
              />
            </ul>
          </div>
          
          <!-- 分页组件 -->
          <div class="pagination-container" v-if="totalProducts > 0">
            <el-pagination
              v-model:current-page="currentPage"
              v-model:page-size="pageSize"
              :page-sizes="[8,16, 24, 32, 40]"
              :small="true"
              :background="true"
              layout="total, sizes, prev, pager, next, jumper"
              :total="totalProducts"
              @size-change="handleSizeChange"
              @current-change="handleCurrentChange"
            />
          </div>
        </div>
      </div>
    </div>
    
    <!-- 编辑店铺信息模态框 -->
    <EditShopModal
      v-model:visible="showEditModal"
      :shop-data="seller"
      @save="handleSaveShopInfo"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted, watch } from "vue";
import { useRoute } from "vue-router";
import { ElMessage } from "element-plus";
import ShopProductCard from "./ShopProductCard.vue";
import EditShopModal from "./EditShopModal.vue";
import { followApi } from "@/apis/follow";
import { fruitApi } from "@/apis/fruit";
import { userApi } from "@/apis/user";
import { useAuthStore } from "@/stores/authStore";
import { useCartStore } from "@/stores/cartStore";
import { useRouter } from "vue-router";
import type { FruitDetail } from "@/types/fruitType";

const route = useRoute();
const authStore = useAuthStore();
const cartStore = useCartStore();
const router = useRouter();

// 状态
const isFollowing = ref(false);
const followLoading = ref(false);
const showEditModal = ref(false);
const productsLoading = ref(false);
const sellerLoading = ref(false);

// 分页相关状态
const currentPage = ref(1);
const pageSize = ref(8);

// 商品数据
const allProducts = ref<Array<{
  id: number;
  name: string;
  price: string;
  mainImage: string;
  tag: string;
  rating: number;
  stock: number;
}>>([]);

// 卖家数据
const seller = reactive({
  id: null as number | null,
  username: "",
  shopName: "",
  avatar: "",
  phone: "",
  slogan: "",
});

// 计算属性
const isOwner = computed(() => {
  return authStore.isLoggedIn && authStore.userInfo?.id === seller.id;
});

// 计算总商品数
const totalProducts = computed(() => allProducts.value.length);

// 计算总页数
const totalPages = computed(() => Math.ceil(totalProducts.value / pageSize.value));

// 计算当前页的商品
const paginatedProducts = computed(() => {
  const startIndex = (currentPage.value - 1) * pageSize.value;
  const endIndex = startIndex + pageSize.value;
  return allProducts.value.slice(startIndex, endIndex);
});

// 从路由参数获取卖家ID 
const getSellerId = (): number | null => {
  const sellerId = route.params.id;
  console.log("路由参数:", route.params);
  
  if (sellerId) {
    if (Array.isArray(sellerId)) {
      const id = sellerId[0];
      return id ? parseInt(id) : null;
    } else {
      return parseInt(sellerId);
    }
  }
  return null;
};

// 获取卖家信息
const fetchSellerInfo = async () => {
  const sellerId = getSellerId();
  if (!sellerId) {
    ElMessage.error("卖家ID不存在");
    return;
  }
  
  sellerLoading.value = true;
  try {
    const response = await userApi.getUserInfoById(sellerId);
    
    if (response.code === 1 && response.data) {
      const userData = response.data;
      
      Object.assign(seller, {
        id: userData.id,
        username: userData.username,
        shopName: userData.shopName,
        avatar: userData.avatar,
        phone: userData.phone,
        slogan: userData.slogan
      });
      
      console.log("卖家信息获取成功:", seller);
    } else {
      ElMessage.error("获取卖家信息失败: " + (response.msg || "未知错误"));
    }
  } catch (error) {
    console.error("获取卖家信息失败:", error);
    ElMessage.error("获取卖家信息失败");
  } finally {
    sellerLoading.value = false;
  }
};

// 获取卖家头像
const getSellerAvatar = computed(() => {
  if (seller.avatar) {
    if (seller.avatar.startsWith('http')) {
      return seller.avatar;
    }
    return seller.avatar;
  }
  return "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png";
});

// 获取商品列表
const fetchProducts = async () => {
  const sellerId = getSellerId();
  if (!sellerId) return;
  
  productsLoading.value = true;
  try {
    const response = await fruitApi.getFruitsBySellerId(sellerId);
    
    if (response.code === 1 && response.data) {
      allProducts.value = response.data.map((fruit: any) => ({
        id: fruit.id,
        name: fruit.name,
        price: fruit.price?.toFixed(2) || "0.00",
        mainImage: getProductImage(fruit),
        tag: getProductTag(fruit),
        rating: fruit.rating || 0,
        stock: fruit.stock || 0
      }));
      
      // 重置到第一页
      currentPage.value = 1;
      
      console.log("商品列表获取成功:", {
        total: allProducts.value.length,
        currentPage: currentPage.value,
        pageSize: pageSize.value,
        paginatedCount: paginatedProducts.value.length
      });
    } else {
      allProducts.value = [];
    }
  } catch (error) {
    console.error("获取商品列表失败:", error);
    ElMessage.error("获取商品列表失败");
    allProducts.value = [];
  } finally {
    productsLoading.value = false;
  }
};

// 分页事件处理方法
const handleSizeChange = (newSize: number) => {
  pageSize.value = newSize;
  currentPage.value = 1; // 切换每页条数时回到第一页
  console.log("每页条数改变:", newSize, "当前页:", currentPage.value);
};

const handleCurrentChange = (newPage: number) => {
  currentPage.value = newPage;
  console.log("页码改变:", newPage);
};

// 获取商品图片
const getProductImage = (fruit: any): string => {
  if (fruit.mainImage) {
    if (fruit.mainImage.startsWith("http")) {
      return fruit.mainImage;
    }
    return fruit.mainImage;
  }
  return "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png";
};

// 根据商品属性获取标签
const getProductTag = (fruit: any): string => {
  if (fruit.isHot) return "热销";
  if (fruit.isNew) return "新品";
  if (fruit.isDiscount) return "特价";
  if (fruit.rating >= 4.5) return "爆款";
  return "";
};

// 检查关注状态
const checkFollowStatus = async () => {
  const sellerId = getSellerId();
  if (!authStore.isLoggedIn || isOwner.value || !sellerId) return;
  
  try {
    const response = await followApi.checkFollow(sellerId);
    if (response.code === 1) {
      isFollowing.value = response.data;
    }
  } catch (error) {
    console.error("检查关注状态失败:", error);
  }
};

// 切换关注状态
const toggleFollow = async () => {
  const sellerId = getSellerId();
  if (!authStore.isLoggedIn || isOwner.value || !sellerId) return;
  
  followLoading.value = true;
  try {
    if (isFollowing.value) {
      const response = await followApi.removeFollow(sellerId);
      if (response.code === 1) {
        isFollowing.value = false;
        ElMessage.success("取消关注成功");
      } else {
        ElMessage.error(response.msg || "取消关注失败");
      }
    } else {
      const response = await followApi.addFollow(sellerId);
      if (response.code === 1) {
        isFollowing.value = true;
        ElMessage.success("关注成功");
      } else {
        ElMessage.error(response.msg || "关注失败");
      }
    }
  } catch (error) {
    console.error("操作关注失败:", error);
    ElMessage.error("操作失败，请重试");
  } finally {
    followLoading.value = false;
  }
};

// 获取用户信息
const getUserInfo = () => {
  try {
    const userInfoStr = localStorage.getItem('userInfo');
    if (userInfoStr) {
      return JSON.parse(userInfoStr);
    }
    return null;
  } catch (error) {
    console.error('获取用户信息失败:', error);
    return null;
  }
};

// 处理添加到购物车
const handleAddToCart = async (product: any) => {
  console.log(product);
  if (!product.stock || product.stock <= 0) {
    ElMessage.warning('商品暂无库存');
    return;
  }
  
  if (!authStore.isLoggedIn) {
    ElMessage.warning('请先登录');
    router.push('/');
    return;
  }
  
  const userInfo = getUserInfo();
  if (!userInfo || !userInfo.id) {
    ElMessage.error('用户信息获取失败');
    return;
  }
  
  try {
    const addToCartData = {
      userId: userInfo.id,
      productId: product.id,
      quantity: 1
    };
    
    console.log('添加购物车数据:', addToCartData);
    
    const response = await cartStore.addToCart(addToCartData);
    if (response.code === 1) {
      ElMessage.success(`已添加 ${product.name} 到购物车`);
    } else {
      ElMessage.error(response?.msg || '加入购物车失败');
    }
  } catch (error) {
    console.error('提交失败:', error);
    ElMessage.error('加入购物车失败，请重试');
  }
};

// 联系卖家
const contactSeller = () => {
  if (seller.phone) {
    ElMessage.info(`联系卖家：${seller.phone}`);
    
    navigator.clipboard.writeText(seller.phone).then(() => {
      console.log("手机号已复制到剪贴板");
    }).catch(err => {
      console.error("复制失败:", err);
    });
  } else {
    ElMessage.warning("卖家未提供联系方式");
  }
};

// 处理保存店铺信息
const handleSaveShopInfo = async (newData: any) => {
  try {
    const updateData = {
      id: seller.id,
      shopName: newData.name,
      slogan: newData.description
    };
    
    const response = await authStore.updateUserInfo(updateData);
    
    if (response.success) {
      seller.shopName = newData.name;
      seller.slogan = newData.description;
      ElMessage.success("店铺信息更新成功！");
    } else {
      ElMessage.error(`更新失败：${response.msg}`);
    }
  } catch (error) {
    console.error("更新店铺信息失败:", error);
    ElMessage.error("更新失败，请稍后重试");
  }
};

// 初始化数据
const initData = async () => {
  await fetchSellerInfo();
  await fetchProducts();
  
  if (authStore.isLoggedIn && !isOwner.value) {
    await checkFollowStatus();
  }
};

// 组件挂载后的初始化
onMounted(async () => {
  console.log("卖家详情页组件已加载");
  await initData();
});

// 监听路由变化
watch(
  () => route.params.id,
  async (newSellerId) => {
    if (newSellerId) {
      await initData();
    }
  }
);

// 监听登录状态变化
watch(
  () => authStore.isLoggedIn,
  (isLoggedIn) => {
    if (isLoggedIn && seller.id && !isOwner.value) {
      checkFollowStatus();
    }
  }
);
</script>

<style scoped>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Segoe UI", "Microsoft YaHei", sans-serif;
}

.seller-wrapper {
  background: var(--bg-main);
  min-height: 100vh;
}

.seller-detail {
  max-width: 1240px;
  width: 100%;
  margin: 0 auto;
  padding: 20px;
  min-height: 100vh;
}

/* 卖家头部信息 */
.seller-header {
  background-color: var(--bg-card);
  border-radius: 12px;
  padding: 30px;
  margin-bottom: 20px;
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
}

.seller-basic-info {
  display: flex;
  gap: 20px;
}

.seller-avatar {
  width: 100px;
  height: 100px;
  border-radius: 50%;
  overflow: hidden;
  border: 3px solid #27ba9b;
  flex-shrink: 0;
}

.seller-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.seller-info {
  flex: 1;
}

.seller-name-wrapper {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 12px;
}

.seller-name {
  font-size: 1.8rem;
  font-weight: bold;
  color: var(--text-primary);
  margin: 0;
}

.edit-btn {
  background: none;
  border: none;
  color: #666;
  cursor: pointer;
  font-size: 1rem;
  padding: 4px 8px;
  border-radius: 4px;
  transition: all 0.2s;
}

.edit-btn:hover {
  color: #27ba9b;
  background-color: rgba(39, 186, 155, 0.1);
}

.seller-slogan {
  display: flex;
  align-items: flex-start;
  gap: 8px;
  margin-bottom: 15px;
  color: #666;
  font-style: italic;
  font-size: 0.95rem;
  line-height: 1.4;
  max-width: 600px;
}

.seller-slogan i {
  color: #27ba9b;
  font-size: 0.9rem;
  margin-top: 2px;
}

.seller-contact {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 20px;
  color: #666;
}

.seller-contact i {
  color: #27ba9b;
  font-size: 1rem;
}

.seller-stats {
  display: flex;
  gap: 30px;
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
}

.stat-value {
  font-size: 1.5rem;
  font-weight: bold;
  color: var(--text-primary);
}

.stat-label {
  font-size: 0.9rem;
  color: #666;
  margin-top: 5px;
}

.seller-actions {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.follow-btn,
.contact-btn {
  padding: 10px 20px;
  border-radius: 6px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 8px;
  justify-content: center;
  min-width: 120px;
  border: none;
  font-size: 0.95rem;
}

.follow-btn {
  background-color: #27ba9b;
  color: white;
}

.follow-btn:hover:not(:disabled) {
  background-color: #219a80;
}

.follow-btn.following {
  background-color: #f0f0f0;
  color: #666;
}

.follow-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.contact-btn {
  background-color: white;
  color: #27ba9b;
  border: 1px solid #27ba9b;
}

.contact-btn:hover {
  background-color: #f0f9f7;
}

/* 在售水果区域 */
.seller-products {
  background-color: transparent;
  border-radius: 12px;
  padding: 30px;
}

.section-title {
  font-size: 1.5rem;
  font-weight: bold;
  color: var(--text-primary);
  margin-bottom: 20px;
  padding-bottom: 10px;
  border-bottom: 1px solid var(--bd-card);
}

.loading,
.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  color: #666;
  font-size: 1rem;
}

.loading i {
  font-size: 1.5rem;
  margin-bottom: 10px;
  color: #27ba9b;
}

.empty-state i {
  font-size: 3rem;
  margin-bottom: 15px;
  color: #ccc;
}

/* 商品列表样式 */
.product-list {
  display: flex;
  flex-wrap: wrap;
  gap: 20px;
  list-style: none;
  padding: 0;
  margin: 0;
}

/* 分页样式 - 与分类页面保持一致 */
.pagination-container {
  margin: 20px auto;
  padding: 20px 0;
  text-align: center;
  background-color: #e1f9de;
}

.pagination-container .el-pagination {
  justify-content: center;
}

.iconfont{
  font-size: 24px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .seller-header {
    flex-direction: column;
    gap: 20px;
  }

  .seller-basic-info {
    flex-direction: column;
    align-items: center;
    text-align: center;
  }

  .seller-stats {
    justify-content: center;
    width: 100%;
  }

  .seller-actions {
    flex-direction: row;
    width: 100%;
  }

  .follow-btn,
  .contact-btn {
    flex: 1;
  }
  
  .product-list {
    justify-content: center;
  }
  
  .pagination-container {
    padding: 16px;
  }
  
  .pagination-container .el-pagination {
    flex-wrap: wrap;
    justify-content: center;
  }
}

@media (max-width: 480px) {
  .seller-detail {
    padding: 10px;
  }

  .seller-header,
  .seller-products {
    padding: 20px 15px;
  }
  
  .product-list {
    flex-direction: column;
    align-items: center;
  }
}
</style>

<style>
@import '@/assets/css/base.css';
</style>