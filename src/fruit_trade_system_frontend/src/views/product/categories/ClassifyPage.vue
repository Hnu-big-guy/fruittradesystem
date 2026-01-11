<template>
  <div class="classify-page">
    <!-- 固定头部（返回按钮+标题） -->
    <div class="fixed-header mobile-only" v-if="!showMobileFilterPanel">
      <div class="header-content">
        <el-button 
          type="text" 
          class="back-btn"
          @click="goBack"
        >
          <el-icon><ArrowLeft /></el-icon>
        </el-button>
        <div class="header-title">
          <span>分类筛选</span>
        </div>
        <el-button 
          type="text" 
          class="filter-btn"
          @click="openMobileFilter"
        >
          <el-icon><Filter /></el-icon>
        </el-button>
      </div>
      
      <!-- 已选条件标签 -->
      <div class="selected-filters-tags" v-if="hasSelectedFilters">
        <div class="tags-container">
          <el-tag 
            v-if="filters.fruitType" 
            size="small" 
            closable
            @close="clearFilter('fruitType')"
          >
            类型: {{ getFruitTypeText(filters.fruitType) }}
          </el-tag>
          
          <el-tag 
            v-if="filters.origin" 
            size="small" 
            closable
            @close="clearFilter('origin')"
          >
            产地: {{ getOriginText(filters.origin) }}
          </el-tag>
          
          <el-tag 
            v-if="filters.ratings.length > 0" 
            size="small" 
            closable
            @close="clearFilter('ratings')"
          >
            评分: {{ filters.ratings.join(',') }}分以上
          </el-tag>
          
          <el-tag 
            v-if="filters.sweetness" 
            size="small" 
            closable
            @close="clearFilter('sweetness')"
          >
            甜度: {{ getSweetnessText(filters.sweetness) }}
          </el-tag>
          
          <el-tag 
            v-if="hasPriceFilter" 
            size="small" 
            closable
            @close="clearFilter('price')"
          >
            价格: {{ formatPriceRange() }}
          </el-tag>
        </div>
      </div>
    </div>
    
    <div class="container">
      <!-- PC端品牌头部 -->
      <BrandHeader class="pc-only" />
      
      <div class="content-wrapper">
        <div class="bgimage pc-only">
          <img src="https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4ecf4d53-702f-4ba4-8b30-164ef8d2770e.png" alt="">
        </div>
        
        <!-- PC端筛选面板 -->
        <div class="filter pc-only">
          <FilterPanel 
            :filters="filters"
            @apply-filters="applyFilters"
            @reset-filters="resetFilters"
          />
        </div>
      </div>
      
      <!-- 商品面板 -->
      <ProductsPanel 
        :products="filteredProducts"
        :sort-option="sortOption"
        :compare-items="compareItems"
        @update-sort="updateSort"
        @toggle-evaluate="toggleCompare"
      />
      <!-- 分页组件 -->
      <div class="pagination-container" v-if="total > 0">
        <el-pagination
          v-model:current-page="currentPage"
          v-model:page-size="pageSize"
          :page-sizes="[10, 20, 30, 50]"
          :small="true"
          :background="true"
          layout="total, sizes, prev, pager, next, jumper"
          :total="total"
          @size-change="handleSizeChange"
          @current-change="handleCurrentChange"
        />
      </div>
      <!-- 对比面板 -->
      <ComparePanel 
        v-if="compareItems.length > 0"
        :compare-items="compareItems"
        @remove-compare="removeCompare"
        @clear-compare="clearCompare"
        @start-compare="startCompare"
      />
      
      <!-- 对比结果模态框 -->
      <CompareModal 
        v-if="showCompareModal"
        :compare-items="compareItems"
        :ai-result="aiAssessmentResult"
        @close-modal="showCompareModal = false"
      />
      
      <!-- 移动端筛选面板 -->
      <MobileFilterPanel 
        v-if="showMobileFilterPanel"
        :filters="filters"
        @close="closeMobileFilter"
        @reset="resetFilters"
        @apply="applyFilters"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ArrowLeft, Filter } from '@element-plus/icons-vue'
