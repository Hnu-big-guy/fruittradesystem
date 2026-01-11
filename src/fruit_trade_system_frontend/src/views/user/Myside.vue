<template>
  <div class="side-menu">
    <div id="menu">
      <dl class="menu-group">
        <dt class="menu-title">
          <span class="iconfont icon-icon-test3"></span>
          设置
        </dt>
        <dd :class="{ active: $route.name === 'Myinfo' }">
          <router-link :to="{ name: 'Myinfo' }">个人信息</router-link>
        </dd>
        <dd :class="{ active: $route.name === 'Mypsw' }">
          <router-link :to="{ name: 'Mypsw' }">修改密码</router-link>
        </dd>
        <dd :class="{ active: $route.name === 'Myaddress' }">
          <router-link :to="{ name: 'Myaddress' }">收货地址</router-link>
        </dd>
        <dd :class="{ active: $route.name === 'Myshop' }">
          <router-link :to="{ name: 'Myshop' }">我的店铺</router-link>
        </dd>
        <dd :class="{ active: $route.name === 'Myafter' }">
          <router-link :to="{ name: 'Myafter' }">我的售后</router-link>
        </dd>
        <dd :class="{ active: $route.name === 'Myfollow' }">
          <router-link :to="{ name: 'Myfollow' }">我的关注</router-link>
        </dd>
        <dd :class="{ active: $route.name === 'Myfavorites' }">
          <router-link :to="{ name: 'Myfavorites' }">我的收藏</router-link>
        </dd>
        <dd :class="{ active: $route.name === 'Mydiscount' }">
          <router-link :to="{ name: 'Mydiscount' }">我的优惠</router-link>
        </dd>
        <dd :class="{ active: $route.name === 'Mycomment' }">
          <router-link :to="{ name: 'Mycomment' }">我的评价</router-link>
        </dd>
      </dl>
    </div>
  </div>
</template>

<script setup>
import { useRoute } from 'vue-router'

const $route = useRoute()
</script>

<style scoped>
.side-menu {
  position: fixed;
  top: 120px;
  left: calc(50% - 580px);
  width: 220px;
  height: calc(100vh - 140px);
  overflow-y: auto;
  background: var(--bg-card, #ffffff);
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  z-index: 100;
  scrollbar-width: thin;
  scrollbar-color: var(--border-color, #e0e0e0) transparent;
}

.side-menu::-webkit-scrollbar {
  width: 6px;
}

.side-menu::-webkit-scrollbar-track {
  background: transparent;
}

.side-menu::-webkit-scrollbar-thumb {
  background-color: var(--border-color, #e0e0e0);
  border-radius: 3px;
}

.menu-group {
  margin: 0;
  padding: 20px 0;
}

.menu-title {
  display: flex;
  align-items: center;
  padding: 12px 24px;
  font-size: 16px;
  font-weight: 600;
  color: var(--text-primary, #333333);
  border-bottom: 1px solid var(--border-color, #f0f0f0);
  margin-bottom: 8px;
}

.menu-title .iconfont {
  font-size: 20px;
  margin-right: 10px;
  color: var(--primary-color, #27ba9b);
}

.menu-group dd {
  margin: 0;
  padding: 0 24px;
  height: 48px;
  display: flex;
  align-items: center;
  border-left: 3px solid transparent;
  transition: all 0.2s ease;
  cursor: pointer;
}

.menu-group dd:hover {
  background: var(--bg-hover, rgba(39, 186, 155, 0.05));
}

.menu-group dd a {
  display: block;
  width: 100%;
  height: 100%;
  line-height: 48px;
  text-decoration: none;
  color: var(--text-secondary, #666666);
  font-size: 14px;
  font-weight: 500;
  transition: color 0.2s ease;
}

.menu-group dd:hover a {
  color: var(--primary-color, #27ba9b);
}

.menu-group dd.active {
  background: var(--primary-light, rgba(39, 186, 155, 0.1));
  border-left: 3px solid var(--primary-color, #27ba9b);
}

.menu-group dd.active a {
  color: var(--primary-color, #27ba9b);
  font-weight: 600;
}
@media (max-width:1024px) {
  .side-menu {
    left: 10px;
  }
}
@media (max-width: 768px) {
  .side-menu {
    display: none;
  }
}
</style>