<template>
  <footer class="fruit-footer">
    <!-- 主要内容区域 -->
    <div class="footer-main">
      <el-row :gutter="30">
        <!-- 平台介绍 -->
        <el-col :xs="24" :sm="12" :md="6">
          <div class="footer-section">
            <h3 class="section-title">
              <i class="icon-apple"></i>
              水果驿站
            </h3>
            <p class="section-desc">
              致力于为您提供最新鲜、最优质的水果，从果园直接到您的手中，保证每一口都是自然的味道。
            </p>
            <div class="social-links">
              <el-link underline="never" class="social-link">
                <i class="icon-wechat"></i>
              </el-link>
              <el-link underline="never" class="social-link">
                <i class="icon-weibo"></i>
              </el-link>
              <el-link underline="never" class="social-link">
                <i class="icon-qq"></i>
              </el-link>
              <el-link underline="never" class="social-link">
                <i class="icon-douban"></i>
              </el-link>
            </div>
          </div>
        </el-col>

        <!-- 快速链接 -->
        <el-col :xs="12" :sm="6" :md="4">
          <div class="footer-section">
            <h3 class="section-title">快速链接</h3>
            <ul class="link-list">
              <li v-for="link in quickLinks" :key="link.name">
                <el-link underline="never" class="footer-link">
                  <i class="el-icon-arrow-right"></i>
                  {{ link.name }}
                </el-link>
              </li>
            </ul>
          </div>
        </el-col>

        <!-- 平台服务 -->
        <el-col :xs="12" :sm="6" :md="4">
          <div class="footer-section">
            <h3 class="section-title">平台服务</h3>
            <ul class="link-list">
              <li v-for="service in services" :key="service.name">
                <el-link underline="never" class="footer-link">
                  <i class="el-icon-arrow-right"></i>
                  {{ service.name }}
                </el-link>
              </li>
            </ul>
          </div>
        </el-col>

        <!-- 联系我们 -->
        <el-col :xs="24" :sm="12" :md="10">
          <div class="footer-section">
            <h3 class="section-title">联系我们</h3>
            <div class="contact-info">
              <div class="contact-item">
                <i class="el-icon-location-information"></i>
                <span>湖南省长沙市岳麓区桔子洲街道</span>
              </div>
              <div class="contact-item">
                <i class="el-icon-phone"></i>
                <span>400-888-9999</span>
              </div>
              <div class="contact-item">
                <i class="el-icon-message"></i>
                <span>jsgroup@fruitrade.com</span>
              </div>
              <div class="contact-item">
                <i class="el-icon-time"></i>
                <span>周一至周日 8:00-22:00</span>
              </div>
            </div>
          </div>
        </el-col>
      </el-row>
    </div>

    <!-- 底部版权信息 -->
    <div class="footer-bottom">
      <el-divider />
      <div class="copyright-container">
        <div class="copyright">
          <span
            >© 2025 智能水果交易系统 - 学习成果展示 |
            <a
              href="https://beian.miit.gov.cn/"
              target="_blank"
              rel="noopener noreferrer"
              style="color: inherit; text-decoration: none"
            >
              陕ICP备2025085247号-1
            </a>
          </span>
        </div>
        <div class="legal-links">
          <el-link underline="never" class="legal-link">隐私政策</el-link>
          <el-divider direction="vertical" />
          <el-link underline="never" class="legal-link">使用条款</el-link>
          <el-divider direction="vertical" />
          <el-link underline="never" class="legal-link">法律声明</el-link>
          <el-divider direction="vertical" />
          <el-link underline="never" class="legal-link">网站地图</el-link>
        </div>
      </div>
    </div>
    <!-- 装饰性水果图标 -->
    <div class="fruit-decoration apple">
      <i class="icon-apple-large"></i>
    </div>
    <div class="fruit-decoration orange">
      <i class="icon-orange"></i>
    </div>
  </footer>
</template>

<script setup>
import { ref } from 'vue'

// 快速链接数据
const quickLinks = ref([
  { name: '首页' },
  { name: '水果商城' },
  { name: '当季特惠' },
  { name: '果园直供' },
  { name: '会员中心' },
])

