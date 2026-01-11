<template>
  <div class="mobile-filter-panel">
    <!-- 筛选头部 -->
    <div class="filter-header">
      <div class="header-left">
        <el-button 
          type="text" 
          @click="handleClose"
          class="close-btn"
        >
          <el-icon><Close /></el-icon>
        </el-button>
        <span class="title">筛选</span>
      </div>
      <div class="header-right">
        <el-button 
          type="text" 
          @click="handleReset"
          class="reset-btn"
        >
          重置
        </el-button>
      </div>
    </div>

    <!-- 筛选内容区域 -->
    <div class="filter-content">
      <!-- 水果类型筛选 -->
      <div class="filter-section" v-if="categories.length > 0">
        <h3 class="section-title">水果类型</h3>
        <div class="filter-options">
          <div 
            class="option-item"
            :class="{ 'selected': localFilters.fruitType === '' }"
            @click="updateFilter('fruitType', '')"
          >
            全部类型
          </div>
          <div 
            v-for="category in categories" 
            :key="category.id"
            class="option-item"
            :class="{ 'selected': localFilters.fruitType === category.name }"
            @click="updateFilter('fruitType', category.name)"
          >
            {{ category.name }}
          </div>
        </div>
      </div>

      <!-- 产地筛选 -->
      <div class="filter-section">
        <h3 class="section-title">产地</h3>
        <div class="filter-options">
          <div 
            class="option-item"
            :class="{ 'selected': localFilters.origin === '' }"
            @click="updateFilter('origin', '')"
          >
            全部产地
          </div>
          <div 
            class="option-item"
            :class="{ 'selected': localFilters.origin === 'domestic' }"
            @click="updateFilter('origin', 'domestic')"
          >
            国内
          </div>
          <div 
            class="option-item"
            :class="{ 'selected': localFilters.origin === 'imported' }"
            @click="updateFilter('origin', 'imported')"
          >
            进口
          </div>
        </div>
      </div>

      <!-- 价格区间筛选 -->
      <div class="filter-section">
        <h3 class="section-title">价格区间</h3>
        <div class="price-range">
          <el-input
            v-model="localFilters.minPrice"
            placeholder="最低价 (元)"
            class="price-input"
            type="number"
            min="0"
            @input="handlePriceInput('minPrice', $event)"
          >
            <template #prepend>¥</template>
          </el-input>
          <span class="price-separator">至</span>
          <el-input
            v-model="localFilters.maxPrice"
            placeholder="最高价 (元)"
            class="price-input"
            type="number"
            min="0"
            @input="handlePriceInput('maxPrice', $event)"
          >
            <template #prepend>¥</template>
          </el-input>
        </div>
      </div>

      <!-- 甜度筛选 -->
      <div class="filter-section">
        <h3 class="section-title">甜度</h3>
        <div class="filter-options">
          <div 
            class="option-item"
            :class="{ 'selected': localFilters.sweetness === '' }"
            @click="updateFilter('sweetness', '')"
          >
            不限甜度
          </div>
          <div 
            class="option-item"
            :class="{ 'selected': localFilters.sweetness === 'low' }"
            @click="updateFilter('sweetness', 'low')"
          >
            低甜度
          </div>
          <div 
            class="option-item"
            :class="{ 'selected': localFilters.sweetness === 'medium' }"
            @click="updateFilter('sweetness', 'medium')"
          >
            中等甜度
          </div>
          <div 
            class="option-item"
            :class="{ 'selected': localFilters.sweetness === 'high' }"
            @click="updateFilter('sweetness', 'high')"
          >
            高甜度
          </div>
        </div>
      </div>
    </div>

    <!-- 底部操作按钮 -->
    <div class="filter-footer">
      <el-button 
        type="primary" 
        class="apply-btn"
        @click="handleApply"
        :disabled="!hasChanges"
      >
        应用筛选 ({{ selectedCount }})
      </el-button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, watch, onMounted } from 'vue'
import { Close } from '@element-plus/icons-vue'
import { fruitApi } from '@/apis/fruit'
import type { Category } from '@/types/fruitType'

// 定义Props和Emits
interface FilterOptions {
  fruitType: string;
  minPrice: string;
  maxPrice: string;
  sweetness: string;
  ratings: string[];
  origin: string;
}

const props = defineProps<{
  filters: FilterOptions
}>()

const emit = defineEmits<{
  'update:filters': [filters: FilterOptions]
  'close': []
  'reset': []
  'apply': [filters: FilterOptions]
}>()

// 分类数据
const categories = ref<Category[]>([])

// 本地筛选数据
const localFilters = reactive<FilterOptions>({
  fruitType: '',
  minPrice: '',
  maxPrice: '',
  sweetness: '',
  ratings: [],
  origin: ''
})

// 初始化本地数据
watch(() => props.filters, (newFilters) => {
  Object.assign(localFilters, newFilters)
}, { immediate: true, deep: true })

// 计算已选条件数量
const selectedCount = computed(() => {
  let count = 0
  if (localFilters.fruitType) count++
  if (localFilters.origin) count++
  if (localFilters.sweetness) count++
  if (localFilters.minPrice || localFilters.maxPrice) count++
  if (localFilters.ratings.length > 0) count++
  return count
})

// 检查是否有变化
const hasChanges = computed(() => {
  const originalFilters = props.filters
  return (
    localFilters.fruitType !== originalFilters.fruitType ||
    localFilters.minPrice !== originalFilters.minPrice ||
    localFilters.maxPrice !== originalFilters.maxPrice ||
    localFilters.sweetness !== originalFilters.sweetness ||
    JSON.stringify(localFilters.ratings) !== JSON.stringify(originalFilters.ratings) ||
    localFilters.origin !== originalFilters.origin
  )
})

