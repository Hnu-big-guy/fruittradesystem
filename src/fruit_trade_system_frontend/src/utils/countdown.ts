/**
 * 倒计时管理工具
 */
import { ref, onUnmounted } from 'vue'

export interface CountdownOptions {
  onUpdate?: (remaining: number) => void
  onExpired?: () => void
  autoStart?: boolean
}

/**
 * 创建倒计时实例
 * @param initialSeconds 初始秒数
 * @param options 配置选项
 */
export function useCountdown(initialSeconds: number, options: CountdownOptions = {}) {
  const { onUpdate, onExpired, autoStart = true } = options
  
  const remainingSeconds = ref(initialSeconds)
  const isActive = ref(false)
  const timer = ref<number | null>(null)  // 修改：将 NodeJS.Timeout 改为 number
  
  /**
   * 格式化时间为 MM:SS
   */
  const formatTime = (seconds: number): string => {
    const minutes = Math.floor(seconds / 60)
    const secs = seconds % 60
    return `${minutes.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`
  }
  
  /**
   * 启动倒计时
   */
  const start = () => {
    if (isActive.value || remainingSeconds.value <= 0) return
    
    isActive.value = true
    timer.value = window.setInterval(() => {  // 修改：使用 window.setInterval
      remainingSeconds.value--
      
      // 触发更新回调
      if (onUpdate) {
        onUpdate(remainingSeconds.value)
      }
      
      // 倒计时结束
      if (remainingSeconds.value <= 0) {
        stop()
        if (onExpired) {
          onExpired()
        }
      }
    }, 1000)
  }
  
  /**
   * 停止倒计时
   */
  const stop = () => {
    if (timer.value) {
      clearInterval(timer.value)
      timer.value = null
    }
    isActive.value = false
  }
  
  /**
   * 重置倒计时
   * @param newSeconds 新的秒数
   */
  const reset = (newSeconds: number) => {
    stop()
    remainingSeconds.value = newSeconds
    if (autoStart && newSeconds > 0) {
      start()
    }
  }
  
  /**
   * 清理资源
   */
  const cleanup = () => {
    stop()
  }
  
  // 自动启动
  if (autoStart && initialSeconds > 0) {
    start()
  }
  
  // 组件卸载时清理
  onUnmounted(cleanup)
  
  return {
    remainingSeconds,
    isActive,
    formatTime,
    start,
    stop,
    reset,
    cleanup
  }
}

/**
 * 统一倒计时管理类
 */
export class CountdownManager {
  private timers = new Map<string, number>()  // 修改：将 NodeJS.Timeout 改为 number
  
  /**
   * 开始倒计时
   * @param key 唯一标识
   * @param initialSeconds 初始秒数
   * @param callback 每秒回调
   * @param onExpired 过期回调
   */
  start(
    key: string, 
    initialSeconds: number, 
    callback?: (remaining: number) => void,
    onExpired?: () => void
  ) {
    this.stop(key)
    
    let remaining = initialSeconds
    
    const timer = window.setInterval(() => {  // 修改：使用 window.setInterval
      remaining--
      
      if (callback) {
        callback(remaining)
      }
      
      if (remaining <= 0) {
        this.stop(key)
        if (onExpired) {
          onExpired()
        }
      }
    }, 1000)
    
    this.timers.set(key, timer)
  }
  
  /**
   * 停止倒计时
   * @param key 唯一标识
   */
  stop(key: string) {
    const timer = this.timers.get(key)
    if (timer) {
      clearInterval(timer)
      this.timers.delete(key)
    }
  }
  
  /**
   * 检查是否有倒计时在运行
   * @param key 唯一标识
   */
  has(key: string): boolean {
    return this.timers.has(key)
  }
  
  /**
   * 清理所有倒计时
   */
  clearAll() {
    this.timers.forEach(timer => {
      clearInterval(timer)
    })
    this.timers.clear()
  }
}

// 全局倒计时管理实例
export const globalCountdownManager = new CountdownManager()