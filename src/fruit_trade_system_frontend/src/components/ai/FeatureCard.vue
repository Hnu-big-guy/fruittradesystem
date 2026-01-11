<template>
  <div class="feature-card" @click="$emit('click')">
    <div class="feature-header">
      <div class="feature-icon" :style="{ backgroundColor: feature.color + '20' }">
        <span>{{ feature.icon }}</span>
      </div>
      <span class="feature-category">{{ feature.category }}</span>
    </div>
    
    <h3 class="feature-title">{{ feature.title }}</h3>
    <p class="feature-description">{{ feature.description }}</p>
    
    <div class="feature-footer">
      <div class="learn-more">
        了解更多
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor">
          <path d="M5 12H19M19 12L12 5M19 12L12 19" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
        </svg>
      </div>
    </div>
    
    <div class="feature-glow" :style="{ backgroundColor: feature.color + '20' }"></div>
  </div>
</template>

<script setup>
defineProps({
  feature: {
    type: Object,
    required: true
  }
})

defineEmits(['click'])
</script>

<style scoped>
.feature-card {
  background: #fff;
  border-radius: 20px;
  padding: 2rem;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
  cursor: pointer;
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
  height: 100%;
  display: flex;
  flex-direction: column;
}

.feature-card:hover {
  transform: translateY(-10px);
  box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
}

.feature-card:hover .learn-more {
  color: var(--feature-color, #667eea);
}

.feature-card:hover .learn-more svg {
  transform: translateX(5px);
}

.feature-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 1.5rem;
}

.feature-icon {
  width: 60px;
  height: 60px;
  border-radius: 15px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 2rem;
  transition: all 0.3s ease;
}

.feature-card:hover .feature-icon {
  transform: scale(1.1) rotate(5deg);
}

.feature-category {
  font-size: 0.8rem;
  font-weight: 600;
  padding: 0.25rem 0.75rem;
  border-radius: 15px;
  background: rgba(0, 0, 0, 0.05);
  color: #666;
}

.feature-title {
  font-size: 1.4rem;
  font-weight: 600;
  margin-bottom: 0.75rem;
  color: #333;
  flex-grow: 0;
}

.feature-description {
  color: #666;
  line-height: 1.6;
  margin-bottom: 1.5rem;
  flex-grow: 1;
}

.feature-footer {
  margin-top: auto;
}

.learn-more {
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  color: #999;
  font-weight: 500;
  font-size: 0.9rem;
  transition: all 0.3s ease;
}

.learn-more svg {
  width: 16px;
  height: 16px;
  transition: transform 0.3s ease;
}

.feature-glow {
  position: absolute;
  top: -50%;
  right: -50%;
  width: 200px;
  height: 200px;
  border-radius: 50%;
  opacity: 0;
  transition: opacity 0.3s ease;
  z-index: 0;
}

.feature-card:hover .feature-glow {
  opacity: 0.5;
}
</style>