package com.js.fruit_trade_system.dto;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * RAG对话会话DTO
 */
@Data
public class RagConversationDTO {

    /**
     * 会话ID
     */
    private String sessionId;

    /**
     * 会话标题
     */
    private String title;

    /**
     * 第一个问题
     */
    private String firstQuestion;

    /**
     * 消息数量
     */
    private Integer messageCount;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;

    /**
     * 更新时间
     */
    private LocalDateTime updatedAt;

    /**
     * 最后一条消息
     */
    private String lastMessage;

    /**
     * 最后一条消息时间
     */
    private LocalDateTime lastMessageTime;
}
