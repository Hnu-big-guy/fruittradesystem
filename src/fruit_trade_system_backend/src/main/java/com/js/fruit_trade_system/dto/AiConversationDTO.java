package com.js.fruit_trade_system.dto;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

/**
 * AI对话会话DTO
 * 整合了ChatRequest和ChatResponse的功能
 */
@Data
public class AiConversationDTO {
    /**
     * 会话ID
     */
    private Long id;

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 会话会话ID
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
     * 状态
     */
    private Integer status;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;

    /**
     * 更新时间
     */
    private LocalDateTime updatedAt;
    
    // ChatRequest相关字段
    /**
     * 消息内容
     */
    @NotBlank(message = "消息不能为空")
    private String message;
    
    /**
     * 历史消息记录
     */
    private List<AiMessageDTO> history;
    
    // ChatResponse相关字段
    /**
     * 操作状态
     */
    private boolean success;
    
    /**
     * 响应消息
     */
    private String responseMessage;
    
    /**
     * AI回复内容
     */
    private String aiResponse;
    
    /**
     * Agent元数据（包含商品详情等）
     */
    private Map<String, Object> metadata;
    
    /**
     * Agent类型
     */
    private String agentType;
    
    /**
     * Agent意图
     */
    private String intent;
}