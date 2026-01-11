<template>
  <div id="app">
    <!-- 开发环境切换器 -->
    <!-- <DevEnvSwitcher v-if="isDevelopment" /> -->
    <RouterView />
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import DevEnvSwitcher from '@/components/DevEnvSwitcher.vue'
import { ElMessage, ElMessageBox } from 'element-plus'
const isDevelopment = import.meta.env.DEV

// 应用级别的逻辑可以在这里添加
import '@/assets/iconfont/iconfont.css';

</script>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Oxygen', 'Ubuntu', sans-serif;
  line-height: 1.6;
  color: #333;
}
#app{
  /* background-color: var(--bg-main); */
  min-height: 100vh;
}
/* 修复 Element Plus 模态框打开时页面跳动的问题 */
body.el-popup-parent--hidden {
  padding-right: 0 !important;
  width: 100% !important;
}

/* 防止消息框打开时页面跳动 */
.el-message-box__wrapper {
  padding-right: 0 !important;
}

/* 确保模态框打开时页面不会向左平移 */
.el-dialog__wrapper {
  padding-right: 0 !important;
}
/* 修复 ElMessageBox 内联样式导致的页面跳动问题 */
body.el-message-box-parent--hidden {
  width: 100% !important;
  padding-right: 0 !important;
}

/* 同时修复其他可能的隐藏类 */
body.el-popup-parent--hidden,
body.el-message-parent--hidden,
body.el-select-dropdown__parent--hidden {
  width: 100% !important;
  padding-right: 0 !important;
}

@media (min-width: 769px) {
  html {
    overflow-y: scroll;
  }
}
</style>