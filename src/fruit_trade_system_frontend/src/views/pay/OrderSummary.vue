<template>
  <div class="card">
    <h2 class="card-title">
      <i class="fas fa-receipt"></i>
      订单汇总
    </h2>

    <div class="order-summary">
      <div class="summary-row">
        <span class="summary-label">商品金额</span>
        <span class="summary-value">¥{{ summary.subtotal.toFixed(2) }}</span>
      </div>
      <div class="summary-row">
        <span class="summary-label">运费</span>
        <span class="summary-value">¥{{ summary.shipping.toFixed(2) }}</span>
      </div>
      <div class="summary-row" v-if="summary.discount > 0">
        <span class="summary-label">优惠券折扣</span>
        <span class="summary-value discount">-¥{{ summary.discount.toFixed(2) }}</span>
      </div>
      <div class="summary-row summary-total">
        <span class="summary-label">应付总额</span>
        <span class="summary-value total-amount">¥{{ summary.total.toFixed(2) }}</span>
      </div>
    </div>

    <button 
    class="pay-button" 
    @click="$emit('pay')"
    :disabled="loading"
  >
    <i class="fas fa-arrow-right"></i> 
    {{ loading ? '处理中...' : '下一步' }}
  </button>
  </div>
</template>

<script setup>
defineProps({
  summary: {
    type: Object,
    required: true
  },
  loading: {
    type: Boolean,
    default: false
  }
})

defineEmits(['pay'])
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

.order-summary {
  background: var(--bg-third);
  border-radius: 6px;
  padding: 20px;
}

.summary-row {
  display: flex;
  justify-content: space-between;
  margin-bottom: 12px;
}

.summary-label {
  color: var(--text-primary);
}

.summary-value {
  color: var(--text-secondary);
}

.summary-value.discount {
  color: #27ba9b;
  font-weight: 600;
}

.summary-total {
  border-top: 1px solid #e8e8e8;
  padding-top: 15px;
  margin-top: 15px;
  font-size: 18px;
  font-weight: 600;
}

.summary-total .summary-label {
  color: var(--text-primary);
}

.summary-total .total-amount {
  color: #e60012;
  font-size: 20px;
}

.pay-button {
  display: flex;
  width: 30%;
  background: #27ba9b;
  color: white;
  border: none;
  border-radius: 6px;
  padding: 15px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: background 0.3s;
  margin: 20px auto;
  justify-content: center;
  align-items: center;
}

.pay-button:hover {
  background: #1e9e85;
}

.pay-button:disabled {
  background: #ccc;
  cursor: not-allowed;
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
@media(max-width:768px){
  .pay-button{
    width: 50%;
  }
}
</style>