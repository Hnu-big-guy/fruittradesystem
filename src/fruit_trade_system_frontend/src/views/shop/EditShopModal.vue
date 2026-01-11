<template>
  <div class="edit-shop-modal" v-if="visible">
    <div class="modal-overlay" @click="closeModal"></div>
    <div class="modal-content">
      <div class="modal-header">
        <h3>编辑店铺信息</h3>
        <button class="close-btn" @click="closeModal">
          <i class="fas fa-times"></i>
        </button>
      </div>
      <div class="modal-body">
        <form @submit.prevent="handleSubmit">
          <div class="form-group">
            <label for="shopName">店铺名称</label>
            <input
              type="text"
              id="shopName"
              v-model="formData.shopName"
              placeholder="请输入店铺名称"
              maxlength="50"
            />
          </div>
          <div class="form-group">
            <label for="shopSlogan">店铺描述 (Slogan)</label>
            <textarea
              id="shopSlogan"
              v-model="formData.slogan"
              placeholder="请输入店铺简介或特色描述"
              rows="4"
              maxlength="200"
            ></textarea>
            <div class="char-count">{{ formData.slogan.length }}/200</div>
          </div>
          <div class="form-actions">
            <button type="button" class="cancel-btn" @click="closeModal">
              取消
            </button>
            <button type="submit" class="save-btn" :disabled="!formData.shopName.trim()">
              保存修改
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, watch } from 'vue'

const props = defineProps({
  visible: {
    type: Boolean,
    default: false
  },
  shopData: {
    type: Object,
    default: () => ({
      shopName: '',
      slogan: ''
    })
  }
})

const emit = defineEmits(['update:visible', 'save'])

const formData = ref({
  shopName: '',
  slogan: ''
})

// 监听传入的店铺数据变化
watch(() => props.shopData, (newData) => {
  if (newData) {
    formData.value = {
      shopName: newData.shopName || '',
      slogan: newData.slogan || ''
    }
  }
}, { immediate: true })

const closeModal = () => {
  emit('update:visible', false)
}

const handleSubmit = () => {
  if (!formData.value.shopName.trim()) {
    return
  }
  
  // 传递更新后的数据，注意字段名要与后端User实体类对应
  const updatedData = {
    name: formData.value.shopName,
    description: formData.value.slogan
  }
  
  emit('save', updatedData)
  closeModal()
}
</script>

<style scoped>
/* 样式保持不变 */
.edit-shop-modal {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  z-index: 1000;
  display: flex;
  align-items: center;
  justify-content: center;
}

.modal-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0, 0, 0, 0.5);
}

.modal-content {
  position: relative;
  width: 90%;
  max-width: 500px;
  background: var(--bg-card);
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
  z-index: 1001;
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px 24px;
  border-bottom: 1px solid var(--bd-card);
}

.modal-header h3 {
  font-size: 1.25rem;
  font-weight: 600;
  color: var(--text-primary);
  margin: 0;
}

.close-btn {
  background: none;
  border: none;
  color: #999;
  cursor: pointer;
  font-size: 1.2rem;
  padding: 4px;
  transition: color 0.2s;
}

.close-btn:hover {
  color: var(--text-primary);
}

.modal-body {
  padding: 24px;
}

.form-group {
  margin-bottom: 20px;
}

.form-group label {
  display: block;
  margin-bottom: 8px;
  font-weight: 500;
  color: var(--text-primary);
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 10px 12px;
  border: 1px solid var(--bd-card);
  border-radius: 6px;
  font-size: 0.95rem;
  color: var(--text-primary);
  background: var(--bg-primary);
  transition: border-color 0.2s;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #27ba9b;
}

.form-group textarea {
  resize: vertical;
}

.char-count {
  text-align: right;
  font-size: 0.8rem;
  color: #999;
  margin-top: 4px;
}

.form-actions {
  display: flex;
  gap: 12px;
  margin-top: 24px;
}

.cancel-btn,
.save-btn {
  flex: 1;
  padding: 12px 20px;
  border-radius: 6px;
  font-weight: 500;
  font-size: 0.95rem;
  cursor: pointer;
  transition: all 0.2s;
}

.cancel-btn {
  background: var(--bg-primary);
  border: 1px solid var(--bd-card);
  color: var(--text-secondary);
}

.cancel-btn:hover {
  background: var(--bg-secondary);
}

.save-btn {
  background: #27ba9b;
  border: none;
  color: white;
}

.save-btn:disabled {
  background: #ccc;
  cursor: not-allowed;
}

.save-btn:not(:disabled):hover {
  background: #219a80;
}
</style>