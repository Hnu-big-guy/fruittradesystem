package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.RagMessage;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * RAG消息Mapper接口
 */
@Mapper
public interface RagMessageMapper {

    /**
     * 插入新的RAG消息
     * @param message RAG消息对象
     * @return 插入的行数
     */
    @Insert("INSERT INTO rag_message (conversation_id, session_id, user_id, question, answer, sources, tokens_used, query_time) " +
            "VALUES (#{conversationId}, #{sessionId}, #{userId}, #{question}, #{answer}, #{sources}, #{tokensUsed}, #{queryTime})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(RagMessage message);

    /**
     * 根据会话ID查找RAG消息列表
     * @param sessionId 会话ID
     * @return RAG消息列表
     */
    @Select("SELECT * FROM rag_message WHERE session_id = #{sessionId} ORDER BY created_at ASC")
    List<RagMessage> findBySessionId(String sessionId);

    /**
     * 根据会话ID查找最新的RAG消息
     * @param sessionId 会话ID
     * @param limit 限制数量
     * @return RAG消息列表
     */
    @Select("SELECT * FROM rag_message WHERE session_id = #{sessionId} ORDER BY created_at DESC LIMIT #{limit}")
    List<RagMessage> findLatestBySessionId(String sessionId, int limit);

    /**
     * 根据用户ID查找RAG消息列表
     * @param userId 用户ID
     * @return RAG消息列表
     */
    @Select("SELECT * FROM rag_message WHERE user_id = #{userId} ORDER BY created_at DESC")
    List<RagMessage> findByUserId(Long userId);

    /**
     * 根据会话ID删除RAG消息
     * @param sessionId 会话ID
     * @return 删除的行数
     */
    @Delete("DELETE FROM rag_message WHERE session_id = #{sessionId}")
    int deleteBySessionId(String sessionId);

    /**
     * 根据会话ID统计RAG消息数量
     * @param sessionId 会话ID
     * @return 消息数量
     */
    @Select("SELECT COUNT(*) FROM rag_message WHERE session_id = #{sessionId}")
    int countBySessionId(String sessionId);

    /**
     * 根据会话ID分页查询RAG消息
     * @param sessionId 会话ID
     * @param offset 偏移量
     * @param limit 限制数量
     * @return RAG消息列表
     */
    @Select("SELECT * FROM rag_message WHERE session_id = #{sessionId} ORDER BY created_at DESC LIMIT #{limit} OFFSET #{offset}")
    List<RagMessage> findBySessionIdWithPagination(String sessionId, int offset, int limit);
}
