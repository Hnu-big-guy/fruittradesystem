package com.js.fruit_trade_system.pojo;

import lombok.Data;
import java.time.LocalDateTime;

@Data
public class RagConversation {

    /**
     * 会话ID
     */
    private Long id;

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 消息ID
     */
    private String sessionId;

    /**
     * 会话标题
     */
    private String title;

    /**
     * 首问题
     */
    private String firstQuestion;

    /**
     * 消息数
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

    /**
     * 删除时间
     */
    private LocalDateTime deletedAt;
}
