<template>
  <el-dialog
    v-model="showResultModal"
    title="系统评估结果"
    width="650px"
    :before-close="closeResultModal"
    class="evaluation-modal"
  >
    <div class="modal-body">
      <!-- 水果类型 -->
      <div class="result-item">
        <div class="result-label">水果类型识别</div>
        <div class="type-result">
          <el-tag type="primary" size="large" class="type-tag">
            {{ analysisResult.type || '未知类型' }}
          </el-tag>
        </div>
      </div>

      <!-- 质量分析 -->
      <div class="result-item">
        <div class="result-label">质量品相分析</div>
        <div class="quality-result">
          <El-tag 
            :type="getQualityTagType(analysisResult.quality)"
            size="large"
            class="quality-tag"
          >
            {{ getQualityText(analysisResult.quality) }}
          </El-tag>
          <div class="quality-description">
            {{ getQualityDescription(analysisResult.quality) }}
          </div>
        </div>
      </div>

      <!-- 图文一致性分析 -->
      <div class="result-item">
        <div class="result-label">
          图文一致性分析
          <el-tooltip 
            v-if="analysisResult.consistencyScore > 0"
            :content="`一致性分数: ${(analysisResult.consistencyScore).toFixed(1)}%`"
            placement="top"
          >
            <el-icon class="info-icon"><InfoFilled /></el-icon>
          </el-tooltip>
        </div>
        <div class="consistency-result">
          <!-- 分数进度条 -->
          <div class="score-progress" v-if="analysisResult.consistencyScore > 0">
            <div class="score-bar-container">
              <div 
                class="score-bar" 
                :style="{ width: `${analysisResult.consistencyScore}%` }"
                :class="getConsistencyLevel(analysisResult.consistencyScore)"
              ></div>
            </div>
            <div class="score-text">
              {{ (analysisResult.consistencyScore).toFixed(1) }}%
            </div>
          </div>
          
          <!-- 一致性结果 -->
          <div class="consistency-detail">
            <el-icon 
              :color="getConsistencyColor(analysisResult.consistency)"
              :size="24"
              class="consistency-icon"
            >
              <component :is="getConsistencyIcon(analysisResult.consistency)" />
            </el-icon>
            <div class="consistency-text">{{ analysisResult.consistency || '未评估' }}</div>
          </div>
          
          <!-- 详细描述 -->
          <div class="consistency-description" v-if="analysisResult.consistencyDetails">
            {{ analysisResult.consistencyDetails }}
          </div>
        </div>
      </div>

      <!-- 上架建议 -->
      <el-card class="suggestion-box" v-if="suggestion">
        <template #header>
          <div class="suggestion-title">
            <el-icon><ChatDotRound /></el-icon>
            <span>上架建议</span>
          </div>
        </template>
        <div class="suggestion-text">
          {{ suggestion }}
          <div v-if="analysisResult.consistencyScore < 50" class="consistency-warning">
            ⚠️ 注意：图文一致性较低，可能会影响买家信任度，建议调整描述或更换图片。
          </div>
        </div>
      </el-card>
    </div>

    <template #footer>
      <span class="dialog-footer">
        <el-button @click="closeResultModal">取消</el-button>
        <el-button 
          type="primary" 
          @click="confirmUpload" 
          :loading="uploading"
          :disabled="analysisResult.consistencyScore < 30"
        >
          {{ uploading ? '上架中...' : '确认上架' }}
          <span v-if="analysisResult.consistencyScore < 30" class="warning-hint">
            (一致性过低)
          </span>
        </el-button>
      </span>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref, reactive, watch, computed } from 'vue'
import {
  ElDialog,
  ElButton,
  ElTag,
  ElIcon,
  ElCard,
  ElTooltip
} from 'element-plus'
import {
  Check,
  Close,
  Warning,
  ChatDotRound,
  InfoFilled
} from '@element-plus/icons-vue'

// 定义props和emit
const props = defineProps({
  modelValue: {
    type: Boolean,
    default: false
  },
  analysisResult: {
    type: Object,
    default: () => ({
      type: '',
      quality: '',
      consistency: '',
      consistencyScore: 0,
      consistencyDetails: ''
    })
  }
})