import BrandHeader from './BrandHeader.vue'
import FilterPanel from './FilterPanel.vue'
import ProductsPanel from './ProductsPanel.vue'
import ComparePanel from './ComparePanel.vue'
import CompareModal from './CompareModal.vue'
import MobileFilterPanel from './MobileFilterPanel.vue'
import { fruitApi } from '@/apis/fruit'
import type { FruitDetail, Params } from '@/types/fruitType'

const router = useRouter()

// 筛选条件类型接口
interface FilterOptions {
  fruitType: string;
  minPrice: string;
  maxPrice: string;
  sweetness: string;
  ratings: string[];
  origin: string;
}

// 筛选条件
const filters = reactive<FilterOptions>({
  fruitType: '',
  minPrice: '',
  maxPrice: '',
  sweetness: '',
  ratings: [],
  origin: ''
})

// 排序选项
const sortOption = ref('default')

// 商品数据
const products = ref<FruitDetail[]>([])
const loading = ref(false)
const total = ref(0)
const currentPage = ref(1)
const pageSize = ref(10)

// 移动端筛选面板显示状态
const showMobileFilterPanel = ref(false)

// 对比商品类型接口
interface CompareItem {
  id: number;
  name: string;
  price: number;
  image: string;
  rating?: number;
  type?: string;
  sweetness?: string;
  origin?: string;
  // 智能比对得分
  bestValueScore?: number;
  qualityScore?: number;
  hotScore?: number;
  potentialScore?: number;
  unitValueScore?: number;
  comprehensiveScore?: number;
  score?: number;
}

// 对比商品
const compareItems = ref<CompareItem[]>([])

// 是否显示对比模态框
const showCompareModal = ref(false)

// AI分析结果类型接口
interface AIAnalysisResult {
  summary: string;
  valueAnalysis?: { id: number; name: string; valueScore: number }[];
  priceRange?: string;
  averageRating?: string;
  bestValue?: string;
}

// AI评估结果
const aiAssessmentResult = ref('')

// 计算属性
const hasSelectedFilters = computed(() => {
  return !!filters.fruitType || !!filters.origin || 
         filters.ratings.length > 0 || !!filters.sweetness ||
         filters.minPrice || filters.maxPrice
})

const hasPriceFilter = computed(() => {
  return !!filters.minPrice || !!filters.maxPrice
})

// 辅助函数
const getFruitTypeText = (type: string): string => {
  const typeMap: Record<string, string> = {
    'berry': '浆果类',
    'citrus': '柑橘类',
    'tropical': '热带水果',
    'stone': '核果类',
    'melon': '瓜类',
    'apple': '苹果',
    'pear': '梨',
    'grape': '葡萄',
    'banana': '香蕉'
  }
  return typeMap[type] || type
}

const getOriginText = (origin: string): string => {
  const originMap: Record<string, string> = {
    'domestic': '国内',
    'imported': '进口',
    'china': '中国',
    'usa': '美国',
    'japan': '日本',
    'thailand': '泰国'
  }
  return originMap[origin] || origin
}

const getSweetnessText = (sweetness: string): string => {
  const sweetnessMap: Record<string, string> = {
    'low': '低甜度',
    'medium': '中等甜度',
    'high': '高甜度'
  }
  return sweetnessMap[sweetness] || sweetness
}

const formatPriceRange = (): string => {
  if (filters.minPrice && filters.maxPrice) {
    return `${filters.minPrice}-${filters.maxPrice}元`
  } else if (filters.minPrice) {
    return `${filters.minPrice}元以上`
  } else if (filters.maxPrice) {
    return `${filters.maxPrice}元以下`
  }
  return ''
}

// 返回上一页
const goBack = () => {
  if (window.history.length > 1) {
    router.go(-1)
  } else {
    router.push('/home')
  }
}

// 打开移动端筛选面板
const openMobileFilter = () => {
  showMobileFilterPanel.value = true
  document.body.style.overflow = 'hidden' // 防止背景滚动
}

// 关闭移动端筛选面板
const closeMobileFilter = () => {
  showMobileFilterPanel.value = false
  document.body.style.overflow = '' // 恢复滚动
}

