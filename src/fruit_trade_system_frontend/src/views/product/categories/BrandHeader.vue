<template>
  <!-- 顶部品牌栏 -->
  <header class="cart-header">
    <div class="header-left">
      <!-- 移动端返回按钮 -->
      <div class="mobile-back mobile-only" @click="goBack">
        <el-icon><ArrowLeft /></el-icon>
        <span class="back-text">返回</span>
      </div>
      
      <!-- PC端Logo -->
      <div class="logo pc-only">
        <img src="../../../assets/img/logo.png" alt="" @click="goToHome">
      </div>
    </div>
    
    <div class="carttitle">
      <span>分类筛选</span>
    </div>
  </header>
</template>

<script setup>
import { useRouter } from 'vue-router';
import { ArrowLeft } from '@element-plus/icons-vue';

const router = useRouter();

const goToHome = () => {
  router.push('/home');
};

const goBack = () => {
  // 如果历史记录中有上一页则返回，否则返回首页
  if (window.history.length > 1) {
    router.go(-1);
  } else {
    router.push('/home');
  }
};
</script>

<style scoped>
.cart-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px;
  background-color: var(--bg-card);
  border-bottom: 1px solid #eee;
  margin: 0 auto;
  width: 1000px;
  background-color: rgba(0,0,0,0);
  position: relative;
}

.header-left {
  display: flex;
  align-items: center;
}

.logo img {
  width: 175px;
  height: 80px;
  cursor: pointer;
}

.carttitle {
  font-size: 18px;
  font-weight: bold;
  position: absolute;
  left: 210px;
  border-left: 2px solid #5EB69C;
}

.carttitle span {
  margin-left: 15px;
}

/* 移动端返回按钮样式 */
.mobile-only{
  display: none !important;
}
.mobile-back {
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  padding: 8px 12px;
  border-radius: 4px;
  transition: background-color 0.3s;
}

.mobile-back:hover {
  background-color: #f5f5f5;
}

.mobile-back .el-icon {
  font-size: 18px;
  color: #333;
}

.back-text {
  font-size: 14px;
  color: #333;
  font-weight: 500;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .cart-header {
    width: 100%;
    padding: 12px 16px;
    justify-content: center;
    position: relative;
  }
  
  .header-left {
    position: absolute;
    left: 16px;
  }
  
  .carttitle {
    position: static;
    border-left: none;
    margin-left: 0;
    text-align: center;
  }
  
  .carttitle span {
    margin-left: 0;
  }
  
  /* 移动端隐藏PC端元素 */
  .pc-only {
    display: none !important;
  }
  
  .mobile-only {
    display: flex !important;
  }
}

@media (max-width: 375px) {
  .cart-header {
    padding: 10px 12px;
  }
  
  .mobile-back {
    padding: 6px 10px;
    gap: 6px;
  }
  
  .mobile-back .el-icon {
    font-size: 16px;
  }
  
  .back-text {
    font-size: 13px;
  }
  
  .carttitle span {
    font-size: 16px;
  }
}
</style>