const emit = defineEmits(['update:modelValue', 'confirm-upload'])

// 响应式数据
const showResultModal = ref(false)
const uploading = ref(false)

// 根据质量分析生成建议
const suggestion = computed(() => {
  const quality = props.analysisResult.quality
  const consistencyScore = props.analysisResult.consistencyScore
  
  let suggestions = []
  
  // 质量建议
  if (!quality) {
    suggestions.push('请等待评估结果')
  } else if (quality.includes('excellent')) {
    suggestions.push('水果质量优秀，建议立即上架并适当提高定价。')
  } else if (quality.includes('good')) {
    suggestions.push('水果质量良好，可以正常上架销售，定价可参考市场行情。')
  } else if (quality.includes('fair')) {
    suggestions.push('水果质量一般，建议适当降低定价或作为促销商品处理。')
  } else if (quality.includes('poor')) {
    suggestions.push('水果质量较差，建议重新筛选或作为特价商品快速销售。')
  } else if (quality.includes('bad')) {
    suggestions.push('水果质量极差，不建议上架。')
  } else {
    suggestions.push('根据当前质量分析，建议合理定价后上架销售。')
  }
  
  // 一致性建议
  if (consistencyScore > 0) {
    if (consistencyScore >= 80) {
      suggestions.push('图文一致性很高，有助于提升买家信任度。')
    } else if (consistencyScore >= 60) {
      suggestions.push('图文一致性良好，可以正常上架。')
    } else if (consistencyScore >= 40) {
      suggestions.push('图文一致性一般，可能会影响买家购买决策。')
    } else {
      suggestions.push('图文一致性较低，建议调整描述或更换图片。')
    }
  }
  
  return suggestions.join(' ')
})

// 获取质量文本
const getQualityText = (quality) => {
  if (!quality) return '未评估'
  if (quality.includes('excellent')) return '优秀'
  if (quality.includes('good')) return '良好'
  if (quality.includes('fair')) return '一般'
  if (quality.includes('poor')) return '较差'
  if (quality.includes('bad')) return '很差'
  return quality
}

// 获取质量标签类型
const getQualityTagType = (quality) => {
  if (!quality) return 'info'
  
  if (quality.includes('excellent')) return 'success'
  if (quality.includes('good')) return 'primary'
  if (quality.includes('fair')) return 'warning'
  if (quality.includes('poor') || quality.includes('bad')) return 'danger'
  
  return 'info'
}

// 获取质量描述
const getQualityDescription = (quality) => {
  if (!quality) return '等待质量分析结果'
  
  if (quality.includes('excellent')) 
    return '水果外观完美，色泽鲜艳，无瑕疵'
  if (quality.includes('good')) 
    return '水果外观良好，色泽均匀，轻微瑕疵'
  if (quality.includes('fair')) 
    return '水果外观一般，色泽尚可，有明显瑕疵'
  if (quality.includes('poor') || quality.includes('bad')) 
    return '水果外观较差，色泽不均，瑕疵较多'
  
  return '根据图片分析得出的质量评级'
}

// 获取一致性等级
const getConsistencyLevel = (score) => {
  if (score >= 80) return 'high'
  if (score >= 60) return 'medium'
  if (score >= 30) return 'low'
  return 'very-low'
}

// 获取一致性图标
const getConsistencyIcon = (consistency) => {
  if (!consistency) return InfoFilled
  
  if (consistency.includes('高') || consistency.includes('高度')) return Check
  if (consistency.includes('中') || consistency.includes('基本')) return Warning
  if (consistency.includes('低') || consistency.includes('较低')) return Close
  
  return InfoFilled
}

// 获取一致性颜色
const getConsistencyColor = (consistency) => {
  if (!consistency) return '#777'
  
  if (consistency.includes('高') || consistency.includes('高度')) return '#67c23a'
  if (consistency.includes('中') || consistency.includes('基本')) return '#e6a23c'
  if (consistency.includes('低') || consistency.includes('较低')) return '#f56c6c'
  
  return '#777'
}

// 关闭模态框
const closeResultModal = () => {
  emit('update:modelValue', false)
}