// 清除特定筛选条件
const clearFilter = (filterKey: keyof FilterOptions | 'price') => {
  if (filterKey === 'price') {
    filters.minPrice = ''
    filters.maxPrice = ''
  } else if (filterKey === 'ratings') {
    filters[filterKey] = [] as any
  } else {
    filters[filterKey] = '' as any
  }
  
  // 重新应用筛选
  applyFilters(filters)
}

// 应用筛选
const applyFilters = (newFilters: FilterOptions) => {
  // 更新筛选条件
  Object.assign(filters, newFilters)
  console.log('应用筛选条件:', filters)
  
  // 如果是移动端，应用筛选后关闭面板
  closeMobileFilter()
  
  // 筛选后重置到第一页
  currentPage.value = 1
  fetchProducts(1)
}

// 重置筛选
const resetFilters = () => {
  Object.assign(filters, {
    fruitType: '',
    minPrice: '',
    maxPrice: '',
    sweetness: '',
    ratings: [],
    origin: ''
  })
  
  closeMobileFilter()
  
  // 重置后重置到第一页
  currentPage.value = 1
  fetchProducts(1)
}

// 分页事件处理方法
const handleSizeChange = (newSize: number) => {
  pageSize.value = newSize
  currentPage.value = 1  // 切换每页条数时回到第一页
  fetchProducts(1)
}

const handleCurrentChange = (newPage: number) => {
  currentPage.value = newPage
  fetchProducts(newPage)
}

// 更新排序
const updateSort = (option: string) => {
  sortOption.value = option
}

// 切换对比状态
const toggleCompare = (productId: number) => {
  const product = products.value.find(p => p.id === productId)
  const existingIndex = compareItems.value.findIndex(item => item.id === productId)
  
  if (existingIndex !== -1) {
    // 如果已选择，则移除
    compareItems.value.splice(existingIndex, 1)
  } else if (product) {
    // 如果未选择，检查是否已达到最大数量
    if (compareItems.value.length >= 5) {
      alert('最多只能选择5个商品进行对比')
      return
    }
    
    // 添加商品到对比列表
    compareItems.value.push({
      id: product.id,
      name: product.name,
      price: product.price,
      image: product.mainImage,
      rating: product.rating,
      type: product.type,
      sweetness: product.sweetness,
      origin: product.origin
    })
  }
}

// 从对比中移除商品
const removeCompare = (productId: number) => {
  const index = compareItems.value.findIndex(item => item.id === productId)
  if (index !== -1) {
    compareItems.value.splice(index, 1)
  }
}

// 清空对比
const clearCompare = () => {
  compareItems.value = []
}

// 开始对比
const startCompare = async () => {
  if (compareItems.value.length < 2) {
    alert('请至少选择2个商品进行对比')
    return
  }

  try {
    // 调用后端接口获取每个商品的智能比对得分
    const itemsWithScores = await Promise.all(
      compareItems.value.map(async (item) => {
        try {
          const response = await fruitApi.getSmartComparisonScores(item.id)
          return {
            ...item,
            ...response.data
          }
        } catch (error) {
          console.error(`获取商品 ${item.id} 的智能比对得分失败:`, error)
          // 如果智能比对得分接口失败，尝试获取普通得分
          try {
            const response = await fruitApi.getFruitScore(item.id)
            return {
              ...item,
              score: response
            }
          } catch (error2) {
            console.error(`获取商品 ${item.id} 的得分失败:`, error2)
            return item // 如果所有接口都失败，返回原商品数据
          }
        }
      })
    )
    
    // 更新对比商品列表，包含得分
    compareItems.value = itemsWithScores
    
    // 调用模拟AI评估
    const result: AIAnalysisResult = await simulateAIComparison(compareItems.value)
    
    // 更新AI评估结果
    aiAssessmentResult.value = result.summary
    
    // 显示对比模态框
    showCompareModal.value = true
    
    console.log('AI评估完成:', result)
  } catch (error) {
    console.error('AI评估失败:', error)
    alert('评估失败，请稍后重试')
  }
}

