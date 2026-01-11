<template>
  <div class="card">
    <h2 class="card-title">
      <i class="fas fa-credit-card"></i>
      选择支付方式
    </h2>

    <div class="payment-methods">
      <div 
        v-for="method in methods" 
        :key="method.id"
        class="payment-method" 
        :class="{ selected: method.id === selectedMethod }"
        @click="$emit('select-method', method.id)"
      >
        <div class="payment-icon">
          <i :class="method.icon"></i>
        </div>
        <div class="payment-name">{{ method.name }}</div>
      </div>
    </div>
  </div>
</template>

<script setup>
defineProps({
  methods: {
    type: Array,
    required: true
  },
  selectedMethod: {
    type: String,
    required: true
  }
})

defineEmits(['select-method'])
</script>

<style scoped>
.card {
  background: var(--bg-card);
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
  padding: 25px;
  animation: fadeIn 0.5s ease;
}

.card-title {
  font-size: 18px;
  font-weight: 600;
  margin-bottom: 20px;
  color: var(--text-primary);
  display: flex;
  align-items: center;
}

.card-title i {
  margin-right: 8px;
  color: #27ba9b;
}

.payment-methods {
  display: flex;
  gap: 15px;
  margin-bottom: 20px;
}

.payment-method {
  flex: 1;
  border: 1px solid var(--bd-card);
  border-radius: 6px;
  padding: 15px;
  text-align: center;
  cursor: pointer;
  transition: all 0.3s;
}

.payment-method:hover {
  border-color: #27ba9b;
}

.payment-method.selected {
  border-color: #27ba9b;
  background: var(--green-hover);
}

.payment-icon {
  font-size: 24px;
  margin-bottom: 8px;
  color: #27ba9b;
}

.payment-name {
  font-weight: 600;
  color: var(--text-primary);
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* 响应式设计 */
@media (max-width: 768px) {
  .payment-methods {
    flex-direction: column;
  }
}
</style>