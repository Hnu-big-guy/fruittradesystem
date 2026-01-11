<template>
  <div class="modal-overlay" @click.self="$emit('close')">
    <div class="modal-content">
      <!-- 模态框头部 -->
      <div class="modal-header">
        <h2>售后申请详情</h2>
        <button class="close-btn" @click="$emit('close')">
          <i class="fas fa-times"></i>
        </button>
      </div>

      <!-- 模态框内容 -->
      <div class="modal-body">
        <!-- 基本信息 -->
        <div class="basic-info-section">
          <div class="info-grid">
            <div class="info-item">
              <label>售后单号:</label>
              <span class="application-id">{{ application.id }}</span>
            </div>
            <div class="info-item">
              <label>售后类型:</label>
              <span class="application-type" :class="application.type">
                {{ getTypeText(application.type) }}
              </span>
            </div>
            <div class="info-item">
              <label>申请状态:</label>
              <span class="application-status" :class="application.status">
                {{ getStatusText(application.status) }}
              </span>
            </div>
            <div class="info-item">
              <label>申请时间:</label>
              <span>{{ formatDateTime(application.applyTime) }}</span>
            </div>
          </div>
        </div>

        <!-- 订单信息 -->
        <div class="section">
          <h3 class="section-title">
            <i class="fas fa-shopping-cart"></i>
            订单信息
          </h3>
          <div class="order-info-grid">
            <div class="info-item">
              <label>订单号:</label>
              <span>{{ application.orderInfo.orderId }}</span>
            </div>
            <div class="info-item">
              <label>买家:</label>
              <span>{{ application.orderInfo.buyer }}</span>
            </div>
            <div class="info-item">
              <label>卖家:</label>
              <span>{{ application.orderInfo.seller }}</span>
            </div>
            <div class="info-item">
              <label>下单时间:</label>
              <span>{{ formatDateTime(application.orderInfo.orderTime) }}</span>
            </div>
            <div class="info-item">
              <label>订单金额:</label>
              <span class="amount">{{ application.orderInfo.totalAmount }}</span>
            </div>
          </div>
        </div>

        <!-- 商品信息 -->
        <div class="section">
          <h3 class="section-title">
            <i class="fas fa-box"></i>
            商品信息
          </h3>
          <div class="product-detail">
            <div class="product-image">
              <img :src="application.product.image" :alt="application.product.name">
            </div>
            <div class="product-info">
              <h4>{{ application.product.name }}</h4>
              <p class="spec">{{ application.product.spec }}</p>
              <p class="price">{{ application.product.price }}</p>
            </div>
          </div>
        </div>

        <!-- 申请详情 -->
        <div class="section">
          <h3 class="section-title">
            <i class="fas fa-file-alt"></i>
            申请详情
          </h3>
          
          <div class="detail-item">
            <label>申请原因:</label>
            <div class="reason-box">
              <p>{{ application.reason }}</p>
            </div>
          </div>

          <!-- 详细描述 -->
          <div v-if="application.description" class="detail-item">
            <label>详细描述:</label>
            <div class="description-box">
              <p>{{ application.description }}</p>
            </div>
          </div>

          <!-- 退款信息 -->
          <div v-if="application.type === 'refund'" class="detail-item">
            <label>退款信息:</label>
            <div class="refund-box">
              <div class="refund-amount">
                <span class="label">退款金额:</span>
                <span class="value">{{ application.refundAmount }}</span>
              </div>
            </div>
          </div>

          <!-- 换货信息 -->
          <div v-if="application.type === 'exchange'" class="detail-item">
            <label>换货信息:</label>
            <div class="exchange-box">
              <div class="exchange-items">
                <span class="label">换货商品:</span>
                <ul>
                  <li v-for="(item, index) in application.exchangeItems" :key="index">
                    {{ item }}
                  </li>
                </ul>
              </div>
            </div>
          </div>

          <!-- 图片证据 -->
          <div v-if="application.proofImageList && application.proofImageList.length > 0" class="detail-item">
            <label>图片证据:</label>
            <div class="image-gallery">
              <div 
                v-for="(image, index) in application.proofImageList" 
                :key="index"
                class="image-item"
                @click="viewImage(image)"
              >
                <img :src="image" :alt="`证据图片 ${index + 1}`">
                <div class="image-overlay">
                  <i class="fas fa-search-plus"></i>
                </div>
              </div>
            </div>
          </div>
        </div>
        
        <!-- 处理说明 -->
        <div class="section">
          <h3 class="section-title">
            <i class="fas fa-cog"></i>
            处理说明
          </h3>
          <div class="process-description-box">
            <p>{{ application.processDescription }}</p>
          </div>
        </div>
      </div>
      
      <!-- 模态框底部 - 审核操作 -->
      <div class="modal-footer" v-if="application.status === 'adminPending'">
        <div class="action-buttons">
          <button class="btn btn-secondary" @click="$emit('close')">
            <i class="fas fa-times"></i>
            取消
          </button>
          <div class="primary-actions">
            <button class="btn btn-danger" @click="handleReject">
              <i class="fas fa-ban"></i>
              驳回申请
            </button>
            <button class="btn btn-success" @click="handleApprove">
              <i class="fas fa-check"></i>
              确认通过
            </button>
          </div>
        </div>
      </div>
      <div class="modal-footer" v-else>
        <button class="btn btn-primary" @click="$emit('close')">
          <i class="fas fa-check"></i>
          关闭
        </button>
      </div>
    </div>
  </div>

  <!-- 图片查看模态框 -->
  <div v-if="selectedImage" class="image-viewer-overlay" @click="selectedImage = null">
    <div class="image-viewer-content" @click.stop>
      <button class="close-btn" @click="selectedImage = null">
        <i class="fas fa-times"></i>
      </button>
      <img :src="selectedImage" alt="证据图片">
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { ElMessageBox } from 'element-plus'
interface AfterSalesApplication {
  id: string
  type: 'refund' | 'exchange'
  status: 'sellerPending' | 'adminPending' | 'completed' | 'rejected'
  product: {
    name: string
    image: string
    spec: string
    price: string
  }
  reason: string
  refundAmount?: string
  exchangeItems?: string[]
  processDescription: string
  aicheck:string
  applyTime: string
  orderInfo: {
    orderId: string
    buyer: string
    seller: string
    orderTime: string
    totalAmount: string
  }
  proofImageList?: string[]
  description?: string
}