// 模拟AI评估函数
const simulateAIComparison = (items: CompareItem[]): Promise<AIAnalysisResult> => {
  console.log('开始AI评估，商品数量:', items.length)
  return Promise.resolve(performAnalysis(items))
}

// 执行分析逻辑
const performAnalysis = (items: CompareItem[]): AIAnalysisResult => {
  if (items.length < 2) {
    return {
      summary: '请至少选择2个商品进行对比分析'
    }
  }

  // 价格分析
  const prices = items.map(item => item.price)
  const avgPrice = prices.reduce((a, b) => a + b, 0) / prices.length
  const minPrice = Math.min(...prices)
  const maxPrice = Math.max(...prices)
  
  // 评分分析
  const ratings = items.map(item => item.rating).filter((rating): rating is number => rating !== undefined)
  const avgRating = ratings.length > 0 ? ratings.reduce((a, b) => a + b, 0) / ratings.length : 0
  
  // 计算各类型得分
  const itemsWithCalculatedScores = items.map(item => {
    // 计算智能比对得分（如果后端未提供）
    const calculated = {
      ...item,
      // 综合得分 = (评分 * 0.4 + 销量权重 * 0.3 + 关注度权重 * 0.3) - 价格影响
      comprehensiveScore: item.comprehensiveScore || ((item.rating || 0) * 20) - (item.price / 10),
      // 性价比指数 = (综合得分 / 价格) * 100
      bestValueScore: item.bestValueScore || ((item.comprehensiveScore || ((item.rating || 0) * 20)) / (item.price + 0.01)) * 10,
      // 品质得分 = 评分 * 0.5 + 关注度 * 0.3 + 浏览量 * 0.2
      qualityScore: item.qualityScore || (item.rating || 0) * 20,
      // 热度指数 = 销量 * 0.6 + 浏览量 * 0.4
      hotScore: item.hotScore || (item.rating || 0) * 20,
      // 潜力指数 = 关注度 * 评分
      potentialScore: item.potentialScore || (item.rating || 0) * 10,
      // 单位价值得分 = 综合得分 / 价格
      unitValueScore: item.unitValueScore || ((item.comprehensiveScore || ((item.rating || 0) * 20)) / (item.price + 0.01))
    }
    return calculated
  })
  
  // 智能比对分析 - 基于6种购买需求类型
  // 1. 极致性价比追求者（性价比指数最高的商品）
  const bestValueItems = [...itemsWithCalculatedScores].sort((a, b) => (b.bestValueScore || 0) - (a.bestValueScore || 0))
  const bestValueItem = bestValueItems[0]
  
  // 2. 品质/口碑至上者（品质得分最高的商品）
  const qualityItems = [...itemsWithCalculatedScores].sort((a, b) => (b.qualityScore || 0) - (a.qualityScore || 0))
  const qualityItem = qualityItems[0]
  
  // 3. 预算有限型买家（价格在平均价格1.5倍以内的综合得分最高商品）
  const budgetItems = [...itemsWithCalculatedScores].filter(item => {
    const budgetMax = avgPrice * 1.5
    return item.price <= budgetMax
  }).sort((a, b) => (b.comprehensiveScore || 0) - (a.comprehensiveScore || 0))
  const budgetItem = budgetItems[0]
  
  // 4. 爆款跟风型买家（热度得分最高的商品）
  const hotItems = [...itemsWithCalculatedScores].sort((a, b) => (b.hotScore || 0) - (a.hotScore || 0))
  const hotItem = hotItems[0]
  
  // 5. 潜力新秀/趋势商品（潜力得分最高的商品）
  const potentialItems = [...itemsWithCalculatedScores].sort((a, b) => (b.potentialScore || 0) - (a.potentialScore || 0))
  const potentialItem = potentialItems[0]
  
  // 6. 精明比价者（单位价值得分最高的商品）
  const unitValueItems = [...itemsWithCalculatedScores].sort((a, b) => (b.unitValueScore || 0) - (a.unitValueScore || 0))
  const unitValueItem = unitValueItems[0]
  
  // 综合排名（综合得分最高的商品）
  const comprehensiveItems = [...itemsWithCalculatedScores].sort((a, b) => (b.comprehensiveScore || 0) - (a.comprehensiveScore || 0))
  
  // 生成评估报告
  let summary = `🍎 智能水果分析报告 🍎\n\n`
  summary += `📊 综合概览\n`
  summary += `• 分析商品数量: ${items.length} 个\n`
  summary += `• 价格区间: ¥${minPrice.toFixed(2)} - ¥${maxPrice.toFixed(2)}\n`
  summary += `• 平均价格: ¥${avgPrice.toFixed(2)}\n`
  summary += `• 平均评分: ${avgRating.toFixed(1)}/5.0\n\n`
  
  // 商品详情分析
  summary += `🔍 商品详情分析\n`
  itemsWithCalculatedScores.forEach(item => {
    summary += `• ${item.name}：¥${item.price.toFixed(2)}，评分${item.rating}/5`
    if (item.type) summary += `，类型：${getFruitTypeText(item.type)}`
    if (item.sweetness) summary += `，甜度：${getSweetnessText(item.sweetness)}`
    if (item.origin) summary += `，产地：${getOriginText(item.origin)}`
    
    // 添加智能比对得分
    summary += `\n  综合得分：${(item.comprehensiveScore || 0).toFixed(2)}，性价比：${(item.bestValueScore || 0).toFixed(2)}，`
    summary += `品质：${(item.qualityScore || 0).toFixed(2)}，热度：${(item.hotScore || 0).toFixed(2)}，`
    summary += `潜力：${(item.potentialScore || 0).toFixed(2)}，单位价值：${(item.unitValueScore || 0).toFixed(2)}`
    
    summary += "\n"
  })
  
  // 个性化购买建议 - 基于6种购买需求类型
  summary += `\n💡 个性化购买建议\n`
  
  if (bestValueItem) {
    summary += `1. 极致性价比之选：${bestValueItem.name}\n`
    summary += `   • 性价比得分：${bestValueItem.bestValueScore?.toFixed(2) || 'N/A'}\n`
    summary += `   • 价格：¥${bestValueItem.price.toFixed(2)}\n`
    summary += `   • 推荐理由：用最少的钱，买到综合表现最好的商品\n`
  }
  
  if (qualityItem) {
    summary += `2. 品质/口碑首选：${qualityItem.name}\n`
    summary += `   • 品质得分：${qualityItem.qualityScore?.toFixed(2) || 'N/A'}\n`
    summary += `   • 评分：${qualityItem.rating}/5\n`
    summary += `   • 推荐理由：品质得分最高，适合追求高品质的消费者\n`
  }
  
  if (budgetItem) {
    summary += `3. 预算有限之选：${budgetItem.name}\n`
    summary += `   • 价格：¥${budgetItem.price.toFixed(2)}\n`
    summary += `   • 综合得分：${budgetItem.comprehensiveScore?.toFixed(2) || budgetItem.score?.toFixed(2) || 'N/A'}\n`
    summary += `   • 推荐理由：在预算范围内，综合表现最佳\n`
  }
  
  if (hotItem) {
    summary += `4. 爆款跟风之选：${hotItem.name}\n`
    summary += `   • 热度得分：${hotItem.hotScore?.toFixed(2) || 'N/A'}\n`
    summary += `   • 推荐理由：销量或热度指数最高，大家都在买\n`
  }
  
  if (potentialItem) {
    summary += `5. 潜力新秀之选：${potentialItem.name}\n`
    summary += `   • 潜力得分：${potentialItem.potentialScore?.toFixed(2) || 'N/A'}\n`
    summary += `   • 推荐理由：即将火的商品，适合追求新鲜感的消费者\n`
  }
  
  if (unitValueItem) {
    summary += `6. 精明比价之选：${unitValueItem.name}\n`
    summary += `   • 单位价值得分：${unitValueItem.unitValueScore?.toFixed(2) || 'N/A'}\n`
    summary += `   • 推荐理由：在几个看上的商品里，性价比最高\n`
  }
  
  // 消费小贴士
  summary += `\n📝 消费小贴士\n`
  
  // 国内外商品对比
  const hasDomestic = items.some(item => item.origin === 'domestic')
  const hasImported = items.some(item => item.origin === 'imported')
  if (hasDomestic && hasImported) {
    summary += `• 对比中包含国内外商品，国内商品通常更新鲜，进口商品可能有独特风味\n`
  }
  
  // 甜度提示
  const hasHighSweetness = items.some(item => item.sweetness === 'high')
  const hasLowSweetness = items.some(item => item.sweetness === 'low')
  if (hasHighSweetness) {
    summary += `• 高甜度水果适合喜甜人群，但糖尿病患者需适量\n`
  }
  if (hasLowSweetness) {
    summary += `• 低甜度水果适合控糖人群和健康饮食者\n`
  }
  
  // 价格差异分析
  if (maxPrice > minPrice * 2) {
    summary += `• 对比商品价格差异较大，建议根据预算和需求选择合适的商品\n`
  }
  
  // 高分商品推荐
  const highRatedItems = items.filter(item => item.rating && item.rating >= 4.5)
  if (highRatedItems.length > 0) {
    const highRatedNames = highRatedItems.map(item => item.name).join('、')
    summary += `• 高分推荐：${highRatedNames}（评分均在4.5分以上）\n`
  }
  
  return {
    summary: summary,
    valueAnalysis: comprehensiveItems.map(item => ({
      id: item.id,
      name: item.name,
      valueScore: item.comprehensiveScore || item.score || 0
    })),
    priceRange: `¥${minPrice.toFixed(2)} - ¥${maxPrice.toFixed(2)}`,
    averageRating: avgRating.toFixed(1),
    bestValue: bestValueItem?.name || ''
  }
}

