<template>
  <li class="shop-pro-li">
    <router-link :to="`/detail/${product.id}`">
      <div class="shop-frame">
        <div class="shop-pic">
          <img :src="product.mainImage" :alt="product.name" loading="lazy">
          <span class="shop-product-tag" v-if="product.tag">{{ product.tag }}</span>
          <div class="shop-icons">
            <div class="shop-iconback" @click.prevent="addToCart">
              <span class="iconfont icon-caigou-xianxing"></span>
            </div>
          </div>
        </div>
        <div class="shop-txt">
          <div class="shop-stars">
            <el-rate
              v-model="product.rating"
              :max="5"
              disabled
              void-color="#E4E7ED"
              disabled-void-color="#E4E7ED"
              score-template="{value}"
            />
          </div>
          <h4>{{ product.name }}</h4>
          <p>¥<span>{{ product.price }}</span>起</p>
          <button class="shop-cart-btn" @click.prevent="addToCart">
            加入购物车
            <span class="iconfont icon-cart"></span>
          </button>
        </div>
      </div>
    </router-link>
  </li>
</template>

<script setup lang="ts">
// 定义商品接口
interface Product {
  id: number
  name: string
  price: string
  mainImage: string
  tag: string
  rating: number
}

// 定义组件属性
const props = defineProps<{
  product: Product
}>()

// 定义组件事件
const emit = defineEmits<{
  addToCart: [product: Product]
}>()

// 添加到购物车
const addToCart = () => {
  emit('addToCart', props.product)
}
</script>

<style scoped>
.shop-pro-li {
  width: calc(25% - 15px);
  margin-bottom: 20px;
  box-sizing: border-box;
}

.shop-frame {
  background: var(--bg-card);
  border-radius: 8px;
  overflow: hidden;
  transition: all 0.3s ease;
  height: 100%;
  border: 1px solid var(--bd-card);
}

.shop-frame:hover {
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
}

.shop-pic {
  position: relative;
  width: 100%;
  height: 180px;
  overflow: hidden;
}

.shop-pic img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.shop-frame:hover .shop-pic img {
  transform: scale(1.05);
}

.shop-product-tag {
  position: absolute;
  top: 10px;
  right: 10px;
  background: #e74c3c;
  color: white;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 0.8rem;
  font-weight: bold;
  z-index: 1;
}

.shop-icons {
  position: absolute;
  bottom: 10px;
  right: 10px;
  display: flex;
  gap: 5px;
  opacity: 0;
  transition: opacity 0.3s ease;
}

.shop-frame:hover .shop-icons {
  opacity: 1;
}

.shop-iconback {
  width: 30px;
  height: 30px;
  background: rgba(255, 255, 255, 0.9);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: background 0.2s ease;
}

.shop-iconback:hover {
  background: white;
}

.shop-iconback .iconfont {
  font-size: 16px;
  color: #27ba9b;
}

.shop-txt {
  padding: 15px;
}

.shop-stars {
  margin-bottom: 10px;
}

.shop-txt h4 {
  font-size: 1rem;
  font-weight: 600;
  color: var(--text-primary);
  line-height: 1.4;
  height: 42px;
  overflow: hidden;
  display: -webkit-box;
  /* -webkit-line-clamp: 2; */
  -webkit-box-orient: vertical;
}

.shop-txt p {
  font-size: 16px;
  color: #e4393c;
  font-weight: 600;
  margin-bottom: 12px;
  margin-left: 0;
}

.shop-txt p span {
  font-size: 20px;
}

.shop-cart-btn {
  width: 100%;
  background: #27ba9b;
  color: white;
  border: none;
  border-radius: 6px;
  padding: 8px 0;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: background 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 5px;
}

.shop-cart-btn:hover {
  background: #219a80;
}

.shop-cart-btn .iconfont {
  font-size: 16px;
}

/* 响应式设计 */
@media (max-width: 1024px) {
  .shop-pro-li {
    width: calc(33.333% - 13.33px);
  }
}

@media (max-width: 768px) {
  .shop-pro-li {
    width: calc(50% - 10px);
  }
}

@media (max-width: 480px) {
  .shop-pro-li {
    width: 100%;
  }
}
</style>