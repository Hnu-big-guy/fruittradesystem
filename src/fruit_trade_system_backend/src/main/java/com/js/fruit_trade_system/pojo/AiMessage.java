package com.js.fruit_trade_system.pojo;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * AI对话消息表实体类
 */
@Data
public class AiMessage {
    /**
     * 消息ID
     */
    private Long id;
    
    /**
     * 会话ID
     */
    private Long conversationId;
    
    /**
     * 消息类型：1-用户消息，2-助手消息
     */
    private Integer messageType;
    
    /**
     * 消息内容
     */
    private String content;
    
    /**
     * 图片内容（JSON格式存储）
     */
    private String images;
    
    /**
     * 消耗的token数量
     */
    private Integer tokensUsed;
    
    /**
     * 响应时间（毫秒）
     */
    private Integer responseTime;
    
    /**
     * 使用的AI模型
     */
    private String modelUsed;
    
    /**
     * 是否有帮助：0-无帮助，1-有帮助
     */
    private Integer isHelpful;
    
    /**
     * 创建时间
     */
    private LocalDateTime createdAt;
}