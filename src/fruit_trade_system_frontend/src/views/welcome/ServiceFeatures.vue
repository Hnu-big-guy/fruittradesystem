<template>
  <section class="services-section">
    <div class="container">
      <div class="section-header">
        <h1 class="section-title">为什么选择我们</h1>
        <p class="section-subtitle">为您提供全方位的水果购物体验</p>
      </div>
      
      <div class="services-grid">
        <div v-for="service in services" :key="service.id" class="service-card">
          <div class="service-icon iconfont" :class="service.icon" :style="{ color: service.color }">
          </div>
          <h3>{{ service.title }}</h3>
          <p>{{ service.description }}</p>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup>
const services = [
  {
    id: 1,
    icon: 'icon-yunshuzhongwuliu',
    title: '快速配送',
    description: '下单后2小时内送达，保证水果新鲜度',
    color: '#5eb69c'
  },
  {
    id: 2,
    icon: 'icon-kucun',
    title: '产地直供',
    description: '与全国优质果园合作，去除中间环节',
    color: '#A29BFE'
  },
  {
    id: 3,
    icon: 'icon-favorite',
    title: '品质保证',
    description: '每份水果都经过严格筛选，品质有保障',
    color: '#74B9FF'
  },
  {
    id: 4,
    icon: 'icon-top-raning-fill',
    title: '新鲜采摘',
    description: '定期清货，保证您品尝最初的味道',
    color: '#FF9FF3'
  },
  {
    id: 5,
    icon: 'icon-gerenzhongxin-zhihui',
    title: '智能推荐',
    description: '根据您的口味偏好，推荐适合的水果',
    color: '#00B894'
  },
  {
    id: 6,
    icon: 'icon-yanziwancheng',
    title: '无忧退换',
    description: '不满意随时退换，购物无后顾之忧',
    color: '#FD79A8'
  }
]
</script>

<style scoped>
.services-section {
  padding: 5rem 2rem;
  background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
}

.services-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2rem;
  max-width: 1200px;
  margin: 0 auto;
}

.service-card {
  background: white;
  padding: 2rem;
  border-radius: 20px;
  text-align: center;
  transition: all 0.3s ease;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
}

.service-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
}
.section-header{
  margin: 30px auto;
  width: 400px;
}

.section-title,
.section-subtitle{
  text-align: center;
}
.service-icon {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 5rem;
  margin: 0 auto 1.5rem;
  transition: all 0.3s ease;
}

.service-card:hover .service-icon {
  transform: scale(1.1) rotate(10deg);
}

.service-card h3 {
  font-size: 1.3rem;
  color: #333;
  margin-bottom: 1rem;
}

.service-card p {
  color: #666;
  line-height: 1.6;
}
@media (max-width: 768px){
  .services-section{
    padding: 3rem 1rem;
    box-sizing: border-box;
  }
  .services-grid{
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
  }
  .service-card{
    max-width: 50%;
    padding: 1rem 2rem;
  }
  .service-card p{
    display: none;
  }
  .service-icon{
    font-size: 3rem;
    margin-bottom: 0;
  }
  .section-header{
    max-width: 100%;
  }
}
</style>