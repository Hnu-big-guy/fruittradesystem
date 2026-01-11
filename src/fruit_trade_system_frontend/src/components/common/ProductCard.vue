<template>
  <li class="pro-li">
    <router-link to="/detail">
      <div class="frame">
        <div class="pic">
          <img :src="product.mainImage||product.image" :alt="product.name">
          <!-- <span class="product-tag">{{ product.tag }}</span> -->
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
          <button class="cart-btn" @click.prevent="addToCart">
            加入购物车
            <span class="iconfont icon-cart"></span>
          </button>
        </div>
      </div>
    </router-link>
  </li>
</template>

<script setup lang="ts">
// import { defineProps, defineEmits } from 'vue'

// 定义商品接口
interface Product {
  id: number
  name: string
  price: string
  mainImage: string
  image:any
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
@import '@/assets/css/mainpage.css';
@import '../../assets/css/base.css';
@import '../../assets/css/common.css';
.txt p span {
  font-size: 20px;
}
.txt h4,
.txt p {
  margin-left: 8px;
  color: var(--text-primary);
}
.txt p {
  font-size: 16px;
  color: #e4393c;
  font-weight: 600;
  margin-bottom: 8px;
  margin-left: 8px;
}
</style>