package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.AiConversationDTO;
import com.js.fruit_trade_system.dto.AiMessageDTO;

import java.util.List;
import java.util.Map;

/**
 * AI聊天服务接口
 */
public interface AIChatService {

    /**
     * 处理AI对话
     */
    AiConversationDTO chat(AiConversationDTO conversationDTO);

    /**
     * 获取用户的所有对话列表
     */
    List<AiConversationDTO> getUserConversations(Long userId);

    /**
     * 获取特定会话的完整消息历史
     */
    List<AiMessageDTO> getConversationMessages(String sessionId);

    /**
     * 获取对话详情（包含消息历史）
     */
    AiConversationDTO getConversationDetail(String sessionId);

    /**
     * 删除对话
     */
    boolean deleteConversation(String sessionId);

    /**
     * 更新对话标题
     */
    boolean updateConversationTitle(String sessionId, String title);

    /**
     * 获取对话统计信息
     */
    Map<String, Object> getConversationStats(String sessionId);

    /**
     * 健康检查
     */
    boolean healthCheck();

    /**
     * 测试环境变量
     */
    Map<String, Object> testEnvironmentVariable();

    /**
     * 测试连接
     */
    Map<String, Object> testConnection();
}