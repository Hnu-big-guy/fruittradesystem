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
public class AddFavoriteTool implements AgentTool {

    @Autowired
    private FavoriteService favoriteService;

    @Override
    public String getName() {
        return "addFavorite";
    }

    @Override
    public String getDescription() {
        return "添加收藏";
    }

    @Override
    public StepResult execute(Map<String, Object> parameters, Long userId, AgentState state) {
        try {
            Long fruitId = getLongParameter(parameters, "fruitId");

            if (fruitId == null) {
                Object lastSearchResult = state.getFromContext("lastSearchResult");
                if (lastSearchResult instanceof java.util.List) {
                    java.util.List<?> list = (java.util.List<?>) lastSearchResult;
                    if (!list.isEmpty()) {
                        fruitId = (Long) list.get(0);
                    }
                }
            }

            if (fruitId == null) {
                return StepResult.failure("PARAM_ERROR", "未指定要收藏的商品");
            }

            boolean result = favoriteService.addFavorite(userId, fruitId);

            log.info("添加收藏 - 用户ID: {}, 商品ID: {}, 结果: {}", userId, fruitId, result);

            if (result) {
                return StepResult.success("已添加到收藏", Map.of("fruitId", fruitId));
            } else {
                return StepResult.failure("ADD_FAVORITE_ERROR", "添加收藏失败");
            }

        } catch (Exception e) {
            log.error("添加收藏失败", e);
            return StepResult.failure("ADD_FAVORITE_ERROR", "添加收藏失败: " + e.getMessage());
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
