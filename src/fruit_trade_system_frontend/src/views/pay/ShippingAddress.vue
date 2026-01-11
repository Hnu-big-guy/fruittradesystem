<template>
  <div class="card">
    <h2 class="card-title">
      <i class="fas fa-truck"></i>
      选择配送地址
    </h2>

    <div 
      v-for="address in addresses" 
      :key="address.id"
      class="shipping-address" 
      :class="{ selected: address.id === selectedAddress }"
      @click="$emit('select-address', address.id)"
    >
      <div class="address-header">
        <span class="recipient">{{ address.name }}</span>
        <span v-if="address.isDefault" class="default-tag">默认地址</span>
      </div>
      <div class="address-detail">
        {{ address.region+' '+address.detail }}
      </div>
      <div class="phone">{{ address.phone }}</div>
      <div class="address-actions">
        <button @click.stop="$emit('edit-address', address.id)">编辑</button>
        <button @click.stop="$emit('delete-address', address.id)">删除</button>
      </div>
    </div>

    <div class="add-address" @click="$emit('add-address')">
      <i class="fas fa-plus"></i>
      添加新地址
    </div>
  </div>
</template>

<script setup>
defineProps({
  addresses: {
    type: Array,
    required: true
  },
  selectedAddress: {
    type: [Number, String],
    required: true
  }
})

defineEmits(['select-address', 'add-address', 'edit-address', 'delete-address'])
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

.shipping-address {
  border: 1px solid var(--bd-card);
  border-radius: 6px;
  padding: 15px;
  margin-bottom: 15px;
  cursor: pointer;
  transition: all 0.3s;
}

.shipping-address:hover {
  border-color: #27ba9b;
  background: var(--green-hover);
}

.shipping-address.selected {
  border-color: #27ba9b;
  background: var(--green-hover);
}

.address-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.recipient {
  font-weight: 600;
  color: var(--text-primary);
}

.default-tag {
  background: #27ba9b;
  color: white;
  padding: 2px 8px;
  border-radius: 3px;
  font-size: 12px;
}

.address-detail {
  color: var(--text-secondary);
  line-height: 1.5;
  margin-bottom: 8px;
}

.phone {
  color: #666;
}

.address-actions {
  display: flex;
  justify-content: flex-end;
  margin-top: 10px;
}

.address-actions button {
  background: none;
  border: none;
  color: #27ba9b;
  cursor: pointer;
  margin-left: 15px;
  font-size: 14px;
}

.address-actions button:hover {
  text-decoration: underline;
}

.add-address {
  border: 1px dashed #ddd;
  border-radius: 6px;
  padding: 20px;
  text-align: center;
  cursor: pointer;
  transition: all 0.3s;
  color: #666;
}

.add-address:hover {
  border-color: #27ba9b;
  color: #27ba9b;
}

.add-address i {
  font-size: 24px;
  margin-bottom: 8px;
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
</style>