// 更新筛选字段
const updateFilter = (key: keyof FilterOptions, value: any) => {
  if (key === 'ratings') {
    // ratings 需要特殊处理
    localFilters[key] = value
  } else {
    // 其他字段直接赋值
    localFilters[key] = value
  }
}

// 切换评分选择
const toggleRating = (rating: string) => {
  const index = localFilters.ratings.indexOf(rating)
  if (index === -1) {
    localFilters.ratings.push(rating)
  } else {
    localFilters.ratings.splice(index, 1)
  }
}

// 处理价格输入
const handlePriceInput = (key: 'minPrice' | 'maxPrice', event: Event) => {
  const value = (event.target as HTMLInputElement).value
  localFilters[key] = value
}

// 关闭筛选面板
const handleClose = () => {
  // 恢复原始筛选条件
  Object.assign(localFilters, props.filters)
  emit('close')
}

// 重置筛选
const handleReset = () => {
  localFilters.fruitType = ''
  localFilters.minPrice = ''
  localFilters.maxPrice = ''
  localFilters.sweetness = ''
  localFilters.ratings = []
  localFilters.origin = ''
  
  emit('reset')
}

// 应用筛选
const handleApply = () => {
  emit('apply', { ...localFilters })
  emit('close')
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
.mobile-filter-panel {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: #fff;
  z-index: 1000;
  display: flex;
  flex-direction: column;
}

/* 头部样式 */
.filter-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 16px;
  border-bottom: 1px solid #eee;
  background: #fff;
  flex-shrink: 0;
}

.header-left {
  display: flex;
  align-items: center;
  gap: 12px;
}

.close-btn {
  padding: 0;
  width: 24px;
  height: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.close-btn .el-icon {
  font-size: 20px;
  color: #666;
}

.title {
  font-size: 16px;
  font-weight: 600;
  color: #333;
}

.header-right {
  display: flex;
  align-items: center;
}

.reset-btn {
  padding: 6px 12px;
  font-size: 14px;
  color: #666;
}

.reset-btn:hover {
  color: #27ba9b;
}

/* 内容区域样式 */
.filter-content {
  flex: 1;
  overflow-y: auto;
  padding: 16px;
  padding-bottom: 80px; /* 为底部按钮留出空间 */
}

.filter-section {
  margin-bottom: 24px;
}

.section-title {
  font-size: 14px;
  font-weight: 600;
  color: #333;
  margin-bottom: 12px;
}

.filter-options {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.option-item {
  padding: 8px 12px;
  background: #f5f5f5;
  border-radius: 6px;
  font-size: 13px;
  color: #666;
  cursor: pointer;
  transition: all 0.3s;
  border: 1px solid transparent;
  user-select: none;
}

.option-item:hover {
  background: #e8f4f1;
  color: #27ba9b;
}

.option-item.selected {
  background: #27ba9b;
  color: #fff;
  border-color: #27ba9b;
}

/* 价格区间样式 */
.price-range {
  display: flex;
  align-items: center;
  gap: 10px;
}

.price-input {
  flex: 1;
}

.price-separator {
  color: #999;
  font-size: 14px;
  padding: 0 4px;
  min-width: 20px;
  text-align: center;
}

:deep(.price-input .el-input-group__prepend) {
  background: #f5f5f5;
  border-right: none;
  color: #666;
  padding: 0 8px;
}

/* 评分选项样式 */
.rating-options {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.rating-option {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 10px 12px;
  background: #f9f9f9;
  border-radius: 6px;
  border: 1px solid #eee;
  cursor: pointer;
  transition: all 0.3s;
  user-select: none;
}

.rating-option:hover {
  background: #f0f9f7;
  border-color: #cce8e1;
}

.rating-option.selected {
  background: #e8f4f1;
  border-color: #27ba9b;
}

.rating-option .stars {
  color: #ffb300;
  font-size: 14px;
  font-weight: bold;
  min-width: 70px;
}

.rating-option .desc {
  font-size: 13px;
  color: #666;
}

.rating-option.selected .desc {
  color: #27ba9b;
  font-weight: 500;
}

/* 底部按钮样式 */
.filter-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  padding: 12px 16px;
  background: #fff;
  border-top: 1px solid #eee;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.1);
  z-index: 1001;
}

.apply-btn {
  width: 100%;
  height: 44px;
  font-size: 16px;
  font-weight: 600;
  border-radius: 8px;
  background: #27ba9b;
  border: none;
  transition: all 0.3s;
}

.apply-btn:hover:not(:disabled) {
  background: #1e9e85;
  transform: translateY(-1px);
}

.apply-btn:disabled {
  background: #ccc;
  color: #999;
  cursor: not-allowed;
  transform: none;
}

/* 滚动条样式 */
.filter-content::-webkit-scrollbar {
  width: 4px;
}

.filter-content::-webkit-scrollbar-track {
  background: #f1f1f1;
}

.filter-content::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 2px;
}

.filter-content::-webkit-scrollbar-thumb:hover {
  background: #a8a8a8;
}

/* 响应式调整 */
@media (max-width: 320px) {
  .filter-header,
  .filter-content,
  .filter-footer {
    padding-left: 12px;
    padding-right: 12px;
  }
  
  .filter-options {
    gap: 8px;
  }
  
  .option-item {
    padding: 6px 10px;
    font-size: 12px;
  }
  
  .rating-option {
    padding: 8px 10px;
    gap: 10px;
  }
  
  .rating-option .stars {
    font-size: 12px;
    min-width: 60px;
  }
  
  .rating-option .desc {
    font-size: 12px;
  }
}
</style>