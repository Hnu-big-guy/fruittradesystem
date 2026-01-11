<!-- 修改 CompareModal.vue 的 template 部分 -->
<template>
  <div class="modal">
    <div class="modal-content">
      <span class="close-modal" @click="closeModal">&times;</span>
      <h2 class="modal-title">
        <i class="fas fa-robot" style="color: #27ba9b; margin-right: 10px;"></i>
        智能对比分析结果
      </h2>
      
      <div class="ai-analysis-section">
        <h3 class="ai-title">
          <i class="fas fa-brain" style="color: #ff9800; margin-right: 8px;"></i>
          智能分析报告
        </h3>
        <div class="ai-result" v-if="aiResult">
          <pre>{{ aiResult }}</pre>
        </div>
        <div class="ai-loading" v-else>
          <div class="loading-spinner">
            <i class="fas fa-spinner fa-spin"></i>
            <span>AI正在生成分析报告...</span>
          </div>
        </div>
      </div>
      
      <div class="comparison-content">
        <table>
          <thead>
            <tr>
              <th>对比项目</th>
              <th v-for="item in compareItems" :key="item.id" class="product-header">
                <div class="product-info">
                  <img :src="item.image" :alt="item.name">
                  <div class="product-name">{{ item.name }}</div>
                </div>
              </th>
            </tr>
          </thead>
          <tbody>
            <!-- 将类型行移动到最上面 -->
            <tr v-if="hasType">
              <td class="category">类型</td>
              <td v-for="item in compareItems" :key="item.id">
                {{ getFruitType(item.type) }}
              </td>
            </tr>
            <tr>
              <td class="category">价格</td>
              <td v-for="item in compareItems" :key="item.id" class="value">{{ item.price }}</td>
            </tr>
            <tr>
              <td class="category">评分</td>
              <td v-for="item in compareItems" :key="item.id" class="value">
                <div class="rating">
                  {{ item.rating || '暂无' }}
                  <span class="stars">
                    <i v-for="n in 5" :key="n" class="fas fa-star" :class="{ 'filled': n <= (item.rating || 0) }"></i>
                  </span>
                </div>
              </td>
            </tr>
            <!-- 去掉最终得分行 -->
            <!-- <tr>
              <td class="category">最终得分</td>
              <td v-for="item in compareItems" :key="item.id" class="value">{{ item.score || '暂无' }}</td>
            </tr> -->
            <!-- 添加六种智能比对得分行 -->
            <tr>
              <td class="category">性价比得分</td>
              <td v-for="item in compareItems" :key="item.id" class="value">{{ item.bestValueScore?.toFixed(2) || '暂无' }}</td>
            </tr>
            <tr>
              <td class="category">品质得分</td>
              <td v-for="item in compareItems" :key="item.id" class="value">{{ item.qualityScore?.toFixed(2) || '暂无' }}</td>
            </tr>
            <tr>
              <td class="category">热度得分</td>
              <td v-for="item in compareItems" :key="item.id" class="value">{{ item.hotScore?.toFixed(2) || '暂无' }}</td>
            </tr>
            <tr>
              <td class="category">潜力得分</td>
              <td v-for="item in compareItems" :key="item.id" class="value">{{ item.potentialScore?.toFixed(2) || '暂无' }}</td>
            </tr>
            <tr>
              <td class="category">单位价值得分</td>
              <td v-for="item in compareItems" :key="item.id" class="value">{{ item.unitValueScore?.toFixed(2) || '暂无' }}</td>
            </tr>
            <tr>
              <td class="category">综合得分</td>
              <td v-for="item in compareItems" :key="item.id" class="value">{{ item.comprehensiveScore?.toFixed(2) || '暂无' }}</td>
            </tr>
            <tr v-if="hasSweetness">
              <td class="category">甜度</td>
              <td v-for="item in compareItems" :key="item.id">
                {{ getSweetnessText(item.sweetness) }}
              </td>
            </tr>
            <tr v-if="hasOrigin">
              <td class="category">产地</td>
              <td v-for="item in compareItems" :key="item.id">
                {{ getOriginText(item.origin) }}
              </td>
            </tr>
          </tbody>
        </table>
      </div>
      
      <div class="final-recommendation">
        <h3 class="recommendation-title">
          <i class="fas fa-lightbulb" style="color: #ffd700; margin-right: 8px;"></i>
          最终购买建议
        </h3>
        <p class="recommendation-text" v-html="recommendation"></p>
      </div>
      
      <div class="modal-actions">
        <button class="modal-btn primary" @click="saveReport">
          <i class="fas fa-download"></i>
          保存报告
        </button>
        <button class="modal-btn secondary" @click="shareReport">
          <i class="fas fa-share-alt"></i>
          分享结果
        </button>
        <button class="modal-btn" @click="closeModal">
          关闭
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'

// 定义商品对比项的类型接口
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

