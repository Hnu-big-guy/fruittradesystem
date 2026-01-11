<template>
  <div class="nav-search">
    <span class="iconfont icon-search" style="margin-right: 3px;font-size: 22px;"></span>
    <input 
      type="text" 
      :placeholder="placeholder" 
      v-model="searchKeyword"
      @keyup.enter="handleSearch"
      @input="handleInput"
      ref="inputRef"
    >
    <button @click="handleSearch">搜索</button>
  </div>
</template>

<script lang='ts' setup>
import { ref, watch, nextTick } from 'vue'

// 定义 Props
interface Props {
  placeholder?: string
  modelValue?: string
}

const props = withDefaults(defineProps<Props>(), {
  placeholder: '搜索商品',
  modelValue: ''
})

// 定义 Emits
const emit = defineEmits<{
  'update:modelValue': [value: string]
  'search': [keyword: string]
}>()

// 使用 ref 来处理双向绑定
const searchKeyword = ref(props.modelValue)
const inputRef = ref<HTMLInputElement>()

// 监听外部 modelValue 变化
watch(() => props.modelValue, (newVal) => {
  searchKeyword.value = newVal
})

// 监听输入框变化，同步到父组件
const handleInput = () => {
  emit('update:modelValue', searchKeyword.value)
}

// 搜索处理
const handleSearch = () => {
  const keyword = searchKeyword.value.trim()
  if (keyword) {
    emit('search', keyword)
  }
}

// 暴露方法给父组件（可选）
defineExpose({
  focus: () => {
    if (inputRef.value) {
      nextTick(() => {
        inputRef.value?.focus()
      })
    }
  }
})
</script>

<style scoped>
  .nav-search {
    display: flex;
    align-items: center;
    background: var(--bg-primary);
    border: 1px solid var(--bd-card);
    border-radius: 5px;
    padding: 8px 15px;
    border: 1px solid #27ba9b;
    transition: all 0.3s ease;
    width: 100%; /* 确保占满容器 */
    box-sizing: border-box; /* 包含padding */
  }
  
  .nav-search:hover {
    box-shadow: 0 2px 8px rgba(39, 186, 155, 0.2);
  }
  
  .nav-search input {
    border: none;
    background: transparent;
    outline: none;
    margin: 0 10px;
    width: 180px;
    font-size: 14px;
    color: #333;
    flex: 1;
    min-width: 0; /* 允许输入框缩小 */
  }
  
  .nav-search input::placeholder {
    color: #999;
  }
  
  .nav-search button {
    background: #27ba9b;
    color: white;
    border: none;
    border-radius: 5px;
    padding: 6px 12px;
    cursor: pointer;
    transition: background 0.3s, transform 0.2s;
    font-size: 14px;
    font-weight: 500;
    white-space: nowrap; /* 防止按钮文字换行 */
    flex-shrink: 0; /* 防止按钮被压缩 */
  }
  
  .nav-search button:hover {
    background: #1e9e85;
    transform: translateY(-1px);
  }
  
  .nav-search button:active {
    transform: translateY(0);
  }
  
  /* 手机端适配 */
  @media (max-width: 768px) {
    .nav-search {
      padding: 6px 12px;
    }
    
    .nav-search input {
      font-size: 13px;
      margin: 0 8px;
    }
    
    .nav-search button {
      padding: 5px 10px;
      font-size: 13px;
    }
  }
  
  @media (max-width: 480px) {
    .nav-search {
      padding: 5px 10px;
    }
    
    .nav-search input {
      font-size: 14px; /* 手机端需要稍大字体 */
      margin: 0 6px;
      width: 100%; /* 占满可用空间 */
    }
    
    .nav-search button {
      padding: 6px 10px;
      font-size: 13px;
    }
  }
  </style>