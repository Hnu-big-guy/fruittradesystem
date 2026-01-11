<template>
  <div class="admin-welcome" :class="{'page-loaded': isPageLoaded}">
    <!-- 欢迎头部分 -->
    <div class="welcome-header">
      <div class="header-content">
        <h1 class="welcome-title">欢迎回来，管理员！</h1>
        <p class="welcome-subtitle">今天是 {{ currentDate }}，祝您工作愉快</p>
      </div>
      <div class="header-actions">
        <div class="quick-stats">
          <div class="stat-item">
            <i class="fas fa-users"></i>
            <span>总用户数</span>
            <strong>{{ stats.totalUsers }}</strong>
          </div>
          <div class="stat-item">
            <i class="fas fa-shopping-cart"></i>
            <span>总订单数</span>
            <strong>{{ stats.totalOrders }}</strong>
          </div>
        </div>
      </div>
    </div>

    <!-- 主要内容区域 -->
    <div class="welcome-content">
      <!-- 快捷操作卡片 -->
      <div class="quick-actions-section">
        <h2 class="section-title">快捷操作</h2>
        <div class="action-cards">
          <div class="action-card" @click="navigateTo('/admin/users')">
            <i class="iconfont icon-tianxuangouren"></i>
            <div class="card-content">
              <h3>用户管理</h3>
              <p>管理用户账户和权限</p>
            </div>
            <div class="card-arrow">
              <i class="fas fa-chevron-right"></i>
            </div>
          </div>

          <div class="action-card" @click="navigateTo('/admin/aftersales')">
            <i class="iconfont icon-icon-test6"></i>
            <div class="card-content">
              <h3>售后处理</h3>
              <p>仲裁用户售后申请</p>
            </div>
            <div class="card-arrow">
              <i class="fas fa-chevron-right"></i>
            </div>
          </div>

          <div class="action-card" @click="navigateTo('/admin/shop-apply')">
            <i class="iconfont icon-icon-test2"></i>
            <div class="card-content">
              <h3>店铺申请</h3>
              <p>查看店铺申请数据</p>
            </div>
            <div class="card-arrow">
              <i class="fas fa-chevron-right"></i>
            </div>
          </div>

          <a class="action-card" href="https://sys.fruitrade.cn">
            <i class="iconfont icon-icon-test3"></i>
            <div class="card-content">
              <h3>系统设置</h3>
              <p>配置系统参数</p>
            </div>
            <div class="card-arrow">
              <i class="fas fa-chevron-right"></i>
            </div>
          </a>
        </div>
      </div>

      <!-- 系统状态和信息 -->
      <div class="info-sections">
        <!-- 待办事项 -->
        <div class="info-section">
          <div class="section-header">
            <h3 class="section-title">
              <i class="fas fa-tasks"></i>
              待办事项
            </h3>
            <span class="badge">{{ pendingTasks.length }}</span>
          </div>
          <div class="task-list">
            <div 
              v-for="task in pendingTasks" 
              :key="task.id"
              class="task-item"
              :class="{ urgent: task.priority === 'high' }"
            >
              <div class="task-checkbox">
                <input type="checkbox" :id="'task-' + task.id">
                <label :for="'task-' + task.id"></label>
              </div>
              <div class="task-content">
                <p class="task-text">{{ task.text }}</p>
                <span class="task-time">{{ task.time }}</span>
              </div>
              <div class="task-priority" :class="task.priority">
                {{ getPriorityText(task.priority) }}
              </div>
            </div>
            <div v-if="pendingTasks.length === 0" class="empty-tasks">
              <i class="fas fa-check-circle"></i>
              <p>暂无待办事项</p>
            </div>
          </div>
        </div>

        <!-- 系统状态 -->
        <div class="info-section">
          <div class="section-header">
            <h3 class="section-title">
              <i class="fas fa-server"></i>
              系统状态
            </h3>
          </div>
          <div class="status-list">
            <div class="status-item">
              <div class="status-indicator online"></div>
              <span class="status-label">应用服务</span>
              <span class="status-value">运行正常</span>
            </div>
            <div class="status-item">
              <div class="status-indicator online"></div>
              <span class="status-label">数据库</span>
              <span class="status-value">连接正常</span>
            </div>
            <div class="status-item">
              <div class="status-indicator online"></div>
              <span class="status-label">文件存储</span>
              <span class="status-value">可用空间 85%</span>
            </div>
            <div class="status-item">
              <div class="status-indicator warning"></div>
              <span class="status-label">缓存服务</span>
              <span class="status-value">负载较高</span>
            </div>
          </div>
        </div>
      </div>

    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, nextTick } from 'vue'
