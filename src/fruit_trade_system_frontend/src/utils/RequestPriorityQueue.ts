// RequestPriorityQueue.ts
export class RequestPriorityQueue {
  private highPriorityQueue: Array<{
    requestFn: () => Promise<any>
    resolve: (value: any) => void
    reject: (reason?: any) => void
    id: string
  }> = []
  
  private lowPriorityQueue: Array<{
    requestFn: () => Promise<any>
    resolve: (value: any) => void
    reject: (reason?: any) => void
    id: string
  }> = []
  
  private isProcessing = false
  private processingRequestId: string | null = null
  private requestMap = new Map<string, boolean>()
  
  // RAG查询 - 高优先级（用户交互）
  addHighPriority<T>(requestFn: () => Promise<T>, requestId?: string): Promise<T> {
    const id = requestId || `high_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`
    
    if (this.requestMap.has(id)) {
      // 如果已经有相同的请求在队列中，返回已存在的Promise
      console.log(`⏭️ 重复请求 ${id}，跳过`)
      return Promise.reject(new Error('重复请求'))
    }
    
    return new Promise<T>((resolve, reject) => {
      this.requestMap.set(id, true)
      this.highPriorityQueue.push({ requestFn, resolve, reject, id })
      console.log(`📥 高优先级请求入队: ${id}, 队列长度: ${this.highPriorityQueue.length}`)
      this.processQueue()
    })
  }
  
  // 其他请求 - 低优先级（预加载、历史记录等）
  addLowPriority<T>(requestFn: () => Promise<T>, requestId?: string): Promise<T> {
    const id = requestId || `low_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`
    
    if (this.requestMap.has(id)) {
      console.log(`⏭️ 重复请求 ${id}，跳过`)
      return Promise.reject(new Error('重复请求'))
    }
    
    return new Promise<T>((resolve, reject) => {
      this.requestMap.set(id, true)
      this.lowPriorityQueue.push({ requestFn, resolve, reject, id })
      console.log(`📥 低优先级请求入队: ${id}, 队列长度: ${this.lowPriorityQueue.length}`)
      this.processQueue()
    })
  }
  
  // 取消指定请求
  cancelRequest(requestId: string) {
    // 从高优先级队列中移除
    const highIndex = this.highPriorityQueue.findIndex(item => item.id === requestId)
    if (highIndex !== -1) {
      const removed = this.highPriorityQueue.splice(highIndex, 1)[0]
      if(removed){removed.reject(new Error('请求被取消'))
      console.log(`⏹️ 取消高优先级请求: ${requestId}`)
    }else{
      console.log('removed为空')
    }
    }
    
    // 从低优先级队列中移除
    const lowIndex = this.lowPriorityQueue.findIndex(item => item.id === requestId)
    if (lowIndex !== -1) {
      const removed = this.lowPriorityQueue.splice(lowIndex, 1)[0]
      if(removed){removed.reject(new Error('请求被取消'))
      console.log(`⏹️ 取消低优先级请求: ${requestId}`)
    }else{
      console.log('removed为空')
    }
    }
    
    this.requestMap.delete(requestId)
  }
  
  // 清空队列
  clearQueue() {
    const cancelledCount = this.highPriorityQueue.length + this.lowPriorityQueue.length
    
    // 拒绝所有待处理请求
    this.highPriorityQueue.forEach(item => {
      item.reject(new Error('队列已清空'))
    })
    this.lowPriorityQueue.forEach(item => {
      item.reject(new Error('队列已清空'))
    })
    
    this.highPriorityQueue = []
    this.lowPriorityQueue = []
    this.requestMap.clear()
    
    console.log(`🧹 清空请求队列，取消 ${cancelledCount} 个请求`)
  }
  
  // 获取队列状态
  getQueueStatus() {
    return {
      highPriorityQueueLength: this.highPriorityQueue.length,
      lowPriorityQueueLength: this.lowPriorityQueue.length,
      isProcessing: this.isProcessing,
      processingRequestId: this.processingRequestId,
      totalQueued: this.requestMap.size
    }
  }
  
  private async processQueue() {
    if (this.isProcessing) return
    
    this.isProcessing = true
    
    try {
      // 优先处理高优先级队列
      while (this.highPriorityQueue.length > 0) {
        const item = this.highPriorityQueue.shift()
        if (item) {
          this.processingRequestId = item.id
          console.log(`▶️ 开始处理高优先级请求: ${item.id}`)
          
          try {
            const result = await item.requestFn()
            item.resolve(result)
            console.log(`✅ 高优先级请求完成: ${item.id}`)
          } catch (error) {
            console.error(`❌ 高优先级请求失败: ${item.id}`, error)
            item.reject(error)
          } finally {
            this.requestMap.delete(item.id)
            this.processingRequestId = null
            
            // 延迟一小段时间，让浏览器清理连接
            await new Promise(resolve => setTimeout(resolve, 50))
          }
        }
      }
      
      // 然后处理低优先级队列，但每处理一个后检查是否有新的高优先级请求
      while (this.lowPriorityQueue.length > 0) {
        // 如果有新的高优先级请求，优先处理
        if (this.highPriorityQueue.length > 0) {
          console.log(`🔝 发现高优先级请求，暂停低优先级处理`)
          break
        }
        
        const item = this.lowPriorityQueue.shift()
        if (item) {
          this.processingRequestId = item.id
          console.log(`▶️ 开始处理低优先级请求: ${item.id}`)
          
          try {
            const result = await item.requestFn()
            item.resolve(result)
            console.log(`✅ 低优先级请求完成: ${item.id}`)
          } catch (error) {
            console.error(`❌ 低优先级请求失败: ${item.id}`, error)
            item.reject(error)
          } finally {
            this.requestMap.delete(item.id)
            this.processingRequestId = null
            
            // 低优先级请求之间延迟更久
            await new Promise(resolve => setTimeout(resolve, 200))
          }
        }
      }
    } finally {
      this.isProcessing = false
      
      // 检查是否还有待处理请求
      if (this.highPriorityQueue.length > 0 || this.lowPriorityQueue.length > 0) {
        console.log(`🔄 队列中还有请求，继续处理...`)
        setTimeout(() => this.processQueue(), 100)
      } else {
        console.log(`📭 队列已清空`)
      }
    }
  }
}