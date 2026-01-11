package com.js.fruit_trade_system.agent.tools.impl;

import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.StepResult;
import com.js.fruit_trade_system.agent.tools.AgentTool;
import com.js.fruit_trade_system.dto.AddCartDTO;
import com.js.fruit_trade_system.pojo.Fruit;
import com.js.fruit_trade_system.service.CartService;
import com.js.fruit_trade_system.service.FruitService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
public class AddToCartTool implements AgentTool {

    @Autowired
    private CartService cartService;

    @Autowired
    private FruitService fruitService;

    @Override
    public String getName() {
        return "addToCart";
    }

    @Override
    public String getDescription() {
        return "添加商品到购物车";
    }

    @Override
    public StepResult execute(Map<String, Object> parameters, Long userId, AgentState state) {
        try {
            Long fruitId = getLongParameter(parameters, "fruitId");
            Integer quantity = getIntParameter(parameters, "quantity", 1);

            if (fruitId == null) {
                Object lastSearchResult = state.getFromContext("lastSearchResult");
                if (lastSearchResult instanceof java.util.List) {
                    java.util.List<?> list = (java.util.List<?>) lastSearchResult;
                    if (!list.isEmpty() && list.get(0) instanceof Fruit) {
                        fruitId = ((Fruit) list.get(0)).getId();
                    }
                }
            }

            if (fruitId == null) {
                return StepResult.failure("PARAM_ERROR", "未指定要添加的商品");
            }

            Fruit fruit = fruitService.getFruitById(fruitId);
            if (fruit == null) {
                return StepResult.failure("NOT_FOUND", "商品不存在");
            }

            AddCartDTO dto = new AddCartDTO();
            dto.setUserId(userId);
            dto.setProductId(fruitId);
            dto.setQuantity(quantity);

            cartService.addCart(dto);

            log.info("添加购物车成功 - 用户ID: {}, 商品ID: {}, 数量: {}", userId, fruitId, quantity);

            String message = String.format("已将 %s 添加到购物车，数量: %d", fruit.getName(), quantity);
            return StepResult.success(message, fruit);

        } catch (Exception e) {
            log.error("添加购物车失败", e);
            return StepResult.failure("ADD_CART_ERROR", "添加购物车失败: " + e.getMessage());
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

    private Integer getIntParameter(Map<String, Object> parameters, String key, int defaultValue) {
        Object value = parameters.get(key);
        if (value == null) {
            return defaultValue;
        }
        if (value instanceof Integer) {
            return (Integer) value;
        }
        if (value instanceof Long) {
            return ((Long) value).intValue();
        }
        if (value instanceof String) {
            try {
                return Integer.parseInt((String) value);
            } catch (NumberFormatException e) {
                return defaultValue;
            }
        }
        return defaultValue;
    }
}
