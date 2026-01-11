package com.js.fruit_trade_system.agent.tools.impl;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.github.pagehelper.PageInfo;
import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.StepResult;
import com.js.fruit_trade_system.agent.tools.AgentTool;
import com.js.fruit_trade_system.pojo.Fruit;
import com.js.fruit_trade_system.service.FruitService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
public class SearchFruitTool implements AgentTool {

    @Autowired
    private FruitService fruitService;

    @Override
    public String getName() {
        return "searchFruit";
    }

    @Override
    public String getDescription() {
        return "搜索水果商品";
    }

    @Override
    public StepResult execute(Map<String, Object> parameters, Long userId, AgentState state) {
        try {
            String keyword = (String) parameters.get("fruitName");
            String sortBy = (String) parameters.get("sortBy");

            log.info("搜索水果 - 用户ID: {}, 关键词: {}, 排序: {}", userId, keyword, sortBy);

            PageInfo<Fruit> searchResult = fruitService.searchFruits(keyword, 1, 10);
            List<Fruit> fruits = searchResult.getList();

            if (fruits.isEmpty()) {
                return StepResult.success("未找到相关水果", fruits);
            }

            if ("price".equals(sortBy)) {
                fruits.sort((a, b) -> a.getPrice().compareTo(b.getPrice()));
            } else if ("rating".equals(sortBy)) {
                fruits.sort((a, b) -> b.getRating().compareTo(a.getRating()));
            } else if ("sales".equals(sortBy)) {
                fruits.sort((a, b) -> b.getSaleCount().compareTo(a.getSaleCount()));
            }

            StringBuilder message = new StringBuilder();
            message.append("为您找到 ").append(fruits.size()).append(" 个相关水果：\n\n");
            for (int i = 0; i < Math.min(5, fruits.size()); i++) {
                Fruit fruit = fruits.get(i);
                message.append(i + 1).append(". ").append(fruit.getName())
                       .append(" - ¥").append(fruit.getPrice())
                       .append("/").append(fruit.getUnit())
                       .append(" (销量: ").append(fruit.getSaleCount())
                       .append(", 评分: ").append(fruit.getRating()).append(")\n");
            }

            Map<String, Object> metadata = new HashMap<>();
            metadata.put("total", fruits.size());
            metadata.put("fruits", fruits);
            metadata.put("productDetails", fruits);

            return StepResult.success(message.toString(), fruits, metadata);

        } catch (Exception e) {
            log.error("搜索水果失败", e);
            return StepResult.failure("SEARCH_ERROR", "搜索水果失败: " + e.getMessage());
        }
    }
}
