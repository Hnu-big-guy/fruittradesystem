<template>
  <div class="card">
    <h2 class="card-title">
      <i class="fas fa-box"></i>
      订单信息
      <span v-if="isDirectBuy && directBuyProduct" class="direct-buy-tag">
        (直接购买)
      </span>
    </h2>
    
    <!-- 按卖家分组的商品 -->
    <div v-if="sellerGroups && sellerGroups.length > 0" class="seller-groups">
      <div v-for="sellerGroup in sellerGroups" :key="sellerGroup.sellerId" class="seller-group">
        <div class="seller-header">
          <i class="fas fa-store"></i>
          {{ sellerGroup.sellerName }}
        </div>
        <div class="order-item" v-for="item in sellerGroup.items" :key="item.id">
          <div class="item-img">
            <img :src="item.fruitImage || item.image" :alt="item.fruitName || item.name" @error="handleImageError">
          </div>
          <div class="item-info">
            <div class="item-name">{{ item.fruitName || item.name }}</div>
            <div class="item-price">¥{{ item.price.toFixed(2) }}</div>
          </div>
          <div class="item-quantity">×{{ item.quantity }}</div>
        </div>
        <div class="seller-subtotal">
          小计：¥{{ sellerGroup.subtotal.toFixed(2) }}
        </div>
      </div>
    </div>

    <!-- 直接显示商品列表（兼容旧格式） -->
    <div v-else-if="items && items.length > 0" class="order-items">
      <div class="order-item" v-for="item in items" :key="item.id">
        <div class="item-img">
          <img :src="item.fruitImage || item.image" :alt="item.fruitName || item.name" @error="handleImageError">
        </div>
        <div class="item-info">
          <div class="item-name">{{ item.fruitName || item.name }}</div>
          <div class="item-price">¥{{ item.price.toFixed(2) }}</div>
        </div>
        <div class="item-quantity">×{{ item.quantity }}</div>
      </div>
    </div>

    <div v-else class="empty-cart">
      <i class="fas fa-shopping-cart"></i>
      <p>暂无商品信息</p>
    </div>
  </div>
</template>

<script setup>
  import { ref } from 'vue'
  
  const props = defineProps({
    items: {
      type: Array,
      default: () => []
    },
    sellerGroups: {
      type: Array,
      default: () => []
    },
    isDirectBuy: {
      type: Boolean,
      default: false
    },
    directBuyQuantity: {
      type: Number,
      default: 1
    },
    directBuyProduct: {
      type: Object,
      default: null
    }
  })
  
  const handleImageError = (event) => {
    event.target.src = 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/default-product.jpg'
  }
  </script>

<style scoped>
.card {
  background: var(--bg-card);
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
  padding: 25px;
  animation: fadeIn 0.5s ease;
}
.direct-buy-tag {
  font-size: 12px;
  color: #27ba9b;
  margin-left: 10px;
  background: #f0f9f7;
  padding: 2px 8px;
  border-radius: 4px;
}

.direct-buy-info .item-quantity-info {
  font-size: 14px;
  color: #666;
  margin: 5px 0;
}
.card-title {
  font-size: 18px;
  font-weight: 600;
  margin-bottom: 20px;
  color: var(--text-primary);
  display: flex;
  align-items: center;
}

.card-title i {
  margin-right: 8px;
  color: #27ba9b;
}

.seller-groups {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.seller-group {
  border: 1px solid var(--bd-card);
  border-radius: 8px;
  overflow: hidden;
}

.seller-header {
  background: var(--bg-third);
  padding: 12px 15px;
  font-weight: 600;
  color: var(--text-primary);
  display: flex;
  align-items: center;
}

.seller-header i {
  margin-right: 8px;
  color: #27ba9b;
}

.order-item {
  display: flex;
  padding: 15px;
  border-bottom: 1px solid var(--bd-card);
  align-items: center;
}

.order-item:last-child {
  border-bottom: none;
}

.item-img {
  width: 60px;
  height: 60px;
  border-radius: 6px;
  overflow: hidden;
  margin-right: 15px;
  flex-shrink: 0;
}

.item-img img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.item-info {
  flex: 1;
  min-width: 0;
}

.item-name {
  font-weight: 600;
  margin-bottom: 5px;
  color: var(--text-secondary);
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.item-price {
  color: #e60012;
  font-weight: 600;
}

.item-quantity {
  color: #666;
  font-weight: 500;
  margin-left: 15px;
}

.seller-subtotal {
  text-align: right;
  padding: 12px 15px;
  background: var(--bg-third);
  font-weight: 600;
  color: var(--text-primary);
}

.empty-cart {
  text-align: center;
  padding: 40px 20px;
  color: #999;
}

.empty-cart i {
  font-size: 48px;
  margin-bottom: 15px;
  color: #ccc;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}
</style>