const props = defineProps<{
  compareItems: CompareItem[];
  aiResult: string;
}>()

const emit = defineEmits(['close-modal'])

// 关闭模态框
const closeModal = () => {
  emit('close-modal')
}

// 辅助函数
const hasType = computed(() => {
  return props.compareItems.some(item => item.type)
})

const hasSweetness = computed(() => {
  return props.compareItems.some(item => item.sweetness)
})

const hasOrigin = computed(() => {
  return props.compareItems.some(item => item.origin)
})

// 获取水果类型文本
const getFruitType = (type?: string): string => {
  const typeMap: Record<string, string> = {
    'apple': '苹果',
    'watermelon': '西瓜',
    'banana': '香蕉',
    'orange': '橙子',
    'grape': '葡萄',
    'peach': '桃子',
    'pear': '梨',
    'pineapple': '菠萝',
    'strawberry': '草莓',
    'mango': '芒果',
    'berry': '浆果类',
    'citrus': '柑橘类',
    'tropical': '热带水果',
    'stone': '核果类',
    'melon': '瓜类'
  }
  return type ? (typeMap[type] || type) : '暂无'
}

// 获取甜度文本
const getSweetnessText = (sweetness?: string): string => {
  const sweetnessMap: Record<string, string> = {
    'low': '低甜度',
    'medium': '中等甜度',
    'high': '高甜度'
  }
  return sweetness ? (sweetnessMap[sweetness] || sweetness) : '暂无'
}

// 获取产地文本
const getOriginText = (origin?: string): string => {
  const originMap: Record<string, string> = {
    'domestic': '国内',
    'imported': '进口'
  }
  return origin ? (originMap[origin] || origin) : '暂无'
}

// 计算属性
const priceRange = computed(() => {
  if (props.compareItems.length === 0) return ''
  const prices = props.compareItems.map(item => {
    // item.price可能是number或string，统一转换为number
    return typeof item.price === 'number' ? item.price : parseFloat(item.price || '0') || 0
  })
  const minPrice = Math.min(...prices)
  const maxPrice = Math.max(...prices)
  return `¥${minPrice} - ¥${maxPrice}`
})

const averageRating = computed(() => {
  if (props.compareItems.length === 0) return '0.0'
  const ratings = props.compareItems.map(item => {
    // 处理rating可能为undefined或非数字的情况
    return typeof item.rating === 'number' ? item.rating : parseFloat(item.rating || '0') || 0
  })
  const average = ratings.reduce((sum, rating) => sum + rating, 0) / ratings.length
  return average.toFixed(1)
})

const recommendation = computed(() => {
  if (props.compareItems.length === 0) return ''
  
  // 定义得分类型和对应的中文名称
  const scoreTypes = [
    { field: 'bestValueScore', name: '性价比得分' },
    { field: 'qualityScore', name: '品质得分' },
    { field: 'hotScore', name: '热度得分' },
    { field: 'potentialScore', name: '潜力得分' },
    { field: 'unitValueScore', name: '单位价值得分' },
    { field: 'comprehensiveScore', name: '综合得分' }
  ]
  
  // 为每个得分类型获取最高分商品
  const topItems = scoreTypes.map(scoreType => {
    const sorted = [...props.compareItems].sort((a, b) => {
      // 安全获取得分值，确保类型正确
      const getScore = (item: CompareItem) => {
        const value = item[scoreType.field as keyof CompareItem]
        return typeof value === 'number' ? value : parseFloat(value as string || '0') || 0
      }
      return getScore(b) - getScore(a)
    })
    return {
      type: scoreType.name,
      item: sorted[0] || null,
      score: sorted[0] ? sorted[0][scoreType.field as keyof CompareItem] : null
    }
  })
  
  // 构建推荐文本
  let recommendationText = '智能分析推荐：<br><br>'
  
  topItems.forEach(({ type, item, score }) => {
    if (item) {
      const scoreValue = typeof score === 'number' ? score.toFixed(2) : '暂无'
      recommendationText += `📊【${type}】最高分商品：${item.name} (${scoreValue})<br>`
    }
  })
  
  recommendationText += '<br>综合考虑，建议根据您的具体需求选择最适合的商品！'
  
  return recommendationText
})

// 保存报告
const saveReport = () => {
  const reportContent = `智能对比分析报告\n\n${props.aiResult}`
  const blob = new Blob([reportContent], { type: 'text/plain' })
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = '商品对比报告.txt'
  a.click()
  URL.revokeObjectURL(url)
  alert('报告已保存！')
}

// 分享结果
const shareReport = () => {
  if (navigator.share) {
    navigator.share({
      title: '商品对比分析结果',
      text: props.aiResult.substring(0, 100) + '...',
      url: window.location.href
    })
  } else {
    alert('分享功能需要现代浏览器支持，您可以复制链接分享给朋友。')
  }
}
</script>

