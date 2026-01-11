package com.js.fruit_trade_system.agent.tools.impl;

import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.StepResult;
import com.js.fruit_trade_system.agent.tools.AgentTool;
import com.js.fruit_trade_system.service.FavoriteService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.Map;

@Slf4j
@Component
public class RemoveFavoriteTool implements AgentTool {

    @Autowired
    private FavoriteService favoriteService;

    @Override
    public String getName() {
        return "removeFavorite";
    }

    @Override
    public String getDescription() {
        return "取消收藏";
    }

    @Override
    public StepResult execute(Map<String, Object> parameters, Long userId, AgentState state) {
        try {
            Long fruitId = getLongParameter(parameters, "fruitId");

            if (fruitId == null) {
                return StepResult.failure("PARAM_ERROR", "未指定要取消收藏的商品");
            }

            boolean result = favoriteService.removeFavorite(userId, fruitId);

            log.info("取消收藏 - 用户ID: {}, 商品ID: {}, 结果: {}", userId, fruitId, result);

            if (result) {
                return StepResult.success("已取消收藏", Map.of("fruitId", fruitId));
            } else {
                return StepResult.failure("REMOVE_FAVORITE_ERROR", "取消收藏失败");
            }

        } catch (Exception e) {
            log.error("取消收藏失败", e);
            return StepResult.failure("REMOVE_FAVORITE_ERROR", "取消收藏失败: " + e.getMessage());
        }
    }

    private Long getLongParameter(Map<String, Object> parameters, String key) {
        Object value = parameters.get(key);
        if (value == null) {
            return null;
        }
        if (value instanceof Long) {
            return (Long) value;
        }
        if (value instanceof Integer) {
            return ((Integer) value).longValue();
        }
        if (value instanceof String) {
            try {
                return Long.parseLong((String) value);
            } catch (NumberFormatException e) {
                return null;
            }
        }
        return null;
    }
}
