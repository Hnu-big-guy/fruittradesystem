package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.RagConversation;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * RAG对话会话Mapper接口
 */
@Mapper
public interface RagConversationMapper {

    /**
     * 插入新的RAG对话会话
     * @param conversation RAG对话会话对象
     * @return 插入的行数
     */
    @Insert("INSERT INTO rag_conversation (user_id, session_id, title, first_question, message_count, status) " +
            "VALUES (#{userId}, #{sessionId}, #{title}, #{firstQuestion}, #{messageCount}, #{status})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(RagConversation conversation);

    /**
     * 根据会话ID查找RAG对话会话
     * @param sessionId 会话ID
     * @return RAG对话会话对象
     */
    @Select("SELECT * FROM rag_conversation WHERE session_id = #{sessionId} AND deleted_at IS NULL")
    RagConversation findBySessionId(String sessionId);

    /**
     * 根据用户ID查找RAG对话会话列表
     * @param userId 用户ID
     * @return RAG对话会话列表
     */
    @Select("SELECT * FROM rag_conversation WHERE user_id = #{userId} AND deleted_at IS NULL ORDER BY created_at DESC")
    List<RagConversation> findByUserId(Long userId);

    /**
     * 更新消息数量
     * @param id 会话ID
     * @param messageCount 消息数量
     * @return 更新的行数
     */
    @Update("UPDATE rag_conversation SET message_count = #{messageCount}, updated_at = NOW() WHERE id = #{id}")
    int updateMessageCount(Long id, Integer messageCount);

    /**
     * 根据ID删除RAG对话会话（软删除）
     * @param id 会话ID
     * @return 更新的行数
     */
    @Update("UPDATE rag_conversation SET deleted_at = NOW(), updated_at = NOW(), status = 0 WHERE id = #{id}")
    int deleteById(Long id);

    /**
     * 根据会话ID删除RAG对话会话（软删除）
     * @param sessionId 会话ID
     * @return 更新的行数
     */
    @Update("UPDATE rag_conversation SET deleted_at = NOW(), updated_at = NOW(), status = 0 WHERE session_id = #{sessionId}")
    int deleteBySessionId(String sessionId);

    /**
     * 根据会话ID更新标题
     * @param sessionId 会话ID
     * @param title 新标题
     * @return 更新的行数
     */
    @Update("UPDATE rag_conversation SET title = #{title}, updated_at = NOW() WHERE session_id = #{sessionId}")
    int updateTitleBySessionId(String sessionId, String title);

    /**
     * 根据用户ID统计RAG对话会话数量
     * @param userId 用户ID
     * @return 对话会话数量
     */
    @Select("SELECT COUNT(*) FROM rag_conversation WHERE user_id = #{userId} AND deleted_at IS NULL")
    int countByUserId(Long userId);
}
