package com.js.fruit_trade_system.dto;

import java.time.LocalDateTime;

import lombok.Data;

/**
 * AI消息DTO
 * 整合了ChatMessage的功能
 */
@Data
public class AiMessageDTO {
    /**
     * 消息ID
     */
    private Long id;

    /**
     * 会话ID
     */
    private Long conversationId;

    /**
     * 消息类型（1: user, 2: assistant）
     */
    private Integer messageType;

    /**
     * 角色（user, assistant）
     */
    private String role;

    /**
     * 消息内容
     */
    private String content;

    /**
     * 图片
     */
    private String images;

    /**
     * 使用的token数
     */
    private Integer tokensUsed;

    /**
     * 响应时间
     */
    private Integer responseTime;

    /**
     * 使用的模型
     */
    private String modelUsed;

    /**
     * 是否有帮助
     */
    private Integer isHelpful;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;
    
    /**
     * 默认构造函数
     */
    public AiMessageDTO() {}

    /**
     * 构造函数
     * @param role 角色
     * @param content 消息内容
     */
    public AiMessageDTO(String role, String content) {
        this.role = role;
        this.content = content;
        this.messageType = "user".equals(role) ? 1 : 2;
    }
}