import { useRouter } from 'vue-router'
import { adminApi } from '@/apis/admin'
import { ElMessage } from 'element-plus'
const router = useRouter()
const isPageLoaded = ref(false)

// 当前日期
const currentDate = computed(() => {
  return new Date().toLocaleDateString('zh-CN', {
    year: 'numeric',
    month: 'long',
    day: 'numeric',
    weekday: 'long'
  })
})

// 统计数据
const stats = ref({
  totalUsers: 0,
  totalOrders: 0,
})
const loading = ref(false)
const loadData = async () =>{
  loading.value = true
  try {
    // 获取统计数据
    const statsRes = await adminApi.getData()
    if (statsRes.code === 1) {
      stats.value = statsRes.data
    }
  } catch (error) {
    console.error('加载用户数据失败:', error)
    ElMessage.error(`加载用户数据失败:${error}`)
  } finally {
    loading.value = false
  }
}
// 待办事项
const pendingTasks = ref([
  {
    id: 1,
    text: '审核用户"Kivin"的退款申请',
    time: '10分钟前',
    priority: 'high'
  },
  {
    id: 2,
    text: '处理系统日志归档',
    time: '今天 14:00',
    priority: 'medium'
  },
  {
    id: 3,
    text: '更新用户协议文档',
    time: '明天 09:00',
    priority: 'low'
  }
])



// 方法
const navigateTo = (path: string) => {
  router.push(path)
}

const getPriorityText = (priority: string) => {
  const priorityMap: { [key: string]: string } = {
    high: '紧急',
    medium: '重要',
    low: '一般'
  }
  return priorityMap[priority] || priority
}

// 触发页面进入动画
const triggerPageAnimation = () => {
  // 首先重置状态
  isPageLoaded.value = false
  
  // 使用 setTimeout 确保 DOM 已更新
  setTimeout(() => {
    // 触发动画
    isPageLoaded.value = true
  }, 50)
}

// 模拟数据加载
onMounted(async () => {
  console.log('管理员欢迎界面已加载')
  await loadData()
  // 确保页面完全加载后触发动画
  if (document.readyState === 'complete') {
    triggerPageAnimation()
  } else {
    window.addEventListener('load', triggerPageAnimation)
  }
})

// 确保组件显示时也触发动画（针对SPA应用的路由切换）
onMounted(() => {
  // 添加一个小的延迟，确保DOM已完全渲染
  setTimeout(triggerPageAnimation, 100)
})
</script>

<style scoped>
@import '@/assets/iconfont/iconfont.css';

/* 添加页面加载动画的关键帧 */
@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes fadeInUpDelay {
  0% {
    opacity: 0;
    transform: translateY(20px);
  }
  100% {
    opacity: 1;
    transform: translateY(0);
  }
}

.admin-welcome {
  padding: 30px;
  margin-left: 50px;
  min-height: 100vh;
  background: #f8f9fa;
  /* 初始状态 */
  opacity: 0;
  transform: translateY(30px);
  /* 添加过渡动画 */
  transition: opacity 0.8s ease-out, transform 0.8s ease-out;
}

/* 页面加载后的状态 */
.admin-welcome.page-loaded {
  opacity: 1;
  transform: translateY(0);
}

/* 为各个区块添加延迟动画 */
.welcome-header {
  animation: fadeInUpDelay 0.6s ease-out 0.1s both;
  opacity: 0;
  transform: translateY(20px);
}

.quick-actions-section {
  animation: fadeInUpDelay 0.6s ease-out 0.2s both;
  opacity: 0;
  transform: translateY(20px);
}

