<template>
  <section class="about-section">
    <div class="container">
      <div class="about-content">
        <div class="about-text">
          <h2 class="section-title">关于<span class="highlight">水果驿站</span></h2>
          <p class="about-description">
            水果驿站成立于2025年，致力于为消费者提供最优质、最新鲜的水果。
            我们与全国各地的优质果园建立直接合作关系，确保每一份水果都来自最优产地。
          </p>
          
          <div class="stats-grid">
            <div class="stat-item">
              <div class="stat-number">50+</div>
              <div class="stat-label">合作果园</div>
            </div>
            <div class="stat-item">
              <div class="stat-number">100万+</div>
              <div class="stat-label">服务用户</div>
            </div>
            <div class="stat-item">
              <div class="stat-number">98%</div>
              <div class="stat-label">客户满意度</div>
            </div>
          </div>
          
          <div class="about-features">
            <div class="feature-item">
              <div class="feature-icon">✓</div>
              <span>当日采摘，新鲜直达</span>
            </div>
            <div class="feature-item">
              <div class="feature-icon">✓</div>
              <span>无农药残留检测</span>
            </div>
            <div class="feature-item">
              <div class="feature-icon">✓</div>
              <span>全程冷链运输</span>
            </div>
          </div>
        </div>
        
        <div class="about-image">
          <div class="image-placeholder">
            <div class="image-content">
              <img src="../../assets/img/welcome-footer.png" alt="">
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>
</template>

<style scoped>
.about-section {
  padding: 5rem 2rem;
  background: white;
  width: 100%;
  overflow-x: hidden; /* 关键：防止横向溢出 */
}

.about-content {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 4rem;
  align-items: center;
  max-width: 1200px;
  margin: 0 auto;
  width: 100%;
}

.image-content img {
  width: 100%; /* 关键：确保图片不超出 */
  height: 100%;
  object-fit: cover;
}

.about-description {
  font-size: 1.1rem;
  line-height: 1.8;
  color: #555;
  margin-bottom: 2rem;
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 2rem;
  margin: 3rem 0;
}

.stat-item {
  text-align: center;
}

.stat-number {
  font-size: 2.5rem;
  font-weight: 700;
  background: linear-gradient(135deg, #ff6b6b, #ff8e53);
  background-clip: text;
  -webkit-background-clip: text;
  color: transparent;
  -webkit-text-fill-color: transparent;
}

.stat-label {
  color: #666;
  font-size: 0.9rem;
  margin-top: 0.5rem;
}

.about-features {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.feature-item {
  display: flex;
  align-items: center;
  gap: 1rem;
}

.feature-icon {
  width: 30px;
  height: 30px;
  background: linear-gradient(135deg, #5eb69c, #53ff72);
  color: white;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
}

.about-image {
  position: relative;
}

.image-placeholder {
  width: 100%;
  height: 400px;
  border-radius: 20px;
  position: relative;
  overflow: hidden;
}

.image-content {
  position: relative;
  width: 100%;
  height: 100%;
}
.fruit-float {
  position: absolute;
  font-size: 3rem;
  animation: floatAround 20s infinite linear;
}

.fruit1 { top: 20%; left: 20%; animation-delay: 0s; }
.fruit2 { top: 60%; left: 30%; animation-delay: -5s; }
.fruit3 { top: 40%; left: 60%; animation-delay: -10s; }
.fruit4 { top: 20%; left: 70%; animation-delay: -15s; }

@keyframes floatAround {
  0%, 100% { transform: translate(0, 0) rotate(0deg); }
  25% { transform: translate(100px, -50px) rotate(90deg); }
  50% { transform: translate(50px, 100px) rotate(180deg); }
  75% { transform: translate(-50px, 50px) rotate(270deg); }
}

@media (max-width: 768px) {
  .about-section {
    padding: 3rem 1rem; /* 关键：减小padding */
    box-sizing: border-box;
  }
  
  .about-content {
    grid-template-columns: 1fr;
    gap: 2rem; /* 关键：减小gap */
    width: 100%;
  }
  
  .stats-grid {
    gap: 1rem; /* 减小统计网格间距 */
  }
  .fruit-emoji{
    height: 120px;
  }
  .image-placeholder{
    display: none;
  }
  .stat-number{
    font-size: 2rem;
  }
}
</style>