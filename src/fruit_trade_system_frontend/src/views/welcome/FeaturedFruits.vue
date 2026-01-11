<template>
  <section class="featured-section">
    <div class="container">
      <div class="section-header">
        <h2 class="section-title">丰富的<span class="highlight">水果</span>种类</h2>
        <p class="section-subtitle">多达20+水果种类，畅选无忧</p>
      </div>
      
      <div class="fruits-grid">
        <div v-for="fruit in featuredFruits" :key="fruit.id" class="fruit-card">
          <div class="fruit-emoji">
            <img :src="fruit.img" alt="">
          </div>
          <h3>{{ fruit.name }}</h3>
          <p class="fruit-desc">{{ fruit.description }}</p>
          <div class="fruit-tags">
            <span v-for="tag in fruit.tags" :key="tag" class="tag">{{ tag }}</span>
          </div>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup>
  import pitaya from '@/assets/img/pitaya.png'
  import grape from '@/assets/img/grape.png'
  import watermelon from '@/assets/img/watermelon.png'
const featuredFruits = [
  {
    id: 1,
    img:pitaya,
    name: '红心火龙果',
    description: '新鲜优质火龙果，果肉饱满，甜度适中',
    tags: ['热带水果'],
  },
  {
    id: 2,
    img:grape,
    name: '特惠葡萄',
    description: '严选葡萄，果肉细腻，汁多味甜',
    tags: ['美味浆果', '皮薄多汁'],
  },
  {
    id: 3,
    img:watermelon,
    name: '香甜西瓜',
    description: '云南西瓜，自然熟成，口感香甜多汁',
    tags: ['瓜果类', '饱满多汁'],
  },
]
</script>

<style scoped>
.featured-section {
  padding: 5rem 2rem;
  background: var(--bg-main);
}

.container {
  max-width: 1200px;
  margin: 0 auto;
}

.section-header {
  text-align: center;
  margin-bottom: 3rem;
}

.section-title {
  font-size: 2.5rem;
  color: #333;
  margin-bottom: 1rem;
}

.section-title .highlight {
  color: #ff6b6b;
}

.section-subtitle {
  color: #666;
  font-size: 1.1rem;
}

.fruits-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2rem;
}

.fruit-card {
  background: white;
  border-radius: 20px;
  padding: 2rem;
  text-align: center;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
  transition: all 0.3s ease;
  border: 1px solid #f0f0f0;
}

.fruit-card:hover {
  transform: translateY(-10px);
  box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
}

.fruit-emoji {
  font-size: 4rem;
  margin-bottom: 1rem;
  animation: pulse 2s infinite;
  height: 280px;
}
.fruit-emoji img{
  width: 100%;
  /* height: 100%; */
}
@keyframes pulse {
  0%, 100% { transform: scale(1); }
  50% { transform: scale(1.1); }
}

.fruit-card h3 {
  font-size: 1.5rem;
  color: #333;
  margin-bottom: 0.5rem;
}

.fruit-desc {
  color: #666;
  line-height: 1.6;
  margin-bottom: 1rem;
  min-height: 3rem;
}

.fruit-tags {
  display: flex;
  justify-content: center;
  gap: 0.5rem;
  margin-bottom: 1rem;
  flex-wrap: wrap;
}

.tag {
  background: rgba(255, 107, 107, 0.1);
  color: #ff6b6b;
  padding: 0.25rem 0.75rem;
  border-radius: 15px;
  font-size: 0.85rem;
}

.price {
  font-size: 1.8rem;
  color: #ff6b6b;
  font-weight: 700;
}

.price span {
  font-size: 1rem;
  color: #999;
}
@media (max-width:768px){
  .fruit-emoji{
    max-height: 100px;
    overflow: hidden;
  }
  .fruit-emoji img{
    max-height: 100%;
  }
  .fruit-card{
    padding: 1rem;
  }
  .fruit-card h3{
    font-size: 0.8rem;
  }
  .fruit-desc{
    display: none;
  }
  .fruits-grid{
    display: flex;
    /* grid-template-columns: 45% 2fr; */
    justify-content: center;
    gap: 1rem;
    flex-wrap: wrap;
  }
  .fruit-card{
    max-width: 45%;
  }
  .fruit-tags .tag{
    font-size: 0.5rem;
  }
  .fruit-card:nth-child(3){
    display: none;
  }
}
</style>