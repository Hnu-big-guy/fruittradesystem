package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.AiMessage;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface AiMessageMapper {

  @Insert("INSERT INTO tb_ai_messages (conversation_id, message_type, content, images, tokens_used, response_time, model_used, is_helpful) " +
      "VALUES (#{conversationId}, #{messageType}, #{content}, #{images}, #{tokensUsed}, #{responseTime}, #{modelUsed}, #{isHelpful})")
  @Options(useGeneratedKeys = true, keyProperty = "id")
  int insert(AiMessage message);

  @Select("SELECT * FROM tb_ai_messages WHERE conversation_id = #{conversationId} ORDER BY created_at ASC")
  List<AiMessage> findByConversationId(Long conversationId);

  @Select("SELECT m.* FROM tb_ai_messages m " +
      "JOIN tb_ai_conversations c ON m.conversation_id = c.id " +
      "WHERE c.session_id = #{sessionId} AND c.status = 1 ORDER BY m.created_at ASC")
  List<AiMessage> findBySessionId(String sessionId);
}