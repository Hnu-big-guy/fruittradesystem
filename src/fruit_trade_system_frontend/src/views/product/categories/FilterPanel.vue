<template>
  <div class="filter-panel">
    <div class="filter-title">
      <i class="fas fa-filter"></i>
      筛选条件
    </div>

    <div class="filter-columns">
      <!-- 第一列 -->
      <div class="filter-column">
        <div class="filter-group">
          <h3>水果类型</h3>
          <select v-model="localFilters.fruitType">
            <option value="">全部类型</option>
            <option v-for="category in categories" :key="category.id" :value="category.name">
              {{ category.name }}
            </option>
          </select>
        </div>

      </div>
    </div>

    <div class="filter-buttons">
      <button class="apply-btn" @click="applyFilters">应用筛选</button>
      <button class="reset-btn" @click="resetFilters">重置</button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch, onMounted } from 'vue'
import { fruitApi } from '@/apis/fruit'
import type { Category } from '@/types/fruitType'

const props = defineProps({
  filters: {
    type: Object,
    required: true
  }
})

const emit = defineEmits(['apply-filters', 'reset-filters'])

// 创建本地副本以进行编辑
const localFilters = ref({ ...props.filters })

// 分类数据
const categories = ref<Category[]>([])

// 监听父组件filters的变化
watch(() => props.filters, (newFilters) => {
  localFilters.value = { ...newFilters }
}, { deep: true })

// 应用筛选
const applyFilters = () => {
  emit('apply-filters', localFilters.value)
}

// 重置筛选
const resetFilters = () => {
  localFilters.value = {
    fruitType: '',
    minPrice: '',
    maxPrice: '',
    sweetness: '',
    ratings: [],
    origin: ''
  }
  emit('reset-filters')
}

// 获取分类数据
const fetchCategories = async () => {
  try {
    console.log('开始获取分类数据...')
    const response = await fruitApi.getCategories()
    console.log('获取到的分类数据:', response)
    
    // 检查响应数据结构
    if (response && response.data) {
      categories.value = Array.isArray(response.data) ? response.data : []
    } else if (Array.isArray(response)) {
      categories.value = response
    } else {
      categories.value = []
    }
    
    console.log('处理后的分类数据:', categories.value)
  } catch (error) {
    console.error('获取分类数据失败:', error)
    categories.value = []
  }
}

// 组件挂载时获取分类数据
onMounted(() => {
  fetchCategories()
})
</script>

<style scoped>
.filter-panel {
  width: 70%;
  background-color: var(--bg-card);
  padding: 20px;
  box-shadow: 15px 15px 2px rgba(0, 0, 0, 0.6);
  height: fit-content;
  margin: 0 auto;
}

.filter-title {
  font-size: 1.2rem;
  font-weight: bold;
  margin-bottom: 20px;
  color: var(--text-primary);
  display: flex;
  align-items: center;
  gap: 10px;
}

.filter-title i {
  color: #27ba9b;
}

/* 两列布局容器 */
.filter-columns {
  display: grid;
  grid-template-columns: 1fr 1fr 1fr;
  gap: 25px;
}

.filter-column {
  display: flex;
  flex-direction: column;
  gap: 25px;
}

.filter-group {
  margin-bottom: 0; /* 移除之前的底部间距，现在由gap控制 */
}

.filter-group h3 {
  font-size: 1rem;
  margin-bottom: 12px;
  color: #555;
  font-weight: 600;
}

select {
  width: 100%;
  padding: 10px 15px;
  border: 1px solid var(--bd-card);
  background-color: var(--bg-third);
  font-size: 0.95rem;
  color: var(--text-primary);
  cursor: pointer;
  transition: all 0.3s ease;
}
select:focus {
  outline: none;
  border-color: #27ba9b;
  box-shadow: 0 0 0 2px rgba(39, 186, 155, 0.2);
}
.price-inputs input:focus{
  outline: 1px solid #27ba9b;
  box-shadow: 0 0 0 2px rgba(39, 186, 155, 0.2);

}

.price-inputs {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.price-inputs input {
  width: 100%;
  padding: 10px;
  border: 1px solid var(--bd-card);
  font-size: 0.95rem;
}

.price-inputs span {
  color: #777;
  text-align: center;
  margin: 9px 0;
}

.rating-options {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.rating-option {
  display: flex;
  align-items: center;
  gap: 10px;
  cursor: pointer;
}

.rating-option input {
  width: 18px;
  height: 18px;
  accent-color: #27ba9b;
}

.rating-option .desc {
  color: var(--text-primary);
}

.stars {
  color: #ffb300;
  font-size: 0.9rem;
}

.filter-buttons {
  display: flex;
  gap: 10px;
  margin-top: 25px;
}

.apply-btn {
  flex: 1;
  background-color: #27ba9b;
  color: white;
  border: none;
  padding: 12px;
  font-weight: 500;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.apply-btn:hover {
  background-color: #219a80;
}

.reset-btn {
  flex: 1;
  background-color: white;
  color: #27ba9b;
  border: 1px solid #27ba9b;
  padding: 12px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
}

.reset-btn:hover {
  background-color: #f0f9f7;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .filter-panel {
    width: 100%;
  }
  
  .filter-columns {
    grid-template-columns: 1fr; /* 在移动设备上恢复单列布局 */
    gap: 20px;
  }
}
</style>