// 获取商品列表
  const fetchProducts = async (pageNum: number = 1) => {
    loading.value = true
    try {
      let response: any
      const params: Params = {
        pageNum: pageNum,
        pageSize: 10
      }
      
      // 根据筛选条件选择不同的API接口
      if (filters.fruitType) {
        // 如果类型筛选，也添加到参数中
        console.log('调用getFruitListPage接口，类型:', filters.fruitType)
        params.type = filters.fruitType
        response = await fruitApi.getFruitListPage(params)
      } else {
        // 没有选择分类，调用分页接口
        console.log('调用getFruitListPage接口')
        response = await fruitApi.getFruitListPage(params)
      }
      
      // 检查响应数据结构
      if (response && response.code === 1) {
        if (response.data) {
          products.value = response.data.list || []
          total.value = response.data.total || 0
          currentPage.value = response.data.pageNum || 1
          pageSize.value = response.data.pageSize || 10
          
          console.log('获取商品成功:', {
            currentPage: currentPage.value,
            pageSize: pageSize.value,
            total: total.value,
            productsCount: products.value.length
          })
        }
      } else {
        console.warn('获取商品列表失败:', response)
        products.value = []
        total.value = 0
      }
    } catch (error) {
      console.error('获取商品列表失败:', error)
      products.value = []
      total.value = 0
    } finally {
      loading.value = false
    }
  }