// 平台服务数据
const services = ref([
  { name: '配送说明' },
  { name: '售后服务' },
  { name: '企业采购' },
  { name: '加盟合作' },
  { name: '意见反馈' },
])
</script>

<style scoped>
.fruit-footer {
  background: linear-gradient(135deg, #34ad54 0%, #ff9933 100%);
  color: white;
  position: relative;
  overflow: hidden;
  padding: 40px 0 0;
  margin-top: 50px;
}

.fruit-footer::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 4px;
  background: linear-gradient(90deg, #ff9800, #ff5722, #8bc34a, #4caf50);
}

.footer-main {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.footer-section {
  margin-bottom: 30px;
}

.section-title {
  font-size: 1.3rem;
  margin-bottom: 20px;
  position: relative;
  display: inline-block;
  font-weight: 600;
  width: 100%;
  text-align: center;
}

.section-title::after {
  content: '';
  position: absolute;
  left: 0;
  bottom: -8px;
  width: 100%;
  height: 3px;
  text-align: center;
  background-color: #ff9800;
  border-radius: 2px;
}

.section-desc {
  margin-bottom: 20px;
  font-size: 0.95rem;
  opacity: 0.9;
  line-height: 1.6;
}

.social-links {
  display: flex;
  gap: 15px;
  margin-top: 20px;
}

.social-link {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
  background-color: rgba(255, 255, 255, 0.1);
  border-radius: 50%;
  color: white;
  transition: all 0.3s ease;
}

.social-link:hover {
  background-color: #ff9800;
  transform: translateY(-3px);
}

.link-list {
  list-style: none;
  padding: 0;
}

.link-list li {
  margin-bottom: 12px;
}

.footer-link {
  color: rgba(255, 255, 255, 0.85);
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
}

.footer-link:hover {
  color: #ffeb3b;
  transform: translateX(5px);
}

.footer-link i {
  margin-right: 8px;
  font-size: 0.9rem;
}

.contact-info {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.contact-item {
  display: flex;
  align-items: center;
  margin: 0 auto;
}

.contact-item i {
  margin-right: 12px;
  font-size: 1.1rem;
  color: #ff9800;
  width: 20px;
  text-align: center;
}

.footer-bottom {
  background-color: rgba(0, 0, 0, 0.2);
  padding: 20px 0;
}

.copyright-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 15px;
}

.copyright {
  opacity: 0.85;
  font-size: 0.9rem;
}

.legal-links {
  display: flex;
  align-items: center;
  gap: 5px;
}

.legal-link {
  color: rgba(255, 255, 255, 0.8);
  font-size: 0.9rem;
  transition: color 0.3s ease;
}

.legal-link:hover {
  color: #ffeb3b;
}

/* 水果装饰图标 */
.fruit-decoration {
  position: absolute;
  opacity: 0.1;
  font-size: 8rem;
  z-index: 0;
}

.apple {
  top: 20px;
  right: 40px;
  color: #ff5722;
}

.orange {
  bottom: 40px;
  left: 40px;
  color: #ff9800;
}

/* 自定义图标样式 */
.icon-apple::before {
  content: '🍎';
  margin-right: 8px;
}

.icon-apple-large::before {
  content: '🍎';
}

.icon-orange::before {
  content: '🍊';
}

.icon-wechat::before {
  content: '💬';
}

.icon-weibo::before {
  content: '📱';
}

.icon-qq::before {
  content: '💙';
}

.icon-douban::before {
  content: '📚';
}

/* 动画效果 */
@keyframes float {
  0%,
  100% {
    transform: translateY(0);
  }
  50% {
    transform: translateY(-10px);
  }
}

.apple {
  animation: float 5s ease-in-out infinite;
}

.orange {
  animation: float 5s ease-in-out infinite;
  animation-delay: 2.5s;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .fruit-footer {
    display: none;
  }
  .footer-main {
    padding: 0 15px;
  }

  .copyright-container {
    flex-direction: column;
    text-align: center;
  }

  .fruit-decoration {
    display: none;
  }

  .section-title {
    font-size: 1.1rem;
  }
}
</style>