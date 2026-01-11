<template>
  <div class="ai-services-page">
    <!-- 导航栏 -->
    <header class="ai-header">
      <div class="header-container">
        <div class="logo">
          <span class="ai-icon">🤖</span>
          <div>
            <h1>水果驿站AI智能服务</h1>
            <p class="tagline">AI赋能，智享新鲜水果</p>
          </div>
        </div>
        <nav class="nav-menu">
          <router-link to="/" class="nav-link">Welcome</router-link>
          <router-link to="/home" class="nav-link go-shopping">
            前往商城
            <svg class="cart-icon" viewBox="0 0 24 24" fill="none">
              <path d="M6 2L3 6V20C3 20.5304 3.21071 21.0391 3.58579 21.4142C3.96086 21.7893 4.46957 22 5 22H19C19.5304 22 20.0391 21.7893 20.4142 21.4142C20.7893 21.0391 21 20.5304 21 20V6L18 2H6Z" stroke="currentColor" stroke-width="2"/>
              <path d="M16 10C16 12.2091 14.2091 14 12 14C9.79086 14 8 12.2091 8 10" stroke="currentColor" stroke-width="2"/>
            </svg>
          </router-link>
        </nav>
      </div>
    </header>

    <!-- AI服务介绍横幅 -->
    <section class="ai-hero">
      <div class="hero-container">
        <div class="hero-content">
          <h2 class="hero-title">
            探索AI如何<span class="gradient-text">变革</span>您的水果体验
          </h2>
          <p class="hero-description">
            我们整合了6项先进的AI/智能技术，为您提供前所未有的智能水果购物和管理体验
          </p>
          <div class="ai-stats">
            <div class="stat-item">
              <div class="stat-number">6</div>
              <div class="stat-label">项智能功能</div>
            </div>
            <div class="stat-item">
              <div class="stat-number">99.2%</div>
              <div class="stat-label">识别准确率</div>
            </div>
            <div class="stat-item">
              <div class="stat-number">24/7</div>
              <div class="stat-label">智能服务</div>
            </div>
          </div>
        </div>
        <div class="hero-visual">
          <div class="ai-brain">
            <div class="brain-core">
              <div class="core-glow"></div>
            </div>
            <div class="data-node node1">💬</div>
            <div class="data-node node3">📦</div>
            <div class="data-node node4">⚖️</div>
            <div class="data-node node5">🔍</div>
            <div class="data-node node6">📸</div>
            <div class="data-node node7">✅</div>
          </div>
        </div>
      </div>
    </section>

    <!-- AI功能网格 -->
    <section class="ai-features">
      <div class="container">
        <h2 class="section-title">我们的<span class="highlight">智能</span>功能</h2>
        <p class="section-subtitle">探索6项革命性的智能技术如何提升您的水果购物体验</p>
        
        <div class="features-grid">
          <FeatureCard 
            v-for="feature in features"
            :key="feature.id"
            :feature="feature"
            @click="showFeatureDetail(feature)"
          />
        </div>
      </div>
    </section>

    <!-- AI工作流程 -->
    <section class="ai-workflow">
      <div class="container">
        <h2 class="section-title">AI智能<span class="highlight">工作流</span></h2>
        <div class="workflow-steps">
          <div class="step" v-for="(step, index) in workflowSteps" :key="step.id">
            <div class="step-number">{{ index + 1 }}</div>
            <div class="step-icon">{{ step.icon }}</div>
            <h3>{{ step.title }}</h3>
            <p>{{ step.description }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- AI优势展示 -->
    <section class="ai-benefits">
      <div class="container">
        <h2 class="section-title">AI带来的<span class="highlight">优势</span></h2>
        <div class="benefits-grid">
          <div class="benefit-card">
            <div class="benefit-icon">⏱️</div>
            <h3>节省时间</h3>
            <p>AI自动处理繁琐任务，让您专注于更重要的事情</p>
          </div>
          <div class="benefit-card">
            <div class="benefit-icon">💰</div>
            <h3>降低成本</h3>
            <p>智能预测和优化，减少浪费，提升效率</p>
          </div>
          <div class="benefit-card">
            <div class="benefit-icon">🎯</div>
            <h3>提升精准度</h3>
            <p>AI分析比人工更精准，减少错误决策</p>
          </div>
          <div class="benefit-card">
            <div class="benefit-icon">📊</div>
            <h3>数据驱动</h3>
            <p>基于大数据分析，提供科学决策支持</p>
          </div>
        </div>
      </div>
    </section>

    <!-- AI技术栈 -->
    <section class="ai-tech-stack">
      <div class="container">
        <h2 class="section-title">支持的<span class="highlight">技术</span>栈</h2>
        <div class="tech-grid">
          <div class="tech-item">
            <div class="tech-icon">🧠</div>
            <h3>深度学习</h3>
            <p>基于ResNet、YOLO等先进模型</p>
          </div>
          <div class="tech-item">
            <div class="tech-icon">📈</div>
            <h3>预测分析</h3>
            <p>LSTM、Prophet时间序列预测</p>
          </div>
          <div class="tech-item">
            <div class="tech-icon">🔤</div>
            <h3>自然语言处理</h3>
            <p>最新优秀模型，理解您的需求</p>
          </div>
          <div class="tech-item">
            <div class="tech-icon">👁️</div>
            <h3>计算机视觉</h3>
            <p>图像识别与分析技术</p>
          </div>
        </div>
      </div>
    </section>

    <!-- 开始体验 -->
    <section class="ai-cta">
      <div class="container">
        <div class="cta-content">
          <h2>准备好体验AI智能服务了吗？</h2>
          <p>立即加入水果驿站，享受人工智能带来的便利</p>
          <div class="cta-buttons">
            <router-link to="/home" class="primary-btn">
              <span>前往商城体验</span>
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor">
                <path d="M5 12H19M19 12L12 5M19 12L12 19" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
              </svg>
            </router-link>
            <router-link to="/" class="secondary-btn">
              Welcome
            </router-link>
          </div>
        </div>
      </div>
    </section>

    <!-- AI功能详情模态框 -->
    <AIFeatureDetail 
      v-if="selectedFeature"
      :feature="selectedFeature"
      @close="selectedFeature = null"
    />
  </div>
</template>

<script setup>
import { ref } from 'vue'
import FeatureCard from '@/components/ai/FeatureCard.vue'
import AIFeatureDetail from '@/components/ai/AIFeatureDetail.vue'

const selectedFeature = ref(null)

const features = [
  {
    id: 1,
    icon: '💬',
    title: '果宝AI对话',
    description: '智能对话机器人，理解您的需求并推荐合适商品',
    color: '#FF6B6B',
    category: '客户服务',
    details: {
      description: '果宝AI是我们基于最新技术开发的智能对话助手，能够理解自然语言，回答关于水果的各种问题，并根据您的口味、预算和需求推荐最合适的水果商品。',
      capabilities: [
        '自然语言对话交流',
        '个性化商品推荐',
        '营养咨询与搭配建议',
        '购买历史分析'
      ],
      benefits: [
        '7x24小时在线服务',
        '减少人工客服压力',
        '提升客户满意度',
        '增加交叉销售机会'
      ],
      example: '用户："我想买些适合孕妇吃的水果" → 果宝AI："您好！推荐富含叶酸的猕猴桃、补充维生素C的橙子和富含铁的樱桃..."'
    }
  },
  {
    id: 2,
    icon: '📦',
    title: '智能仓库管理提醒',
    description: '智能监控库存，自动提醒补货和保鲜',
    color: '#FFD166',
    category: '仓储管理',
    details: {
      description: '利用物联网传感器和AI算法实时监控仓库温湿度、库存数量和水果新鲜度，自动发送提醒，确保库存最优管理。',
      capabilities: [
        '库存实时监控',
        '保质期预警',
        '温湿度异常提醒',
        '自动补货建议'
      ],
      benefits: [
        '减少损耗浪费',
        '确保水果新鲜度',
        '优化库存周转',
        '自动化管理'
      ],
      example: '系统检测到香蕉库存低于安全线且保存时间即将到期，自动发送补货和处理提醒'
    }
  },
  {
    id: 3,
    icon: '⚖️',
    title: '智能对比评估',
    description: '智能比较相似商品，给出购买建议',
    color: '#06D6A0',
    category: '购物助手',
    details: {
      description: '系统分析相似水果的价格、品质、产地、口感等维度，进行多维度对比，为用户提供客观的购买建议。',
      capabilities: [
        '多维度商品对比',
        '性价比分析',
        '个性化推荐算法',
        '用户评价分析'
      ],
      benefits: [
        '帮助用户做出明智选择',
        '提升购物满意度',
        '减少退货率',
        '增强用户信任'
      ],
      example: '对比三个不同产地的芒果：价格、甜度、纤维含量、用户评分等，推荐最适合的一款'
    }
  },
  {
    id: 4,
    icon: '🔍',
    title: 'AI智能识别种类',
    description: '上架时自动识别水果种类，无需手动选择',
    color: '#118AB2',
    category: '商品管理',
    details: {
      description: '上传水果图片，AI自动识别水果种类、品种和产地，自动填写商品信息，大幅简化上架流程。',
      capabilities: [
        '150+种水果识别',
        '品种细分识别',
        '产地特征分析',
        '自动分类标签'
      ],
      benefits: [
        '减少人工操作时间',
        '提高分类准确性',
        '统一商品标准',
        '提升上架效率'
      ],
      example: '上传苹果图片 → AI识别为"山东红富士苹果"，自动填写相关信息'
    }
  },
  {
    id: 5,
    icon: '📸',
    title: 'AI图片质量分析',
    description: '智能分析水果图片，给出质量评估参考',
    color: '#EF476F',
    category: '品质控制',
    details: {
      description: '通过计算机视觉技术分析水果的外观特征，评估大小、颜色、瑕疵等，提供客观的质量评分和分级建议。',
      capabilities: [
        '外观瑕疵检测',
        '颜色成熟度分析',
        '大小规格测量',
        '自动质量分级'
      ],
      benefits: [
        '客观质量评估',
        '减少主观偏差',
        '标准化质量管控',
        '提升商品一致性'
      ],
      example: '分析苹果图片：大小85mm、颜色均匀度95%、瑕疵面积2% → 品相优秀'
    }
  },
  {
    id: 6,
    icon: '✅',
    title: 'AI描述一致性检查',
    description: '验证图片与描述是否匹配，减少纠纷',
    color: '#7209B7',
    category: '合规审查',
    details: {
      description: 'AI对比商品图片和文字描述，检查是否存在不一致之处，确保商品信息准确，减少售后纠纷。',
      capabilities: [
        '图文一致性验证',
        '夸大宣传检测',
        '规格参数校验',
        '合规性检查'
      ],
      benefits: [
        '减少描述错误',
        '降低售后纠纷',
        '提升平台信誉',
        '合规风险控制'
      ],
      example: '描述写"大果5斤装"，但图片显示中等大小 → AI标记不一致需要审核'
    }
  }
]

const workflowSteps = [
  {
    id: 1,
    icon: '📱',
    title: '用户交互',
    description: '用户通过多种方式与AI系统交互'
  },
  {
    id: 2,
    icon: '🧠',
    title: 'AI处理',
    description: 'AI系统分析需求并处理数据'
  },
  {
    id: 3,
    icon: '📊',
    title: '数据分析',
    description: '整合多维度数据进行深度分析'
  },
  {
    id: 4,
    icon: '💡',
    title: '智能决策',
    description: '基于分析结果生成智能建议'
  },
  {
    id: 5,
    icon: '✅',
    title: '结果呈现',
    description: '以直观方式呈现给用户'
  }
]

const showFeatureDetail = (feature) => {
  selectedFeature.value = feature
}
</script>

<style scoped>
.ai-services-page {
  min-height: 100vh;
  background: linear-gradient(180deg, #f8f9ff 0%, #ffffff 100%);
}

.ai-header {
  background: rgba(255, 255, 255, 0.95);
  backdrop-filter: blur(10px);
  position: sticky;
  top: 0;
  z-index: 1000;
  box-shadow: 0 2px 20px rgba(0, 0, 0, 0.05);
  border-bottom: 1px solid rgba(0, 0, 0, 0.05);
  
}

.header-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 1.5rem 2rem;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.logo {
  display: flex;
  align-items: center;
  gap: 1rem;
}

.ai-icon {
  font-size: 3rem;
  animation: pulse 2s infinite;
}

.logo h1 {
  font-size: 1.6rem;
  background: linear-gradient(90deg, #667eea 1.49%, #4ba29b 100%);
  background-clip: text;
  -webkit-background-clip: text;
  color: transparent;
  -webkit-text-fill-color: transparent;
  font-weight: 700;
  margin-bottom: 0.25rem;
}

.tagline {
  color: #333;
  font-size: 0.9rem;
  font-weight: 500;
}

.nav-menu {
  display: flex;
  gap: 1.5rem;
  align-items: center;
}

.nav-link {
  color: #555;
  text-decoration: none;
  font-weight: 500;
  padding: 0.5rem 1rem;
  border-radius: 25px;
  transition: all 0.3s ease;
}

.nav-link:hover {
  color: #667eea;
}

.go-shopping {
  background: linear-gradient(135deg, #667eea 0%, #4ba29b 100%);
  color: white !important;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.go-shopping:hover {
  transform: translateY(-2px);
  box-shadow: 0 10px 20px rgba(102, 126, 234, 0.2);
}

.cart-icon {
  width: 18px;
  height: 18px;
}

/* 横幅区域 */
.ai-hero {
  padding: 6rem 2rem;
  background: linear-gradient(90deg, #667eea, #4ba29b);
  color: #333;
  position: relative;
  overflow: hidden;

}

.hero-container {
  max-width: 1200px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 4rem;
  align-items: center;
  position: relative;
  z-index: 2;
}

.hero-title {
  font-size: 3.5rem;
  line-height: 1.2;
  margin-bottom: 1.5rem;
}

.gradient-text {
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
  background-clip: text;
  -webkit-background-clip: text;
  color: transparent;
  -webkit-text-fill-color: transparent;
}

.hero-description {
  font-size: 1.2rem;
  opacity: 0.9;
  margin-bottom: 2.5rem;
  line-height: 1.6;
  color:#444
}

.ai-stats {
  display: flex;
  gap: 3rem;
}

.stat-item {
  text-align: center;
}

.stat-number {
  font-size: 2.5rem;
  font-weight: 700;
  margin-bottom: 0.5rem;
}

.stat-label {
  font-size: 0.9rem;
  opacity: 0.8;
}

/* AI大脑动画 */
.hero-visual {
  display: flex;
  justify-content: center;
  align-items: center;
}

.ai-brain {
  position: relative;
  width: 300px;
  height: 300px;
}

.brain-core {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 120px;
  height: 120px;
  background: rgba(255, 255, 255, 0.1);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
}

.core-glow {
  width: 60px;
  height: 60px;
  background: white;
  border-radius: 50%;
  animation: glow 2s infinite alternate;
}

.data-node {
  position: absolute;
  width: 60px;
  height: 60px;
  background: white;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.8rem;
  box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
  animation: orbit 20s linear infinite;
}

.node1 { top: 10%; left: 10%; animation-delay: 0s; }
.node2 { top: 10%; right: 10%; animation-delay: -5s; }
.node3 { bottom: 10%; right: 10%; animation-delay: -10s; }
.node4 { bottom: 20%; right: 15%; animation-delay: -12s; }
.node5 { top: 50%; left: 0%; transform: translateY(-50%); animation-delay: -2.5s; }
.node6 { top: 0%; left: 10%; transform: translateY(-10%); animation-delay: -1s; }

@keyframes glow {
  0% { box-shadow: 0 0 20px rgba(255, 255, 255, 0.5); }
  100% { box-shadow: 0 0 40px rgba(255, 255, 255, 0.8), 0 0 60px rgba(255, 255, 255, 0.3); }
}

@keyframes orbit {
  0% { transform: rotate(0deg) translateX(150px) rotate(0deg); }
  100% { transform: rotate(360deg) translateX(150px) rotate(-360deg); }
}

@keyframes pulse {
  0%, 100% { transform: scale(1); }
  50% { transform: scale(1.1); }
}

/* 功能区域 */
.ai-features {
  padding: 6rem 2rem;
  background: var(--bg-main);
}

.container {
  max-width: 1200px;
  margin: 0 auto;
}

.section-title {
  text-align: center;
  font-size: 2.5rem;
  color: #333;
  margin-bottom: 1rem;
}

.highlight {
  color: #667eea;
}

.section-subtitle {
  text-align: center;
  color:#666;
  font-size: 1.1rem;
  margin-bottom: 4rem;
}

.features-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 2rem;
  margin-bottom: 4rem;
}

/* 工作流程 */
.ai-workflow {
  padding: 5rem 2rem;
  background: #fff;
}

.workflow-steps {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-top: 3rem;
  position: relative;
}

.workflow-steps::before {
  content: '';
  position: absolute;
  top: 40px;
  left: 10%;
  right: 10%;
  height: 3px;
  background: linear-gradient(90deg, #667eea, #4ba29b);
  z-index: 1;
}

.step {
  text-align: center;
  position: relative;
  z-index: 2;
  flex: 1;
  padding: 0 1rem;
}

.step-number {
  width: 50px;
  height: 50px;
  background: white;
  border: 3px solid #667eea;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
  color: #667eea;
  margin: 0 auto 1rem;
}

.step-icon {
  font-size: 2.5rem;
  margin-bottom: 1rem;
}

.step h3 {
  font-size: 1.2rem;
  margin-bottom: 0.5rem;
  color: #333;
}

.step p {
  color: #666;
  font-size: 0.9rem;
  line-height: 1.4;
}

/* 优势展示 */
.ai-benefits {
  padding: 5rem 2rem;
  background: var(--bg-main);
}

.benefits-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 2rem;
  margin-top: 3rem;
}

.benefit-card {
  text-align: center;
  padding: 2rem;
  background: #f8f9ff;
  border-radius: 15px;
  transition: all 0.3s ease;
}

.benefit-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 20px 40px rgba(102, 126, 234, 0.1);
}

.benefit-icon {
  font-size: 3rem;
  margin-bottom: 1rem;
}

.benefit-card h3 {
  font-size: 1.3rem;
  margin-bottom: 0.75rem;
  color: #333;
}

.benefit-card p {
  color: #666;
  line-height: 1.5;
}

/* 技术栈 */
.ai-tech-stack {
  padding: 5rem 2rem;
  background: #fff;
}

.tech-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 2rem;
  margin-top: 3rem;
}

.tech-item {
  text-align: center;
  padding: 2rem;
  background: var(--bg-main);
  border-radius: 15px;
  transition: all 0.3s ease;
}

.tech-item:hover {
  transform: translateY(-5px);
  box-shadow: 0 20px 40px rgba(0, 0, 0, 0.05);
}

.tech-icon {
  font-size: 3rem;
  margin-bottom: 1rem;
}

.tech-item h3 {
  font-size: 1.3rem;
  margin-bottom: 0.75rem;
  color: #333;
}

.tech-item p {
  color: #666;
  line-height: 1.5;
}

/* CTA区域 */
.ai-cta {
  padding: 6rem 2rem;
  background: linear-gradient(135deg, #667eea 0%, #4ba29b 100%);
  color: white;
  text-align: center;
}

.cta-content h2 {
  font-size: 2.5rem;
  margin-bottom: 1rem;
}

.cta-content p {
  font-size: 1.2rem;
  opacity: 0.9;
  margin-bottom: 2.5rem;
}

.cta-buttons {
  display: flex;
  gap: 1rem;
  justify-content: center;
  flex-wrap: wrap;
}

.primary-btn, .secondary-btn {
  padding: 1rem 2rem;
  border-radius: 30px;
  text-decoration: none;
  font-weight: 600;
  transition: all 0.3s ease;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 0.5rem;
}

.primary-btn {
  background: white;
  color: #667eea;
}

.primary-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15);
}

.secondary-btn {
  border: 2px solid white;
  color: white;
}

.secondary-btn:hover {
  background: rgba(255, 255, 255, 0.1);
}

.primary-btn svg {
  width: 20px;
  height: 20px;
}

/* 响应式设计 */
@media (max-width: 992px) {
  .hero-container {
    grid-template-columns: 1fr;
    text-align: center;
    gap: 3rem;
  }
  
  .hero-title {
    font-size: 2.8rem;
  }
  
  .workflow-steps {
    flex-direction: column;
    gap: 3rem;
  }
  
  .workflow-steps::before {
    display: none;
  }
}

@media (max-width: 768px) {
  .header-container {
    flex-direction: column;
    gap: 1rem;
  }
  
  .nav-menu {
    width: 100%;
    justify-content: center;
  }
  
  .hero-title {
    font-size: 2.2rem;
  }
  
  .ai-stats {
    flex-direction: column;
    gap: 1.5rem;
  }
  
  .section-title {
    font-size: 2rem;
  }
}
</style>