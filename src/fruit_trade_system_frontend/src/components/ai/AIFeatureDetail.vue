<template>
  <div class="modal-overlay" @click.self="$emit('close')">
    <div class="modal-content">
      <div class="modal-header">
        <div class="modal-title">
          <div class="modal-icon" :style="{ backgroundColor: feature.color + '20' }">
            {{ feature.icon }}
          </div>
          <div>
            <h2>{{ feature.title }}</h2>
            <p class="modal-category">{{ feature.category }}</p>
          </div>
        </div>
        <button class="close-btn" @click="$emit('close')">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor">
            <path d="M18 6L6 18M6 6l12 12" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
          </svg>
        </button>
      </div>
      
      <div class="modal-body">
        <div class="detail-section">
          <h3>功能介绍</h3>
          <p>{{ feature.details.description }}</p>
        </div>
        
        <div class="detail-grid">
          <div class="detail-card">
            <div class="detail-card-header">
              <div class="detail-card-icon">✨</div>
              <h4>核心能力</h4>
            </div>
            <ul class="detail-list">
              <li v-for="capability in feature.details.capabilities" :key="capability">
                {{ capability }}
              </li>
            </ul>
          </div>
          
          <div class="detail-card">
            <div class="detail-card-header">
              <div class="detail-card-icon">🎯</div>
              <h4>主要优势</h4>
            </div>
            <ul class="detail-list">
              <li v-for="benefit in feature.details.benefits" :key="benefit">
                {{ benefit }}
              </li>
            </ul>
          </div>
        </div>
        
        <div class="detail-section">
          <h3>应用示例</h3>
          <div class="example-box">
            <div class="example-icon">💡</div>
            <p>{{ feature.details.example }}</p>
          </div>
        </div>
      </div>
      
      <div class="modal-footer">
        <button class="secondary-btn" @click="$emit('close')">
          关闭
        </button>
        <router-link to="/home" class="primary-btn">
          立即体验
        </router-link>
      </div>
    </div>
  </div>
</template>

<script setup>
defineProps({
  feature: {
    type: Object,
    required: true
  }
})

defineEmits(['close'])
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.5);
  backdrop-filter: blur(5px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 2000;
  padding: 1rem;
}

.modal-content {
  background: white;
  border-radius: 25px;
  width: 100%;
  max-width: 800px;
  max-height: 90vh;
  overflow-y: auto;
  box-shadow: 0 30px 60px rgba(0, 0, 0, 0.2);
  animation: modalSlideIn 0.3s ease;
}

@keyframes modalSlideIn {
  from {
    opacity: 0;
    transform: translateY(50px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  padding: 2rem 2rem 1.5rem;
  border-bottom: 1px solid #f0f0f0;
}

.modal-title {
  display: flex;
  gap: 1.5rem;
  align-items: center;
}

.modal-icon {
  width: 80px;
  height: 80px;
  border-radius: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 2.5rem;
}

.modal-title h2 {
  font-size: 2rem;
  color: #333;
  margin-bottom: 0.5rem;
}

.modal-category {
  color: #666;
  font-weight: 500;
  padding: 0.25rem 1rem;
  background: #f8f9ff;
  border-radius: 15px;
  display: inline-block;
}

.close-btn {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  border: none;
  background: #f8f9ff;
  color: #666;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.3s ease;
}

.close-btn:hover {
  background: #667eea;
  transform: rotate(90deg);
  color: white;
}

.close-btn svg {
  width: 20px;
  height: 20px;
}

.modal-body {
  padding: 2rem;
}

.detail-section {
  margin-bottom: 2.5rem;
}

.detail-section h3 {
  font-size: 1.5rem;
  color: #333;
  margin-bottom: 1rem;
  padding-bottom: 0.5rem;
  border-bottom: 2px solid #f0f0f0;
}

.detail-section p {
  color: #555;
  line-height: 1.7;
  font-size: 1.05rem;
}

.detail-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 1.5rem;
  margin: 2rem 0;
}

.detail-card {
  background: #f8f9ff;
  border-radius: 15px;
  padding: 1.5rem;
}

.detail-card-header {
  display: flex;
  align-items: center;
  gap: 1rem;
  margin-bottom: 1rem;
}

.detail-card-icon {
  font-size: 2rem;
}

.detail-card h4 {
  font-size: 1.2rem;
  color: #333;
}

.detail-list {
  list-style: none;
  padding: 0;
}

.detail-list li {
  padding: 0.5rem 0;
  color: #555;
  position: relative;
  padding-left: 1.5rem;
}

.detail-list li::before {
  content: '•';
  color: v-bind('feature.color');
  font-size: 1.5rem;
  position: absolute;
  left: 0;
  top: 0.25rem;
}

.example-box {
  background: linear-gradient(135deg, #f8f9ff 0%, #ffffff 100%);
  border-left: 4px solid v-bind('feature.color');
  padding: 1.5rem;
  border-radius: 0 15px 15px 0;
  display: flex;
  gap: 1rem;
  align-items: flex-start;
}

.example-icon {
  font-size: 2rem;
  flex-shrink: 0;
}

.example-box p {
  margin: 0;
  color: #444;
  font-style: italic;
  line-height: 1.6;
}

.modal-footer {
  padding: 1.5rem 2rem;
  border-top: 1px solid #f0f0f0;
  display: flex;
  justify-content: flex-end;
  gap: 1rem;
}

.primary-btn, .secondary-btn {
  padding: 0.75rem 2rem;
  border-radius: 25px;
  font-weight: 600;
  cursor: pointer;
  border: none;
  font-size: 1rem;
  transition: all 0.3s ease;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  justify-content: center;
}

.primary-btn {
  background: linear-gradient(135deg, #667eea 0%, #4ba29b 100%);
  color: white;
}

.primary-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 10px 20px rgba(102, 126, 234, 0.2);
}

.secondary-btn {
  background: #f8f9ff;
  color: #666;
}

.secondary-btn:hover {
  background: #eef0ff;
}

@media (max-width: 768px) {
  .modal-header {
    flex-direction: column;
    gap: 1rem;
    align-items: stretch;
  }
  
  .modal-title {
    flex-direction: column;
    text-align: center;
    gap: 1rem;
  }
  
  .modal-title h2 {
    font-size: 1.5rem;
  }
  
  .detail-grid {
    grid-template-columns: 1fr;
  }
  
  .example-box {
    flex-direction: column;
    text-align: center;
  }
}
</style>