package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.RagQueryDTO;
import com.js.fruit_trade_system.dto.RagConversationDTO;
import com.js.fruit_trade_system.dto.RagMessageDTO;

import java.util.List;
import java.util.Map;

/**
 * RAG服务接口
 */
public interface RagService {

    /**
     * 执行RAG查询
     * @param queryDTO RAG查询请求
     * @return RAG查询响应
     */
    RagMessageDTO query(RagQueryDTO queryDTO);

    /**
     * 获取RAG服务健康状态
     * @return 健康状态信息
     */
    Map<String, Object> getHealthStatus();

    /**
     * 获取RAG系统信息
     * @return 系统信息
     */
    Map<String, Object> getSystemInfo();

    /**
     * 获取同步状态
     * @return 同步状态信息
     */
    Map<String, Object> getSyncStatus();

    /**
     * 执行数据同步
     * @param force 是否强制同步
     * @return 同步结果
     */
    Map<String, Object> syncData(boolean force);

    /**
     * 获取用户的RAG对话列表
     * @param userId 用户ID
     * @return RAG对话列表
     */
    List<RagConversationDTO> getUserConversations(Long userId);

    /**
     * 获取对话的消息列表
     * @param sessionId 会话ID
     * @return 消息列表
     */
    List<RagMessageDTO> getConversationMessages(String sessionId);

    /**
     * 删除对话
     * @param sessionId 会话ID
     * @return 是否删除成功
     */
    boolean deleteConversation(String sessionId);

    /**
     * 测试RAG服务连接
     * @return 连接测试结果
     */
    Map<String, Object> testConnection();
}
