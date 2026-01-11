<template>
  <button 
    class="theme-toggle" 
    @click="toggleTheme" 
    :title="theme === 'light' ? '切换到夜间模式' : '切换到日间模式'"
    :class="theme"
  >
    <div class="icon-wrapper">
      <span class="iconfont icon-daytime-mode day-icon" :class="{ active: theme === 'light', inactive: theme === 'dark' }"></span>
      <span class="iconfont icon-night-mode night-icon" :class="{ active: theme === 'dark', inactive: theme === 'light' }"></span>
    </div>
  </button>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { ThemeManager } from '@/utils/theme'

const theme = ref('light')


const toggleTheme = () => {
  theme.value = ThemeManager.toggleTheme()
}

// 监听系统主题变化
const mediaQuery = window.matchMedia('(prefers-color-scheme: dark)')

const handleSystemThemeChange = (e) => {
  if (!localStorage.getItem('theme')) {
    theme.value = e.matches ? 'dark' : 'light'
    ThemeManager.setTheme(theme.value)
  }
}

onMounted(() => {
  theme.value = ThemeManager.getTheme()
  mediaQuery.addEventListener('change', handleSystemThemeChange)
})
</script>

<style scoped>
.theme-toggle {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 5px 16px;
  background: var(--bg-card);
  border: 1px solid var(--border-color);
  border-radius: 8px;
  color: var(--text-primary);
  cursor: pointer;
  transition: all 0.3s ease;
  font-size: 14px;
  position: relative;
  overflow: hidden;
  box-shadow: 0 0 10px var(--light-color);
}

.theme-toggle:hover {
  background: var(--bg-secondary);
  transform: translateY(-1px);
}

/* 图标容器 */
.icon-wrapper {
  position: relative;
  width: 24px;
  height: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
}

/* 日间图标样式 */
.day-icon {
  position: absolute;
  font-size: 18px;
  color: #ffa726; /* 橙色 */
  transition: all 0.4s cubic-bezier(0.68, -0.55, 0.265, 1.55);
  opacity: 0;
  transform: translateX(0) scale(0.8);
}

/* 日间图标激活状态 */
.day-icon.active {
  color: #ff9800; /* 更亮的橙色 */
  transform: translateX(-8px) scale(1.3);
  opacity: 1;
  filter: drop-shadow(0 0 4px rgba(255, 152, 0, 0.5));
}

/* 日间图标非激活状态 */
.day-icon.inactive {
  transform: translateX(0) scale(0);
  opacity: 0;
}

/* 夜间图标样式 */
.night-icon {
  position: absolute;
  font-size: 18px;
  color: #42a5f5; /* 蓝色 */
  transition: all 0.4s cubic-bezier(0.68, -0.55, 0.265, 1.55);
  opacity: 0;
  transform: translateX(0) scale(0.8);
}

/* 夜间图标激活状态 */
.night-icon.active {
  color: #2196f3; /* 更亮的蓝色 */
  transform: translateX(8px) scale(1.3);
  opacity: 1;
  filter: drop-shadow(0 0 4px rgba(33, 150, 243, 0.5));
}

/* 夜间图标非激活状态 */
.night-icon.inactive {
  transform: translateX(0) scale(0);
  opacity: 0;
}

/* 文字样式 */
.theme-text {
  transition: all 0.4s cubic-bezier(0.68, -0.55, 0.265, 1.55);
  font-weight: 500;
  white-space: nowrap;
}

/* 文字向左移动（日间模式时） */
.text-move-right {
  transform: translateX(4px);
}

/* 文字向右移动（夜间模式时） */
.text-move-left {
  transform: translateX(-4px);
}

/* 主题特定的样式 */
.theme-toggle.light {
  background: rgba(255, 255, 255, 0.9);
  border-color: rgba(255, 167, 38, 0.3);
}

.theme-toggle.dark {
  background: rgba(33, 33, 33, 0.9);
  border-color: rgba(33, 150, 243, 0.3);
}

/* 响应式设计 */
@media (max-width: 768px) {
  .theme-toggle {
    padding: 8px 12px;
    font-size: 13px;
    gap: 8px;
  }
  
  .icon-wrapper {
    width: 20px;
    height: 20px;
  }
  
  .day-icon, .night-icon {
    font-size: 16px;
  }
  
  .day-icon.active {
    transform: translateX(-6px) scale(1.2);
  }
  
  .night-icon.active {
    transform: translateX(6px) scale(1.2);
  }
}
</style>