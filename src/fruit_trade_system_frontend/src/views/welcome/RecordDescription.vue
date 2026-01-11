<template>
  <div class="record-description">
    <!-- 头部 -->
    <header class="header">
      <div class="header-content">
        <h1><i class="fas fa-apple-alt"></i> 智能水果交易系统</h1>
        <p class="subtitle">
          基于 Vue 3 + Spring Boot 的学习项目 | 非商业用途 | 仅供技术研究与学习交流
        </p>
        <div class="project-status">
          <span class="status-dot"></span>
          <span class="status-text">项目状态：学习演示版本 {{ version }}</span>
        </div>
        <div class="gowelcome" @click="GoWelcome">
          <i class="fas fa-external-link-alt"></i>
          前往浏览
        </div>
      </div>
    </header>

    <!-- 主要内容 -->
    <main class="main-content">
      <div class="container">
        <!-- 左侧主要信息 -->
        <div class="left-column">
          <!-- 项目性质说明 -->
          <section class="card">
            <h2 class="card-title">
              <i class="fas fa-info-circle"></i>
              系统备案说明
            </h2>

            <div class="info-section">
              <h3><i class="fas fa-graduation-cap"></i> 项目性质与目的</h3>
              <p>
                本系统为技术学习项目，旨在通过模拟智能水果交易业务场景，实践前后端分离开发技术栈
              </p>

              <div class="highlight-box">
                <p>
                  <i class="fas fa-exclamation-triangle"></i>
                  重要声明：本项目为个人学习项目，不涉及任何商业运营、真实交易或盈利活动，不处理真实支付信息，不与任何公司或商业实体关联。
                </p>
              </div>
            </div>
          </section>

          <!-- 功能模块说明 -->
          <section class="card">
            <h2 class="card-title">
              <i class="fas fa-cogs"></i>
              系统功能模块
            </h2>

            <div class="modules-grid">
              <div v-for="module in modules" :key="module.title" class="module-card">
                <div class="module-icon" :style="{ backgroundColor: module.color }">
                  <i :class="module.icon"></i>
                </div>
                <h3>{{ module.title }}</h3>
                <p>{{ module.description }}</p>
                <span class="module-tag">{{ module.tag }}</span>
              </div>
            </div>
          </section>
        </div>

        <!-- 右侧备案信息 -->
        <div class="right-column">
          <!-- 备案信息 -->
          <section class="card">
            <h2 class="card-title">
              <i class="fas fa-file-alt"></i>
              备案信息
            </h2>

            <div class="record-info">
              <div class="info-item">
                <span class="info-label"><i class="fas fa-calendar"></i> 创建时间</span>
                <span class="info-value">{{ createDate }}</span>
              </div>

              <div class="info-item">
                <span class="info-label"><i class="fas fa-folder"></i> 项目类型</span>
                <span class="info-value">学习项目</span>
              </div>

              <div class="info-item">
                <span class="info-label"><i class="fas fa-globe"></i> 域名用途</span>
                <span class="info-value">技术展示与学习交流</span>
              </div>
            </div>

            <div class="non-commercial-badge">
              <i class="fas fa-hand-paper"></i>
              非商业用途声明
            </div>
          </section>

          <!-- 合规性说明 -->
          <section class="card">
            <h2 class="card-title">
              <i class="fas fa-shield-alt"></i>
              合规性说明
            </h2>

            <div class="compliance-list">
              <div v-for="(item, index) in complianceItems" :key="index" class="compliance-item">
                <i class="fas fa-ban" :style="{ color: '#e74c3c' }"></i>
                <span>{{ item }}</span>
              </div>
            </div>

            <div class="legal-note">
              <p>本系统遵循相关法律法规，仅为技术学习用途，不涉及以下内容：</p>
              <ul>
                <li>政治敏感信息</li>
                <li>淫秽色情内容</li>
                <li>赌博欺诈信息</li>
                <li>暴力恐怖内容</li>
                <li>侵犯他人权益的信息</li>
              </ul>
            </div>
          </section>

          <!-- 常见问题 -->
          <section class="card">
            <h2 class="card-title">
              <i class="fas fa-question-circle"></i>
              常见问题
            </h2>

            <div class="faq-list">
              <div v-for="faq in faqs" :key="faq.question" class="faq-item">
                <div class="faq-question" @click="toggleFaq(faq)">
                  <span>{{ faq.question }}</span>
                  <i :class="['fas', faq.expanded ? 'fa-chevron-up' : 'fa-chevron-down']"></i>
                </div>
                <div v-if="faq.expanded" class="faq-answer">
                  {{ faq.answer }}
                </div>
              </div>
            </div>
          </section>
        </div>
      </div>
    </main>

    <!-- 底部 -->
    <footer class="footer">
      <div class="footer-content">
        <p>智能水果交易系统 - 学习成果展示</p>
        <p>本系统仅为技术学习与实践用途，不涉及任何公司、商业实体或盈利活动</p>
        <div class="copyright">
          © {{ currentYear }} 学习成果展示 | 仅用于域名备案说明 |
          <a
            href="https://beian.miit.gov.cn/"
            target="_blank"
            rel="noopener noreferrer"
            style="color: inherit; text-decoration: none"
          >
            陕ICP备2025085247号-1
          </a>
        </div>
      </div>
    </footer>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'