// 确认上架
const confirmUpload = async () => {
  uploading.value = true
  try {
    // 触发父组件的上架逻辑
    emit('confirm-upload')
  } finally {
    uploading.value = false
  }
}

// 监听props变化
watch(() => props.modelValue, (newVal) => {
  showResultModal.value = newVal
})
</script>

<style scoped>
.evaluation-modal {
  :deep(.el-dialog) {
    border-radius: 12px;
    overflow: hidden;
  }
  
  :deep(.el-dialog__header) {
    background: linear-gradient(135deg, #22c55e, #38bdf8);
    margin: 0;
    padding: 20px;
  }
  
  :deep(.el-dialog__title) {
    color: white;
    font-weight: bold;
    font-size: 1.3rem;
  }
  
  :deep(.el-dialog__headerbtn) {
    top: 20px;
    right: 20px;
  }
  
  :deep(.el-dialog__headerbtn .el-dialog__close) {
    color: white;
  }
  
  :deep(.el-dialog__body) {
    padding: 25px;
  }
  
  :deep(.el-dialog__footer) {
    padding: 15px 20px;
    border-top: 1px solid #eee;
  }
}

.modal-body {
  padding: 0;
}

.result-item {
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid #f0f0f0;
}

.result-item:last-child {
  border-bottom: none;
}

.result-label {
  font-weight: 600;
  margin-bottom: 12px;
  color: #2c3e50;
  font-size: 1rem;
  display: flex;
  align-items: center;
  gap: 8px;
}

.info-icon {
  color: #999;
  cursor: help;
}

.type-result {
  margin-top: 8px;
}

.type-tag {
  font-size: 1.2rem;
  padding: 8px 16px;
  border-radius: 20px;
}

.quality-result {
  display: flex;
  flex-direction: column;
  gap: 8px;
  align-items: flex-start;
}

.quality-tag {
  font-size: 1.1rem;
  padding: 8px 16px;
  border-radius: 20px;
}

.quality-description {
  color: #666;
  font-size: 0.9rem;
  margin-top: 4px;
}

.consistency-result {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.score-progress {
  display: flex;
  align-items: center;
  gap: 15px;
}

.score-bar-container {
  flex: 1;
  height: 10px;
  background: #f0f0f0;
  border-radius: 5px;
  overflow: hidden;
}

.score-bar {
  height: 100%;
  border-radius: 5px;
  transition: width 0.3s ease;
}

.score-bar.high {
  background: linear-gradient(90deg, #67c23a, #8ce0a3);
}

.score-bar.medium {
  background: linear-gradient(90deg, #e6a23c, #f0c78a);
}

.score-bar.low {
  background: linear-gradient(90deg, #f56c6c, #f8a5a5);
}

.score-bar.very-low {
  background: linear-gradient(90deg, #909399, #c0c4cc);
}

.score-text {
  font-weight: bold;
  font-size: 1rem;
  min-width: 60px;
  text-align: right;
}

.consistency-detail {
  display: flex;
  align-items: center;
  gap: 12px;
}

.consistency-icon {
  flex-shrink: 0;
}

.consistency-text {
  font-size: 1rem;
  font-weight: 500;
  color: #2c3e50;
}

.consistency-description {
  color: #666;
  font-size: 0.9rem;
  padding: 8px 12px;
  background: #f8f9fa;
  border-radius: 6px;
  border-left: 4px solid #38bdf8;
}

.suggestion-box {
  margin-top: 20px;
  border: none;
  background: rgba(255, 248, 230, 0.9);
  
  :deep(.el-card__header) {
    background: transparent;
    padding: 15px 20px;
    border-bottom: 1px solid #ffe0b2;
  }
}

.suggestion-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 600;
  color: #e67e22;
  font-size: 1.1rem;
}

.suggestion-text {
  color: #666;
  font-size: 0.95rem;
  line-height: 1.6;
}

.consistency-warning {
  margin-top: 10px;
  padding: 8px 12px;
  background: #fff2f2;
  border-radius: 6px;
  border-left: 4px solid #f56c6c;
  color: #f56c6c;
  font-size: 0.9rem;
}

.dialog-footer {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
}

.warning-hint {
  font-size: 0.8rem;
  color: #f56c6c;
  margin-left: 5px;
}
</style>