const props = defineProps<{
  application: AfterSalesApplication
}>()

const emit = defineEmits<{
  close: []
  approve: [applicationId: string]
  reject: [applicationId: string]
}>()

const selectedImage = ref<string | null>(null)

  const handleApprove = async() => {
    await ElMessageBox.confirm('确定要通过申请吗？', '提示', {
      type: 'warning'
    })
    emit('approve', props.application.id)
}

const handleReject = async() => {
  await ElMessageBox.confirm('确定要驳回申请吗？', '提示', {
      type: 'warning'
    })
    emit('reject', props.application.id)
}

const viewImage = (image: string) => {
  selectedImage.value = image
}

const getTypeText = (type: string) => {
  const typeMap: { [key: string]: string } = {
    refund: '仅退款',
    exchange: '换货'
  }
  return typeMap[type] || type
}

const getStatusText = (status: string) => {
  const statusMap: { [key: string]: string } = {
    sellerPending: '待商家审核',
    adminPending: '待管理员仲裁',
    completed: '已完成',
    rejected: '管理员已驳回'
  }
  return statusMap[status] || status
}

const formatDateTime = (dateTimeString: string) => {
  return new Date(dateTimeString).toLocaleString('zh-CN')
}
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  padding: 20px;
}

.modal-content {
  background: white;
  border-radius: 12px;
  width: 100%;
  max-width: 800px;
  max-height: 90vh;
  overflow-y: auto;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 25px 30px;
  border-bottom: 1px solid #e9ecef;
  position: sticky;
  top: 0;
  background: white;
  z-index: 10;
  border-radius: 12px 12px 0 0;
}

.modal-header h2 {
  margin: 0;
  color: #1e3c72;
  font-size: 24px;
  font-weight: 600;
}

.close-btn {
  background: none;
  border: none;
  font-size: 20px;
  color: #6c757d;
  cursor: pointer;
  padding: 5px;
  border-radius: 4px;
  transition: all 0.2s ease;
}

.close-btn:hover {
  background: #f8f9fa;
  color: #495057;
}

.modal-body {
  padding: 30px;
}

.section {
  margin-bottom: 30px;
}

.section-title {
  color: #1e3c72;
  font-size: 18px;
  font-weight: 600;
  margin: 0 0 15px 0;
  padding-bottom: 10px;
  border-bottom: 2px solid #e3f2fd;
  display: flex;
  align-items: center;
  gap: 8px;
}

.section-title i {
  color: #4dabf7;
}

.basic-info-section {
  background: #f8f9fa;
  padding: 20px;
  border-radius: 8px;
  margin-bottom: 25px;
}

.info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 15px;
}

.info-item {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.info-item label {
  font-weight: 600;
  color: #495057;
  font-size: 14px;
}
.info-item span{
  color:#333;
}
.application-id {
  font-weight: 600;
  color: #333;
  font-size: 15px;
}

.application-type,
.application-status {
  padding: 6px 12px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 500;
  display: inline-block;
  width: fit-content;
}

.application-type.refund {
  background: #fff3cd;
  color: #856404;
  border: 1px solid #ffeaa7;
}

.application-type.exchange {
  background: #d1ecf1;
  color: #0c5460;
  border: 1px solid #b8e0e7;
}

.application-status.sellerPending {
  background: #fff3cd;
  color: #856404;
  border: 1px solid #ffeaa7;
}

.application-status.adminPending {
  background: #d1ecf1;
  color: #0c5460;
  border: 1px solid #b8e0e7;
}

.application-status.completed {
  background: #d4edda;
  color: #155724;
  border: 1px solid #c3e6cb;
}

.application-status.rejected {
  background: #f8d7da;
  color: #721c24;
  border: 1px solid #f1b0b7;
}

.order-info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 15px;
}