// 过滤后的商品
const filteredProducts = computed(() => {
  let result = [...products.value]
  
  // 应用前端筛选条件（价格、甜度、评分、产地）
  // 注意：这些筛选条件应该在后端处理，这里为了演示保留前端筛选
  if (filters.minPrice) {
    result = result.filter(product => product.price >= parseFloat(filters.minPrice))
  }
  
  if (filters.maxPrice) {
    result = result.filter(product => product.price <= parseFloat(filters.maxPrice))
  }
  
  if (filters.sweetness) {
    result = result.filter(product => product.sweetness === filters.sweetness)
  }
  
  if (filters.ratings.length > 0) {
    result = result.filter(product => {
      return filters.ratings.some(rating => (product.rating || 0) >= parseFloat(rating))
    })
  }
  
  if (filters.origin) {
    result = result.filter(product => product.origin === filters.origin)
  }
  
  // 应用排序
  if (sortOption.value === 'price-low') {
    result.sort((a: FruitDetail, b: FruitDetail) => a.price - b.price)
  } else if (sortOption.value === 'price-high') {
    result.sort((a: FruitDetail, b: FruitDetail) => b.price - a.price)
  } else if (sortOption.value === 'rating') {
    result.sort((a: FruitDetail, b: FruitDetail) => (b.rating || 0) - (a.rating || 0))
  } else if (sortOption.value === 'sales') {
    // 销量排序需要后端支持，这里先按ID排序
    result.sort((a: FruitDetail, b: FruitDetail) => b.id - a.id)
  }
  
  return result
})