.info-section:nth-child(1) {
  animation: fadeInUpDelay 0.6s ease-out 0.3s both;
  opacity: 0;
  transform: translateY(20px);
}

.info-section:nth-child(2) {
  animation: fadeInUpDelay 0.6s ease-out 0.4s both;
  opacity: 0;
  transform: translateY(20px);
}


/* 确保在动画开始前元素不可见 */
.admin-welcome:not(.page-loaded) .welcome-header,
.admin-welcome:not(.page-loaded) .quick-actions-section,
.admin-welcome:not(.page-loaded) .info-section,
.admin-welcome:not(.page-loaded)  {
  opacity: 0;
  transform: translateY(20px);
}

/* 为统计卡片添加单独的入场动画 */
.quick-stats .stat-item {
  opacity: 0;
  transform: translateY(15px);
  animation: fadeInUpDelay 0.5s ease-out both;
}

.admin-welcome.page-loaded .stat-item:nth-child(1) {
  animation-delay: 0.15s;
}

.admin-welcome.page-loaded .stat-item:nth-child(2) {
  animation-delay: 0.25s;
}

.admin-welcome.page-loaded .stat-item:nth-child(3) {
  animation-delay: 0.35s;
}

.iconfont{
  padding-right: 10px;
  font-size: 35px;
}

/* 欢迎头部 */
.welcome-header {
  background: white;
  border-radius: 12px;
  padding: 30px;
  margin-bottom: 30px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
}

.header-content {
  flex: 1;
}

