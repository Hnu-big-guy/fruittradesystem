<template>
<button class="fixed-home-btn" @click="goToHome">
      <span class="iconfont icon-shouye"></span>
    </button>
</template>

<script setup lang='ts'>
import { useRouter } from 'vue-router';
const router = useRouter()
const goToHome = () => {
  router.push('/welcome')
}
</script>

<style scoped>
.fixed-home-btn {
  position: fixed;
  top: 85px; /* 放在Header下方一点 */
  left: 20px;
  width: 50px;
  height: 50px;
  border-radius: 50%;
  background: var(--primary-color, #27ba9b);
  border: none;
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  z-index: 999;
  box-shadow: 0 4px 12px rgba(39, 186, 155, 0.4);
  transition: all 0.3s ease;
}

.fixed-home-btn:hover {
  background: var(--primary-dark, #1e9e85);
  transform: scale(1.1);
  box-shadow: 0 6px 20px rgba(39, 186, 155, 0.6);
}

.fixed-home-btn .iconfont {
  font-size: 24px;
}
</style>
