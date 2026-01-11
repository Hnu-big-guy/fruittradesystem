<template>
  <li class="pro-li">
    <router-link :to="`/detail/${product.id}`">
      <div class="frame">
        <div class="pic">
          <img :src="product.mainImage||product.image" :alt="product.name" loading="lazy">
          <span class="product-tag" v-if="product.tag">{{ product.tag }}</span>
          <div class="icons">
            <div class="iconback" @click.prevent="toggleEvaluate">
              <span class="iconfont icon-icon-test" title="加入评估"></span>
            </div>
            <div class="iconback" @click.prevent="addToCart">
              <span class="iconfont icon-caigou-xianxing" title="加入购物车"></span>
            </div>
            <div class="iconback" @click.prevent="goToShop">
              <span class="iconfont icon-dianpu" title="查看店铺"></span>
            </div>
          </div>
        </div>
        <div class="txt">
          <div class="stars">
            <el-rate
              v-model="product.rating"
              :max="5"
              disabled
              void-color="#E4E7ED"
              disabled-void-color="#E4E7ED"
              score-template="{value}"
              size="small"
            />
          </div>
          <h4 class="product-name">{{ product.name }}</h4>
          <p>¥<span>{{ product.price }}</span>起</p>
          <div class="btns">
            <button class="cart-btn" @click.prevent="addToCart">
            加入购物车
          </button>
          <button 
            class="evaluate-btn" 
            @click.prevent="toggleEvaluate"
            :class="{ 'selected': isSelected }"
            :disabled="isMaxSelected && !isSelected"
          >
            {{ isSelected ? '已选择' : '加入评估' }}
          </button>
          </div>
        </div>
      </div>
    </router-link>
  </li>
</template>

<script setup lang="ts">
import { RouterLink, useRouter } from 'vue-router'
import type { FruitDetail } from '@/types/fruitType'

// 定义组件属性
const props = defineProps<{
  product: FruitDetail
  isSelected: boolean
  isMaxSelected: boolean
}>()

// 定义组件事件
const emit = defineEmits<{
  addToCart: [product: FruitDetail]
  toggleEvaluate: [product: FruitDetail]
}>()

// 路由实例
const router = useRouter()

// 添加到购物车
const addToCart = () => {
  emit('addToCart', props.product)
}

// 切换评估状态
const toggleEvaluate = () => {
  if (!props.isMaxSelected || props.isSelected) {
    emit('toggleEvaluate', props.product)
  }
}

// 跳转到店铺页面
const goToShop = () => {
  // 假设商品有sellerId属性用于跳转店铺
  router.push(`/shop/${props.product.sellerId || 1}`)
}
</script>

<style scoped>
@import '@/assets/css/mainpage.css';
@import '@/assets/css/base.css';
@import '@/assets/css/common.css';

.stars {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 8px;
}

.txt p {
  font-size: 16px;
  color: #e4393c;
  font-weight: 600;
  margin-bottom: 8px;
  margin-left: 8px;
}

.txt span {
  font-size: 20px;
}

.evaluate-btn {
  width: 80px;
  height: 30px;
  background-color: rgb(255, 193, 7);
  border-radius: 3px;
  margin-left: 8px;
  border: 0 solid #000;
  color: #854d0e;
  font-size: 13px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.5s;
}

.evaluate-btn:hover:not(:disabled) {
  background-color: #f57c00;
  color: #fff;
  transform: translateY(-5px);
}

.evaluate-btn.selected {
  background-color: #4caf50;
  color: #fff;
}

.evaluate-btn:disabled {
  background-color: #cccccc;
  cursor: not-allowed;
  opacity: 0.6;
  color: #666;
}

/* 商品名称限制两行显示 */
.product-name {
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
  text-overflow: ellipsis;
  line-height: 1.4;
  height: 2.8em;
  font-size: 14px;
  margin-bottom: 8px;
}

/* 移动端适配 */
@media (max-width: 768px) {
  .pro-li {
    width: 100%;
  }
  
  .frame {
    background: white;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
    transition: transform 0.3s;
  }
  
  .frame:hover {
    transform: translateY(-4px);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.12);
  }
  
  .pic {
    position: relative;
    padding-top: 75%; /* 4:3比例 */
    overflow: hidden;
  }
  
  .pic img {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    object-fit: cover;
  }
  
  .product-tag {
    position: absolute;
    top: 8px;
    left: 8px;
    background: rgba(255, 87, 34, 0.9);
    color: white;
    padding: 4px 8px;
    border-radius: 4px;
    font-size: 12px;
    z-index: 1;
  }
  
  .icons {
    position: absolute;
    top: 8px;
    right: 8px;
    display: flex;
    gap: 6px;
    opacity: 0;
    transition: opacity 0.3s;
    z-index: 1;
  }
  
  .pic:hover .icons {
    opacity: 1;
  }
  
  .iconback {
    background: rgba(255, 255, 255, 0.9);
    width: 28px;
    height: 28px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: all 0.3s;
  }
  
  .iconback:hover {
    background: white;
    transform: scale(1.1);
  }
  
  .iconback .iconfont {
    font-size: 14px;
    color: #333;
  }
  
  .txt {
    padding: 12px;
  }
  
  .stars {
    margin-bottom: 6px;
  }
  
  .stars :deep(.el-rate) {
    --el-rate-icon-size: 14px;
  }
  
  .txt p {
    font-size: 15px;
    margin-left: 0;
  }
  
  .txt span {
    font-size: 18px;
  }
  
  .btns {
    display: flex;
    gap: 8px;
    margin-top: 10px;
  }
  
  .cart-btn,
  .evaluate-btn {
    flex: 1;
    height: 32px;
    font-size: 12px;
    border-radius: 4px;
    transition: all 0.3s;
  }
  
  .cart-btn {
    background: #27ba9b;
    color: white;
    border: none;
    cursor: pointer;
  }
  
  .cart-btn:hover {
    background: #1e9e85;
  }
  
  .evaluate-btn {
    width: auto;
    margin-left: 0;
  }
}

/* 小屏幕手机进一步优化 */
@media (max-width: 480px) {
  .txt {
    padding: 10px;
  }
  
  .product-name {
    font-size: 13px;
    height: 2.6em;
  }
  
  .stars :deep(.el-rate) {
    --el-rate-icon-size: 12px;
  }
  
  .txt p {
    font-size: 14px;
  }
  
  .txt span {
    font-size: 16px;
  }
  
  .cart-btn,
  .evaluate-btn {
    height: 30px;
    font-size: 11px;
  }
  
  .btns {
    gap: 6px;
  }
}
</style>