.welcome-title {
  margin: 0 0 10px 0;
  color: #1e3c72;
  font-size: 32px;
  font-weight: 700;
  background: linear-gradient(135deg, #1e3c72, #2a5298);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.welcome-subtitle {
  margin: 0;
  color: #6c757d;
  font-size: 16px;
  font-weight: 500;
}

.header-actions {
  margin-left: 40px;
}

.quick-stats {
  display: flex;
  gap: 20px;
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 20px;
  background: linear-gradient(135deg, #f8f9fa, #e9ecef);
  border-radius: 10px;
  min-width: 120px;
  border: 1px solid #e9ecef;
  transition: all 0.3s ease;
}

.stat-item:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.stat-item i {
  font-size: 24px;
  color: #4dabf7;
  margin-bottom: 10px;
}

.stat-item span {
  font-size: 14px;
  color: #6c757d;
  margin-bottom: 5px;
}

.stat-item strong {
  font-size: 24px;
  color: #1e3c72;
  font-weight: 700;
}

/* 主要内容区域 */
.welcome-content {
  display: flex;
  flex-direction: column;
  gap: 30px;
}

.section-title {
  color: #1e3c72;
  font-size: 20px;
  font-weight: 600;
  margin: 0 0 20px 0;
  display: flex;
  align-items: center;
  gap: 10px;
}

.section-title i {
  color: #4dabf7;
}

/* 快捷操作卡片 */
.quick-actions-section {
  background: white;
  border-radius: 12px;
  padding: 25px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
}

.action-cards {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 20px;
}
.action-card {
  display: flex;
  align-items: center;
  padding: 25px;
  background: #f8f9fa;
  border-radius: 10px;
  cursor: pointer;
  transition: all 0.3s ease;
  border: 2px solid transparent;
  position: relative;
  overflow: hidden;
}
.action-card i{
  color: #333;
}
.action-card::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  background: linear-gradient(135deg, #1e3c72, #2a5298);
  transform: scaleX(0);
  transition: transform 0.3s ease;
}

.action-card:hover {
  transform: translateY(-3px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
  border-color: #4dabf7;
  background: white;
}

.action-card:hover::before {
  transform: scaleX(1);
}

.action-card:hover .card-arrow {
  transform: translateX(5px);
  color: #4dabf7;
}


.card-content {
  flex: 1;
}

.card-content h3 {
  margin: 0 0 8px 0;
  color: #333;
  font-size: 18px;
  font-weight: 600;
}

.card-content p {
  margin: 0;
  color: #6c757d;
  font-size: 14px;
  line-height: 1.4;
}

.card-arrow {
  color: #adb5bd;
  font-size: 16px;
  transition: all 0.3s ease;
}

/* 信息区域 */
.info-sections {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
  gap: 30px;
}

.info-section {
  background: white;
  border-radius: 12px;
  padding: 25px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
}

.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.badge {
  background: #ff6b6b;
  color: white;
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 600;
}

/* 待办事项 */
.task-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.task-item {
  display: flex;
  align-items: center;
  padding: 15px;
  background: #f8f9fa;
  border-radius: 8px;
  transition: all 0.2s ease;
  border-left: 4px solid transparent;
}

.task-item:hover {
  background: #e9ecef;
  transform: translateX(5px);
}

.task-item.urgent {
  border-left-color: #ff6b6b;
  background: #fff5f5;
}

.task-checkbox {
  margin-right: 15px;
}

.task-checkbox input[type="checkbox"] {
  display: none;
}

.task-checkbox label {
  width: 20px;
  height: 20px;
  border: 2px solid #dee2e6;
  border-radius: 4px;
  cursor: pointer;
  display: block;
  position: relative;
  transition: all 0.2s ease;
}

.task-checkbox input[type="checkbox"]:checked + label {
  background: #4dabf7;
  border-color: #4dabf7;
}

.task-checkbox input[type="checkbox"]:checked + label::after {
  content: '✓';
  color: white;
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  font-size: 12px;
  font-weight: bold;
}

.task-content {
  flex: 1;
}

.task-text {
  margin: 0 0 5px 0;
  color: #333;
  font-size: 14px;
  font-weight: 500;
}

.task-time {
  color: #6c757d;
  font-size: 12px;
}

.task-priority {
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 11px;
  font-weight: 600;
  text-transform: uppercase;
}

.task-priority.high {
  background: #fff5f5;
  color: #e53e3e;
}

.task-priority.medium {
  background: #fffaf0;
  color: #dd6b20;
}

.task-priority.low {
  background: #f0fff4;
  color: #38a169;
}

.empty-tasks {
  text-align: center;
  padding: 40px 20px;
  color: #6c757d;
}

.empty-tasks i {
  font-size: 48px;
  margin-bottom: 15px;
  opacity: 0.5;
}

.empty-tasks p {
  margin: 0;
  font-size: 14px;
}

/* 系统状态 */
.status-list {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.status-item {
  display: flex;
  align-items: center;
  padding: 12px;
  background: #f8f9fa;
  border-radius: 8px;
}

.status-indicator {
  width: 12px;
  height: 12px;
  border-radius: 50%;
  margin-right: 15px;
}

.status-indicator.online {
  background: #51cf66;
  box-shadow: 0 0 0 2px rgba(81, 207, 102, 0.3);
}

.status-indicator.warning {
  background: #ffd43b;
  box-shadow: 0 0 0 2px rgba(255, 212, 59, 0.3);
}

.status-label {
  flex: 1;
  color: #333;
  font-size: 14px;
  font-weight: 500;
}

.status-value {
  color: #6c757d;
  font-size: 14px;
}



/* 响应式设计 */
@media (max-width: 1200px) {
  .info-sections {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 768px) {
  .admin-welcome {
    margin-left: 0;
    padding: 15px;
  }

  .welcome-header {
    flex-direction: column;
    gap: 20px;
  }

  .header-actions {
    margin-left: 0;
    width: 100%;
  }

  .quick-stats {
    justify-content: space-between;
  }

  .action-cards {
    grid-template-columns: 1fr;
  }

  .info-sections {
    grid-template-columns: 1fr;
  }

  .stat-item {
    min-width: 100px;
    padding: 15px;
  }

  .welcome-title {
    font-size: 24px;
  }
}

@media (max-width: 480px) {
  .quick-stats {
    flex-direction: column;
    gap: 10px;
  }

  .stat-item {
    flex-direction: row;
    justify-content: space-between;
    min-width: auto;
  }

  .stat-item i {
    margin-bottom: 0;
    margin-right: 10px;
  }

  .action-card {
    padding: 20px;
  }

  .card-icon {
    width: 50px;
    height: 50px;
    margin-right: 15px;
    font-size: 20px;
  }
}
</style>