<template>
  <div class="my-follow">
    <h3>我的关注</h3>
    <span>{{ followingList.length }}人</span>

    <!-- 加载状态 -->
    <div v-if="loading" class="loading-container">
      <el-skeleton :rows="5" animated />
    </div>

    <div v-else class="follow-info">
      <ul>
        <li 
          v-for="(user, index) in followingList" 
          :key="user.id"
          :style="{ animationDelay: `${(index + 1) * 0.1}s` }"
          @click="goToShop(user.id)"
        >
          <!-- 头像 -->
          <div class="user-avatar">
            <img :src="getUserAvatar(user.avatar)" :alt="user.username" >
          </div>
          <h4>{{ user.shopName || user.username }}</h4>
          <p>{{ user.slogan || '这个用户很懒，什么都没有写' }}</p>
          <div 
            class="follow-btn" 
            :class="{ unfollow: !user.isFollowing }"
            @click.stop="toggleFollow(user)"
          >
            <span class="iconfont" :class="user.isFollowing ? 'icon-success' : 'icon-add'"></span>
            {{ user.isFollowing ? '已关注' : '关注' }}
          </div>
          <span class="user-level">Lv.{{ user.userLevel }}</span>
        </li>
      </ul>

      <!-- 空状态 -->
      <div v-if="followingList.length === 0 && !loading" class="empty-state">
        <span class="iconfont icon-star"></span>
        <h4>暂无关注</h4>
        <p>您还没有关注任何用户</p>
        <button class="action-btn" @click="goToDiscover">去发现</button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage,ElLoading } from 'element-plus'
import { followApi } from '@/apis/follow'
import { requestUtils } from '@/utils/request'

const router = useRouter()

// 默认头像URL
const defaultAvatar = 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png'

// 响应式数据
const followingList = ref([])
const loading = ref(false)

// 获取用户头像
const getUserAvatar = (avatar) => {
  if (avatar) {
    if (avatar.startsWith('http')) {
      return avatar
    }
    // 如果头像不是完整URL，可以根据实际情况处理
    return avatar
  }
  return defaultAvatar
}

// 加载关注列表
const loadFollowingList = async () => {
  const loadingInstance = ElLoading.service({
    lock: true,
    text: '加载中...',
  })
  try {
    loading.value = true
    const response = await followApi.getFollowingList()
    
    if (response.code === 1 && response.data) {
      // 为每个用户添加 isFollowing 状态
      followingList.value = response.data.map(user => ({
        ...user,
        isFollowing: true
      }))
    } else {
      ElMessage.error(response.msg || '获取关注列表失败')
    }
  } catch (error) {
    console.error('获取关注列表失败:', error)
    ElMessage.error('获取关注列表失败')
  } finally {
    loading.value = false
    loadingInstance.close()
  }
}
const goToShop = (userId) => {
  router.push(`/shop/${userId}`)
}
// 切换关注状态
const toggleFollow = async (user) => {
  try {
    if (user.isFollowing) {
      // 取消关注
      const response = await followApi.removeFollow(user.id)
      if (response.code === 1) {
        user.isFollowing = false
        // 从列表中移除
        followingList.value = followingList.value.filter(u => u.id !== user.id)
        requestUtils.clearAllCache()
        ElMessage.success('取消关注成功')
      }
    } else {
      // 添加关注
      const response = await followApi.addFollow(user.id)
      if (response.code === 1) {
        user.isFollowing = true
        ElMessage.success('关注成功')
      }
    }
  } catch (error) {
    console.error('操作失败:', error)
    ElMessage.error('操作失败，请重试')
  }
}

// 去发现页面
const goToDiscover = () => {
  router.push('/home')
}

// 组件挂载时加载数据
onMounted(() => {
  loadFollowingList()
})
</script>

<style scoped>
/* 我的关注页面右侧样式 */
.my-follow {
  flex: 1;
  background: var(--bg-card);
  border-radius: 8px;
}

.my-follow h3 {
  font-size: 22px;
  color: var(--text-primary);
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid #e9ecef;
}

.my-follow > span {
  color: #666;
  font-size: 14px;
  margin-left: 10px;
}

/* 关注列表样式 */
.follow-info ul {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 20px;
  margin-top: 20px;
  list-style: none; /* 移除列表标记 */
  padding: 0; /* 移除默认内边距 */
}

.follow-info li {
  cursor: pointer;
  background: var(--bg-third);
  border: 1px solid var(--green-hover);
  border-radius: 8px;
  padding: 20px;
  transition: all 0.3s ease;
  position: relative;
  display: flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
  opacity: 0;
  animation: fadeInUp 0.5s ease forwards;
  list-style: none; /* 确保li元素也没有标记 */
}

.follow-info li:hover {
  transform: translateY(-5px);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
  border-color: #27ba9b;
}

/* 头像样式 */
.user-avatar {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  overflow: hidden;
  margin-bottom: 15px;
  border: 3px solid #f0f9f7;
}

.user-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

/* 用户信息样式 */
.follow-info h4 {
  font-size: 18px;
  color: var(--text-primary);
  margin-bottom: 8px;
}

.follow-info p {
  color: #666;
  font-size: 14px;
  margin-bottom: 15px;
  line-height: 1.4;
  display: -webkit-box;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

/* 关注按钮样式 */
.follow-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  background: #f0f9f7;
  color: #27ba9b;
  padding: 8px 15px;
  border-radius: 20px;
  font-size: 14px;
  transition: all 0.3s;
  cursor: pointer;
  width: 100%;
  max-width: 120px;
}

.user-level {
  position: absolute;
  top: 15px;
  right: 15px;
  background: linear-gradient(135deg, #27ba9b, #1e9e85);
  color: white;
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 600;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
  z-index: 1;
}

.follow-btn:hover {
  background: #e0f2ed;
}

.follow-btn .iconfont {
  margin-right: 5px;
  font-size: 16px;
}

/* 取消关注状态 */
.follow-btn.unfollow {
  background: #f8f9fa;
  color: #666;
}

.follow-btn.unfollow:hover {
  background: #e9ecef;
}

/* 空状态和动画样式保持不变 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #999;
  grid-column: 1 / -1;
}

.empty-state .iconfont {
  font-size: 60px;
  margin-bottom: 15px;
  display: block;
}

.empty-state h4 {
  font-size: 18px;
  margin-bottom: 10px;
}

.empty-state p {
  font-size: 14px;
  margin-bottom: 20px;
}

.action-btn {
  background: #27ba9b;
  color: white;
  border: none;
  border-radius: 4px;
  padding: 10px 20px;
  cursor: pointer;
  transition: background 0.3s;
  font-size: 14px;
}

.action-btn:hover {
  background: #1e9e85;
}

.loading-container {
  padding: 40px 0;
}

@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@media (max-width: 768px) {
  .follow-info ul {
    grid-template-columns: 1fr;
  }
  .my-follow h3{
    display: none;
  }
  .my-follow {
    padding: 15px;
  }
}
</style>