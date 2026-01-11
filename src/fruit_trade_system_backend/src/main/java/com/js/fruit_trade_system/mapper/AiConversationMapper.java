package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.AiConversation;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface AiConversationMapper {

  @Insert("INSERT INTO tb_ai_conversations (user_id, session_id, title, first_question, message_count, status) " +
      "VALUES (#{userId}, #{sessionId}, #{title}, #{firstQuestion}, #{messageCount}, #{status})")
  @Options(useGeneratedKeys = true, keyProperty = "id")
  int insert(AiConversation conversation);

  @Select("SELECT * FROM tb_ai_conversations WHERE session_id = #{sessionId} AND status = 1")
  AiConversation findBySessionId(String sessionId);

  @Select("SELECT * FROM tb_ai_conversations WHERE user_id = #{userId} AND status = 1 ORDER BY created_at DESC")
  List<AiConversation> findByUserId(Long userId);

  @Update("UPDATE tb_ai_conversations SET message_count = #{messageCount}, updated_at = NOW() WHERE id = #{id}")
  int updateMessageCount(Long id, Integer messageCount);

  @Update("UPDATE tb_ai_conversations SET status = 0, updated_at = NOW() WHERE id = #{id}")
  int deleteById(Long id);

  @Update("UPDATE tb_ai_conversations SET status = 0, updated_at = NOW() WHERE session_id = #{sessionId}")
  int deleteBySessionId(String sessionId);

  @Update("UPDATE tb_ai_conversations SET title = #{title}, updated_at = NOW() WHERE session_id = #{sessionId}")
  int updateTitleBySessionId(String sessionId, String title);
}