// 组件状态
const version = ref('v1.0.0')
const currentYear = ref(new Date().getFullYear())
const createDate = ref('2025年12月')
const expandedFaq = ref(null)
import { useRouter } from 'vue-router'
const router = useRouter()

// 功能模块数据
const modules = ref([
  {
    title: '水果智能识别',
    description: '基于图像识别的学习算法，演示水果分类与质量检测',
    icon: 'fas fa-search',
    color: '#2ecc71',
    tag: 'AI学习模块',
  },
  {
    title: '价格趋势分析',
    description: '模拟水果市场价格数据，展示数据可视化技术',
    icon: 'fas fa-chart-line',
    color: '#3498db',
    tag: '数据分析模块',
  },
  {
    title: '模拟交易系统',
    description: '完整的购物车与订单流程，用于前后端交互实践',
    icon: 'fas fa-shopping-cart',
    color: '#9b59b6',
    tag: '业务逻辑模块',
  },
  {
    title: '用户管理系统',
    description: '用户注册、登录、权限控制等完整用户体系',
    icon: 'fas fa-users',
    color: '#e74c3c',
    tag: '安全认证模块',
  },
  {
    title: '后台数据管理',
    description: '使用统计接口模拟管理，展示前后端分离架构',
    icon: 'fas fa-database',
    color: '#f39c12',
    tag: '数据管理模块',
  },
  {
    title: '移动端适配',
    description: '响应式设计，支持PC、平板、手机等多端访问',
    icon: 'fas fa-mobile-alt',
    color: '#1abc9c',
    tag: '响应式模块',
  },
])

// 合规性说明
const complianceItems = ref([
  '不涉及任何企业信息或商业标识',
  '不提供真实交易或支付功能',
  '不收集用户敏感信息或隐私数据',
  '不发布任何广告或推广内容',
  '不关联任何第三方商业服务',
  '不存储真实交易数据',
])

// 常见问题
const faqs = ref([
  {
    question: '这个系统是真实的交易平台吗？',
    answer:
      '不是。这是纯学习项目，所有数据均为模拟，不涉及真实交易。系统仅用于演示前后端技术实现。',
    expanded: false,
  },
  {
    question: '项目是否涉及盈利或商业活动？',
    answer: '项目完全免费，无任何盈利模式或商业计划。所有代码开源，仅供学习参考。',
    expanded: false,
  },
  {
    question: '可以用于商业用途或二次开发吗？',
    answer: '不可以。本项目基于MIT开源协议，但明确声明仅供学习使用，不授予任何商业使用许可。',
    expanded: false,
  },
])

// 方法
const toggleFaq = (faq) => {
  faq.expanded = !faq.expanded
}
const GoWelcome = () => {
  router.push('/welcome')
}
// 生命周期
onMounted(() => {
  console.log('智能水果交易系统备案页面已加载')
  console.log('项目性质：Vue3 + SpringBoot 全栈学习项目，非商业用途')
})
</script>

<style scoped>
.record-description {
  min-height: 100vh;
  background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
  font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
  color: #333;
}

