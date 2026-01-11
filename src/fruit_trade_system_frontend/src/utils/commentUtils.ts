import { userApi } from '@/apis/user'
import type { commentDetailRes } from '@/types/commentType';
/**
 * 为评论列表添加用户信息
 * @param comments 原始评论列表
 * @returns 添加了用户信息的评论列表
 */
export const enhanceCommentsWithUserInfo = async (
  comments: commentDetailRes[]
): Promise<(commentDetailRes & { customerName: string; customerAvatar: string })[]> => {
  if (!comments || comments.length === 0) {
    return []
  }
  
  try {
    // 1. 提取所有不重复的用户ID
    const userIds = [...new Set(comments.map(comment => comment.customerId))]
    
    // 2. 并发获取所有用户信息
    const userPromises = userIds.map(async (id) => {
      try {
        const response = await userApi.getUserInfoById(id)
        return { id, response }
      } catch (error) {
        console.error(`获取用户 ${id} 信息失败:`, error)
        return { id, response: null }
      }
    })
    
    const userResults = await Promise.all(userPromises)
    
    // 3. 构建用户信息映射表（修正类型问题）
    const userMap = new Map<number, { username: string; avatar: string }>()
    
    userResults.forEach((result) => {
      const { id, response } = result
      
      if (response?.code === 1 && response.data) {
        userMap.set(id, {
          username: response.data.username || `用户${id}`,
          avatar: response.data.avatar || "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png"
        })
      } else {
        // 使用默认信息
        userMap.set(id, {
          username: `用户${id}`,
          avatar: "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png"
        })
      }
    })
    
    // 4. 合并评论和用户信息
    return comments.map(comment => {
      const userInfo = userMap.get(comment.customerId) || {
        username: `用户${comment.customerId}`,
        avatar: "https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png"
      }
      
      return {
        ...comment,
        customerName: userInfo.username,
        customerAvatar: userInfo.avatar
      }
    })
    
  } catch (error) {
    console.error('enhanceCommentsWithUserInfo 失败:', error)
    // 即使失败也返回带默认用户信息的评论
    return comments.map(comment => ({
      ...comment,
      customerName: `用户${comment.customerId}`,
      customerAvatar: 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/default-avatar.png'
    }))
  }
}