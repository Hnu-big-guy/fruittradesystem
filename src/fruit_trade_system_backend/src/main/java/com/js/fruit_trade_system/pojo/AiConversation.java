package com.js.fruit_trade_system.pojo;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * AI对话会话表实体类
 */
@Data
public class AiConversation {
    /**
     * 会话ID
     */
    private Long id;
    
    /**
     * 用户ID
     */
    private Long userId;
    
    /**
     * 会话标识
     */
    private String sessionId;
    
    /**
     * 会话标题
     */
    private String title;
    
    /**
     * 会话首个问题
     */
    private String firstQuestion;
    
    /**
     * 消息数量
     */
    private Integer messageCount;
    
    /**
     * 会话状态：0-结束，1-进行中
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
}