/* 头部样式 */
.header {
  background: linear-gradient(135deg, #2c9c6e 0%, #27ae60 100%);
  color: white;
  padding: 3rem 1rem;
  text-align: center;
  box-shadow: 0 4px 20px rgba(39, 174, 96, 0.2);
  position: relative;
}

.header-content h1 {
  font-size: 2.8rem;
  margin-bottom: 1rem;
  font-weight: 700;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 1rem;
}

.header-content h1 i {
  font-size: 2.5rem;
  color: #fff;
}

.subtitle {
  font-size: 1.2rem;
  opacity: 0.9;
  max-width: 800px;
  margin: 0 auto 1.5rem;
  line-height: 1.6;
}

.project-status {
  display: inline-flex;
  align-items: center;
  background: rgba(255, 255, 255, 0.15);
  padding: 0.5rem 1.5rem;
  border-radius: 50px;
  backdrop-filter: blur(10px);
  font-weight: 600;
  margin-bottom: 1.5rem;
}

/* 前往浏览按钮样式 */
.gowelcome {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 0.75rem;
  background: linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
  color: #2c9c6e;
  padding: 0.85rem 2.5rem;
  border-radius: 50px;
  font-weight: 700;
  font-size: 1.1rem;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow:
    0 6px 20px rgba(255, 255, 255, 0.2),
    0 4px 15px rgba(44, 156, 110, 0.3);
  border: 2px solid rgba(255, 255, 255, 0.5);
  margin-top: 0.5rem;
  text-decoration: none;
  min-width: 180px;
}

.gowelcome:hover {
  transform: translateY(-3px);
  box-shadow:
    0 10px 25px rgba(255, 255, 255, 0.3),
    0 8px 20px rgba(44, 156, 110, 0.4);
  background: linear-gradient(135deg, #ffffff 0%, #ffffff 100%);
  color: #238c5a;
  border-color: rgba(255, 255, 255, 0.8);
}

.gowelcome:active {
  transform: translateY(-1px);
  box-shadow:
    0 4px 15px rgba(255, 255, 255, 0.2),
    0 2px 10px rgba(44, 156, 110, 0.3);
}

.gowelcome i {
  font-size: 1.2rem;
  transition: transform 0.3s ease;
}

.gowelcome:hover i {
  transform: translateX(3px);
}

.status-dot {
  width: 10px;
  height: 10px;
  background: #2ecc71;
  border-radius: 50%;
  margin-right: 0.75rem;
  animation: pulse 2s infinite;
}

@keyframes pulse {
  0% {
    opacity: 1;
  }
  50% {
    opacity: 0.5;
  }
  100% {
    opacity: 1;
  }
}

/* 主要内容区域 */
.main-content {
  padding: 2rem 1rem;
  max-width: 1400px;
  margin: 0 auto;
}

.container {
  display: grid;
  grid-template-columns: 2fr 1fr;
  gap: 2rem;
}

@media (max-width: 1024px) {
  .container {
    grid-template-columns: 1fr;
  }
}

/* 卡片样式 */
.card {
  background: white;
  border-radius: 16px;
  padding: 2rem;
  margin-bottom: 2rem;
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
  transition:
    transform 0.3s ease,
    box-shadow 0.3s ease;
}

.card:hover {
  box-shadow: 0 15px 40px rgba(0, 0, 0, 0.12);
}

.card-title {
  color: #2c9c6e;
  font-size: 1.8rem;
  margin-bottom: 1.5rem;
  padding-bottom: 1rem;
  border-bottom: 2px solid #eef8f4;
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.card-title i {
  font-size: 1.5rem;
}

/* 信息区域样式 */
.info-section {
  margin-bottom: 2rem;
}

.info-section h3 {
  color: #2c9c6e;
  font-size: 1.4rem;
  margin-bottom: 1rem;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.highlight-box {
  background: #f0f9f5;
  border-left: 5px solid #2c9c6e;
  padding: 1.5rem;
  border-radius: 0 8px 8px 0;
  margin: 1.5rem 0;
}

.highlight-box p {
  color: #2c9c6e;
  font-weight: 600;
  line-height: 1.6;
  margin: 0;
}

/* 技术列表 */
.tech-list {
  list-style: none;
  padding: 1rem 0;
  margin: 0;
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
  gap: 0.75rem;
}

.tech-list li {
  padding: 0.5rem 0;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.tech-list li i {
  color: #2c9c6e;
}

/* 架构网格 */
.architecture-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 1.5rem;
  margin-top: 1.5rem;
}

.arch-item {
  padding: 1.5rem;
  border-radius: 12px;
  background: #f8f9fa;
  border: 2px solid #e9ecef;
}

.arch-item.frontend {
  border-color: #2ecc71;
}

.arch-item.backend {
  border-color: #3498db;
}

.arch-item h4 {
  font-size: 1.2rem;
  margin-bottom: 1rem;
  color: #2c3e50;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.arch-item ul {
  list-style: none;
  padding: 0;
  margin: 0;
}

.arch-item li {
  padding: 0.5rem 0;
  border-bottom: 1px dashed #dee2e6;
}

.arch-item li:last-child {
  border-bottom: none;
}

/* 模块网格 */
.modules-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 1.5rem;
  margin-top: 1.5rem;
}

.module-card {
  background: #f8f9fa;
  padding: 1.5rem;
  border-radius: 12px;
  border: 2px solid #e9ecef;
  transition: all 0.3s ease;
  position: relative;
}

.module-card:hover {
  transform: translateY(-3px);
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
}

.module-icon {
  width: 60px;
  height: 60px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 1rem;
  color: white;
  font-size: 1.5rem;
}

.module-card h3 {
  color: #2c3e50;
  margin-bottom: 0.75rem;
  font-size: 1.2rem;
}

.module-card p {
  color: #666;
  font-size: 0.95rem;
  line-height: 1.5;
  margin-bottom: 1rem;
}

.module-tag {
  display: inline-block;
  background: #e9ecef;
  color: #495057;
  padding: 0.25rem 0.75rem;
  border-radius: 20px;
  font-size: 0.85rem;
  font-weight: 600;
}

/* 备案信息 */
.record-info {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.info-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0.75rem 0;
  border-bottom: 1px solid #e9ecef;
}

.info-item:last-child {
  border-bottom: none;
}

.info-label {
  font-weight: 600;
  color: #495057;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.info-value {
  color: #666;
  text-align: right;
}

.github-link {
  color: #2c9c6e;
  text-decoration: none;
  font-weight: 600;
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  transition: color 0.3s ease;
}

.github-link:hover {
  color: #27ae60;
}

/* 非商业用途徽章 */
.non-commercial-badge {
  background: linear-gradient(135deg, #e74c3c, #c0392b);
  color: white;
  padding: 1rem;
  border-radius: 12px;
  text-align: center;
  font-weight: 700;
  margin-top: 2rem;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.75rem;
  font-size: 1.1rem;
  box-shadow: 0 4px 15px rgba(231, 76, 60, 0.3);
}

/* 合规性列表 */
.compliance-list {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
  margin-bottom: 1.5rem;
}

.compliance-item {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  padding: 0.5rem;
  background: #f8f9fa;
  border-radius: 8px;
}

.legal-note {
  background: #fff8e1;
  padding: 1.5rem;
  border-radius: 12px;
  border: 1px solid #ffe082;
}

.legal-note p {
  color: #e65100;
  font-weight: 600;
  margin-bottom: 1rem;
}

.legal-note ul {
  padding-left: 1.5rem;
  margin: 0;
}

.legal-note li {
  color: #666;
  margin-bottom: 0.5rem;
}

/* 常见问题 */
.faq-list {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.faq-item {
  border: 1px solid #e9ecef;
  border-radius: 12px;
  overflow: hidden;
}

.faq-question {
  padding: 1.25rem;
  background: #f8f9fa;
  display: flex;
  justify-content: space-between;
  align-items: center;
  cursor: pointer;
  font-weight: 600;
  color: #2c3e50;
  transition: background-color 0.3s ease;
}

.faq-question:hover {
  background: #e9ecef;
}

.faq-answer {
  padding: 1.25rem;
  background: white;
  color: #666;
  line-height: 1.6;
  border-top: 1px solid #e9ecef;
}

/* 页脚样式 */
.footer {
  background: #2c3e50;
  color: white;
  padding: 3rem 1rem;
  text-align: center;
}

.footer-content {
  max-width: 800px;
  margin: 0 auto;
}

.footer-content p {
  margin-bottom: 1rem;
  opacity: 0.9;
  line-height: 1.6;
}

.copyright {
  margin-top: 2rem;
  padding-top: 1.5rem;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
  opacity: 0.7;
  font-size: 0.9rem;
}

.contact-info {
  margin-top: 1rem;
  opacity: 0.8;
}

.contact-info a {
  color: #2ecc71;
  text-decoration: none;
  font-weight: 600;
}

.contact-info a:hover {
  text-decoration: underline;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .header-content h1 {
    font-size: 2rem;
    flex-direction: column;
    gap: 0.5rem;
  }

  .container {
    gap: 1rem;
  }

  .card {
    padding: 1.5rem;
  }

  .card-title {
    font-size: 1.5rem;
  }

  .modules-grid,
  .architecture-grid {
    grid-template-columns: 1fr;
  }

  .tech-list {
    grid-template-columns: 1fr;
  }

  .gowelcome {
    padding: 0.75rem 2rem;
    font-size: 1rem;
    min-width: 160px;
  }
}

/* 在超小屏幕上的适配 */
@media (max-width: 480px) {
  .gowelcome {
    padding: 0.65rem 1.75rem;
    font-size: 0.95rem;
    min-width: 140px;
  }
}
</style>