.amount {
  color: #e74c3c;
  font-weight: 600;
}

.product-detail {
  display: flex;
  gap: 20px;
  align-items: flex-start;
  background: #f8f9fa;
  padding: 20px;
  border-radius: 8px;
}

.product-image {
  width: 100px;
  height: 100px;
  border-radius: 8px;
  overflow: hidden;
  flex-shrink: 0;
  border: 2px solid #e9ecef;
}

.product-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.product-info h4 {
  margin: 0 0 10px 0;
  font-size: 18px;
  font-weight: 600;
  color: #333;
}

.spec {
  margin: 0 0 8px 0;
  color: #666;
  font-size: 14px;
}

.price {
  margin: 0;
  color: #e74c3c;
  font-weight: 600;
  font-size: 18px;
}

.detail-item {
  margin-bottom: 20px;
}

.detail-item label {
  font-weight: 600;
  color: #495057;
  font-size: 15px;
  display: block;
  margin-bottom: 8px;
}

.reason-box,
.description-box,
.refund-box,
.exchange-box,
.process-description-box {
  background: #f8f9fa;
  padding: 15px;
  border-radius: 8px;
  border-left: 4px solid #4dabf7;
}
.ai-check-box{
  background: #f8f9fa;
  padding: 15px;
  border-radius: 8px;
}
.reason-box p,
.description-box p,
.process-description-box p {
  margin: 0;
  color: #333;
  line-height: 1.6;
}

.refund-amount {
  display: flex;
  align-items: center;
  gap: 10px;
}

.refund-amount .label {
  font-weight: 600;
  color: #495057;
}

.refund-amount .value {
  color: #e74c3c;
  font-weight: 700;
  font-size: 18px;
}

.exchange-items {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.exchange-items .label {
  font-weight: 600;
  color: #495057;
  margin-bottom: 8px;
}

.exchange-items ul {
  margin: 0;
  padding-left: 20px;
}

.exchange-items li {
  color: #333;
  margin-bottom: 4px;
}

.image-gallery {
  display: flex;
  gap: 10px;
  flex-wrap: wrap;
  margin-top: 10px;
}

.image-item {
  width: 120px;
  height: 120px;
  border-radius: 8px;
  overflow: hidden;
  cursor: pointer;
  transition: all 0.2s ease;
  border: 2px solid transparent;
  position: relative;
}

.image-item:hover {
  transform: scale(1.05);
  border-color: #4dabf7;
}

.image-item img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.image-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  opacity: 0;
  transition: opacity 0.2s ease;
}

.image-item:hover .image-overlay {
  opacity: 1;
}

.image-overlay i {
  color: white;
  font-size: 24px;
}

.modal-footer {
  padding: 20px 30px;
  border-top: 1px solid #e9ecef;
  position: sticky;
  bottom: 0;
  background: white;
  border-radius: 0 0 12px 12px;
}

.action-buttons {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 15px;
}

.primary-actions {
  display: flex;
  gap: 15px;
}

.btn {
  padding: 12px 24px;
  border: none;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s ease;
  display: flex;
  align-items: center;
  gap: 8px;
}

.btn-primary {
  background: #4dabf7;
  color: white;
}

.btn-primary:hover {
  background: #339af0;
}

.btn-secondary {
  background: #6c757d;
  color: white;
}

.btn-secondary:hover {
  background: #5a6268;
}

.btn-success {
  background: #28a745;
  color: white;
}

.btn-success:hover {
  background: #218838;
}

.btn-danger {
  background: #dc3545;
  color: white;
}

.btn-danger:hover {
  background: #c82333;
}

/* 图片查看器样式 */
.image-viewer-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.9);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 2000;
  padding: 20px;
}

.image-viewer-content {
  position: relative;
  max-width: 90vw;
  max-height: 90vh;
}

.image-viewer-content img {
  max-width: 100%;
  max-height: 90vh;
  object-fit: contain;
  border-radius: 8px;
}

.image-viewer-content .close-btn {
  position: absolute;
  top: -40px;
  right: 0;
  background: rgba(255, 255, 255, 0.2);
  color: white;
}

.image-viewer-content .close-btn:hover {
  background: rgba(255, 255, 255, 0.3);
}

@media (max-width: 768px) {
  .modal-content {
    margin: 10px;
    max-height: 95vh;
  }

  .modal-body {
    padding: 20px;
  }

  .info-grid,
  .order-info-grid {
    grid-template-columns: 1fr;
  }

  .product-detail {
    flex-direction: column;
    text-align: center;
  }

  .action-buttons {
    flex-direction: column;
  }

  .primary-actions {
    width: 100%;
  }

  .primary-actions .btn {
    flex: 1;
    justify-content: center;
  }

  .image-gallery {
    justify-content: center;
  }
}
</style>