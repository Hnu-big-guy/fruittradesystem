package com.js.fruit_trade_system.agent.tools.impl;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.StepResult;
import com.js.fruit_trade_system.agent.tools.AgentTool;
import com.js.fruit_trade_system.pojo.FavoriteFruit;
import com.js.fruit_trade_system.service.FavoriteService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
public class ViewFavoriteTool implements AgentTool {

    @Autowired
    private FavoriteService favoriteService;

    @Override
    public String getName() {
        return "viewFavorite";
    }

    @Override
    public String getDescription() {
        return "查看收藏";
    }

    @Override
    public StepResult execute(Map<String, Object> parameters, Long userId, AgentState state) {
        try {
            List<FavoriteFruit> favoriteList = favoriteService.getFavoriteList(userId);

            log.info("查看收藏 - 用户ID: {}, 收藏数量: {}", userId, favoriteList.size());

            if (favoriteList.isEmpty()) {
                return StepResult.success("您还没有收藏任何商品", favoriteList);
            }

            StringBuilder message = new StringBuilder();
            message.append("您的收藏列表：\n\n");

            for (int i = 0; i < favoriteList.size(); i++) {
                FavoriteFruit favorite = favoriteList.get(i);
                message.append(i + 1).append(". ").append(favorite.getName())
                       .append(" - ¥").append(favorite.getPrice())
                       .append("/").append(favorite.getUnit())
                       .append("\n");
            }

            return StepResult.success(message.toString(), favoriteList);

        } catch (Exception e) {
            log.error("查看收藏失败", e);
            return StepResult.failure("VIEW_FAVORITE_ERROR", "查看收藏失败: " + e.getMessage());
        }
    }
}
