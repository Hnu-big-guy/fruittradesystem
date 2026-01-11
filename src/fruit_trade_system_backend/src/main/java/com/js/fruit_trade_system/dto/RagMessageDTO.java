package com.js.fruit_trade_system.dto;

import lombok.Data;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

/**
 * RAG消息DTO
 */
@Data
public class RagMessageDTO {

    /**
     * 消息ID
     */
    private Long id;

    /**
     * 会话ID
     */
    private String sessionId;

    /**
     * 用户问题
     */
    private String question;

    /**
     * RAG回答
     */
    private String answer;

    /**
     * 来源文档
     */
    private List<Map<String, Object>> sources;

    /**
     * 使用的token数量
     */
    private Integer tokensUsed;

    /**
     * 查询耗时（毫秒）
     */
    private Integer queryTime;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;

    /**
     * 是否来自用户
     */
    private Boolean fromUser = true;
}