onMounted(() => {
  console.log('分类页面已加载')
  fetchProducts() // 页面加载时获取商品列表
})

// 监听窗口变化，确保移动端筛选面板正确关闭
window.addEventListener('resize', () => {
  if (window.innerWidth > 768 && showMobileFilterPanel.value) {
    closeMobileFilter()
  }
})
</script>

<style scoped>
.classify-page {
  background: var(--bg-main);
  color: #333;
  line-height: 1.6;
  min-height: 100vh;
  padding-top: 0;
}

/* 固定头部样式 */
.fixed-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  z-index: 900;
  background: #fff;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.header-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 16px;
  border-bottom: 1px solid #eee;
}

.back-btn,
.filter-btn {
  padding: 8px;
  width: 36px;
  height: 36px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.back-btn .el-icon,
.filter-btn .el-icon {
  font-size: 20px;
  color: #333;
}

.header-title {
  flex: 1;
  text-align: center;
}

.header-title span {
  font-size: 16px;
  font-weight: 600;
  color: #333;
}

/* 已选条件标签区域 */
.selected-filters-tags {
  padding: 8px 16px;
  border-bottom: 1px solid #eee;
  background: #f9f9f9;
  overflow-x: auto;
}

.tags-container {
  display: flex;
  gap: 8px;
  white-space: nowrap;
}

.tags-container .el-tag {
  flex-shrink: 0;
  font-size: 12px;
  padding: 4px 8px;
}

/* 内容区域 */
.content-wrapper {
  width: 100%;
  height: 570px;
  position: relative;
}

.bgimage img {
  filter: brightness(50%);
  height: 500px;
  width: 100%;
}

.filter {
  position: absolute;
  top: 295px;
  width: 100%;
}

.container {
  margin: 0 auto;
  padding-top: 0; /* 移除顶部内边距 */
}
/* 分页样式 */
.pagination-container {
  margin: 20px auto;
  padding: 20px 0;
  text-align: center;
  background-color: #e1f9de;
}

.pagination-container .el-pagination {
  justify-content: center;
}
/* 响应式设计 */
@media (max-width: 768px) {
  /* 移动端隐藏PC端元素 */
  .pc-only {
    display: none !important;
  }
  .pagination-container {
    padding: 16px;
  }
  
  .pagination-container .el-pagination {
    flex-wrap: wrap;
    justify-content: center;
  }
  .content-wrapper {
    height: auto;
    padding-top: 0;
  }
  
  .bgimage {
    display: none;
  }
  
  .filter {
    display: none;
  }
  
  .container {
    padding-top: 88px; /* 固定头部高度 + 标签区域高度 */
    width: 100%;
    max-width: none;
  }
  
  /* 根据是否有已选条件标签调整容器内边距 */
  .container:has(.selected-filters-tags) {
    padding-top: 116px; /* 增加标签区域的高度 */
  }
}

@media (min-width: 769px) {
  
  .mobile-only {
    display: none !important;
  }
  
  .container {
    width: 1240px;
    max-width: 100%;
    padding-top: 0;
  }
}

/* 小屏幕手机优化 */
@media (max-width: 375px) {
  .header-content {
    padding: 10px 12px;
  }
  
  .selected-filters-tags {
    padding: 6px 12px;
  }
  
  .tags-container .el-tag {
    font-size: 11px;
    padding: 3px 6px;
  }
  
  .container {
    padding-top: 80px;
  }
  
  .container:has(.selected-filters-tags) {
    padding-top: 100px;
  }
}
</style>