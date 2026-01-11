package com.js.fruit_trade_system.pojo;

import lombok.Data;
import java.time.LocalDateTime;

@Data
public class RagMessage {

    /**
     * 消息ID
     */
    private Long id;

    /**
     * 会话ID
     */
    private Long conversationId;

    /**
     * 消息ID（冗余，方便搜索）
     */
    private String sessionId;

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 问题
     */
    private String question;

    /**
     * 回答
     */
    private String answer;

    /**
     * 回答依据
     */
    private String sources;

    /**
     * 使用token数
     */
    private Integer tokensUsed;

    /**
     * 加载时间
     */
    private Integer queryTime;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;
}
