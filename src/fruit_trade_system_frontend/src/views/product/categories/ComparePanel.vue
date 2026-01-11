<template>
  <div class="compare-panel">
    <h3>对比商品 ({{ compareItems.length }}/5)</h3>
    <div class="compare-list">
      <div 
        v-for="item in compareItems" 
        :key="item.id"
        class="compare-item"
      >
        <div class="compare-item-img">
          <img :src="item.image" :alt="item.name">
        </div>
        <div class="compare-item-info">
          <div class="compare-item-name">{{ item.name }}</div>
          <div class="compare-item-price">￥{{ item.price }}</div>
        </div>
        <div class="remove-compare" @click="removeCompare(item.id)">
          <i class="fas fa-times"></i>
        </div>
      </div>
    </div>
    <div class="compare-actions">
      <button class="compare-btn-main" @click="startCompare">开始对比</button>
      <button class="clear-compare" @click="clearCompare">清空</button>
    </div>
  </div>
</template>

<script setup>
const props = defineProps({
  compareItems: {
    type: Array,
    required: true
  }
})

const emit = defineEmits(['remove-compare', 'clear-compare', 'start-compare'])

// 移除对比商品
const removeCompare = (productId) => {
  emit('remove-compare', productId)
}

// 清空对比
const clearCompare = () => {
  emit('clear-compare')
}

// 开始对比
const startCompare = () => {
  emit('start-compare')
}
</script>

<style scoped>
.compare-panel {
  position: fixed;
  bottom: 20px;
  right: 20px;
  background-color: var(--bg-third);
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
  padding: 20px;
  width: 350px;
  z-index: 1000;
  max-height: 400px;
  overflow-y: auto;
}

.compare-panel h3 {
  margin-bottom: 15px;
  color: var(--text-primary);
  font-size: 1.2rem;
}

.compare-list {
  margin-bottom: 15px;
}

.compare-item {
  display: flex;
  align-items: center;
  padding: 10px;
  border-bottom: 1px solid #f0f0f0;
}

.compare-item:last-child {
  border-bottom: none;
}

.compare-item-img {
  width: 40px;
  height: 40px;
  border-radius: 6px;
  overflow: hidden;
  margin-right: 10px;
}

.compare-item-img img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.compare-item-info {
  flex: 1;
}

.compare-item-name {
  font-weight: 500;
  margin-bottom: 4px;
  color: var(--text-secondary);
}

.compare-item-price {
  color: #e74c3c;
  font-weight: bold;
}

.remove-compare {
  color: #999;
  cursor: pointer;
  padding: 5px;
}

.remove-compare:hover {
  color: #e74c3c;
}

.compare-actions {
  display: flex;
  gap: 10px;
}

.compare-btn-main {
  flex: 1;
  background-color: #27ba9b;
  color: white;
  border: none;
  padding: 10px;
  border-radius: 6px;
  font-weight: 500;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.compare-btn-main:hover {
  background-color: #219a80;
}

.clear-compare {
  background-color: #f0f0f0;
  color: #666;
  border: none;
  padding: 10px;
  border-radius: 6px;
  font-weight: 500;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.clear-compare:hover {
  background-color: #e0e0e0;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .compare-panel {
    width: calc(100% - 40px);
    left: 20px;
    right: 20px;
  }
}
</style>