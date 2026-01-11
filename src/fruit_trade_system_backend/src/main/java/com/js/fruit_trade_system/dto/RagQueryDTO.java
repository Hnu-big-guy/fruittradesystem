package com.js.fruit_trade_system.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;
import jakarta.validation.constraints.NotBlank;
import lombok.NonNull;

/**
 * RAG查询请求DTO
 */
@Data
public class RagQueryDTO {

    /**
     * 用户ID
     */
    @NotNull(message = "用户ID不能为空")
    private Long userId;

    /**
     * 用户问题
     */
    @NotBlank(message = "问题不能为空")
    private String question;

    /**
     * 会话ID，如果为空则创建新会话
     */
    private String sessionId;

    /**
     * 返回的文档数量
     */
    private Integer k = 5;
}