<style scoped>
.modal {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0, 0, 0, 0.5);
  z-index: 2000;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.modal-content {
  background-color: var(--bg-card);
  border-radius: 12px;
  width: 90%;
  max-width: 1000px;
  max-height: 90vh;
  overflow-y: auto;
  padding: 30px;
  position: relative;
}

.close-modal {
  position: absolute;
  top: 15px;
  right: 15px;
  font-size: 1.8rem;
  color: #999;
  cursor: pointer;
  width: 30px;
  height: 30px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  transition: all 0.3s ease;
}

.close-modal:hover {
  color: #333;
  background-color: #f0f0f0;
}

.modal-title {
  font-size: 1.5rem;
  margin-bottom: 20px;
  color: var(--text-primary);
  display: flex;
  align-items: center;
}

/* AI分析部分 */
.ai-analysis-section {
  background: linear-gradient(135deg, #f0f9ff 0%, #e6f7ff 100%);
  border-radius: 10px;
  padding: 20px;
  margin-bottom: 25px;
  border: 1px solid #b3e5fc;
}

.ai-title {
  font-size: 1.2rem;
  color: #0277bd;
  margin-bottom: 15px;
  display: flex;
  align-items: center;
}

.ai-result {
  background-color: white;
  padding: 15px;
  border-radius: 8px;
  border: 1px solid #e0e0e0;
  max-height: 200px;
  overflow-y: auto;
  font-family: 'Courier New', monospace;
  font-size: 0.9rem;
  line-height: 1.5;
  white-space: pre-wrap;
  word-wrap: break-word;
}

.ai-loading {
  text-align: center;
  padding: 20px;
}

.loading-spinner {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 10px;
  color: #666;
}

.loading-spinner i {
  font-size: 2rem;
  color: #27ba9b;
}

/* 表格样式 */
table {
  width: 100%;
  border-collapse: collapse;
  margin-bottom: 25px;
  background-color: white;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

th, td {
  padding: 12px 15px;
  border: 1px solid #e0e0e0;
  text-align: center;
}

th {
  background-color: #f5f5f5;
  font-weight: 600;
  color: #333;
}

.category {
  background-color: #f9f9f9;
  font-weight: 500;
  color: #555;
  text-align: left;
  width: 150px;
}

.product-header {
  min-width: 180px;
}

.product-info {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
}

.product-info img {
  width: 60px;
  height: 60px;
  object-fit: cover;
  border-radius: 8px;
  border: 2px solid #f0f0f0;
}

.product-name {
  font-weight: 500;
  font-size: 0.9rem;
  color: #333;
}

.price-cell {
  color: #e74c3c;
  font-weight: bold;
  font-size: 1.1rem;
}

.rating-display {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 5px;
}

.stars-small {
  color: #ffb300;
  font-size: 0.8rem;
}

/* 最终建议 */
.final-recommendation {
  background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
  border-radius: 10px;
  padding: 20px;
  margin-top: 25px;
  border: 1px solid #81c784;
}

.recommendation-title {
  font-size: 1.2rem;
  color: #2e7d32;
  margin-bottom: 15px;
  display: flex;
  align-items: center;
}

.recommendation-text {
  color: #388e3c;
  line-height: 1.6;
  font-size: 1rem;
}

/* 按钮组 */
.modal-actions {
  display: flex;
  justify-content: flex-end;
  gap: 12px;
  margin-top: 25px;
  padding-top: 20px;
  border-top: 1px solid #e0e0e0;
}

.modal-btn {
  padding: 10px 20px;
  border-radius: 6px;
  border: 1px solid #ddd;
  background-color: white;
  color: #666;
  cursor: pointer;
  font-weight: 500;
  display: flex;
  align-items: center;
  gap: 8px;
  transition: all 0.3s ease;
}

.modal-btn:hover {
  background-color: #f5f5f5;
}

.modal-btn.primary {
  background-color: #27ba9b;
  color: white;
  border-color: #27ba9b;
}

.modal-btn.primary:hover {
  background-color: #219a80;
}

.modal-btn.secondary {
  background-color: #ff9800;
  color: white;
  border-color: #ff9800;
}

.modal-btn.secondary:hover {
  background-color: #f57c00;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .modal-content {
    padding: 20px;
    width: 95%;
  }
  
  .modal-actions {
    flex-direction: column;
  }
  
  .modal-btn {
    width: 100%;
    justify-content: center;
  }
  
  table {
    font-size: 0.9rem;
  }
  
  th, td {
    padding: 8px 10px;
  }
  
  .product-info img {
    width: 40px;
    height: 40px;
  }
}

/* 最终得分样式 - 已删除 */
/* 
tr:nth-child(3) .category {
  color: #e74c3c;
  font-weight: bold;
  font-size: 1.1rem;
}

tr:nth-child(3) .value {
  color: #e74c3c;
  font-weight: bold;
  font-size: 1.2rem;
}
*/
</style>