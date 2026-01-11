package com.js.fruit_trade_system.agent.tools.impl;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.StepResult;
import com.js.fruit_trade_system.agent.tools.AgentTool;
import com.js.fruit_trade_system.service.CartService;
import com.js.fruit_trade_system.vo.CartVO;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
public class ViewCartTool implements AgentTool {

    @Autowired
    private CartService cartService;

    @Override
    public String getName() {
        return "viewCart";
    }

    @Override
    public String getDescription() {
        return "查看购物车";
    }

    @Override
    public StepResult execute(Map<String, Object> parameters, Long userId, AgentState state) {
        try {
            List<CartVO> cartList = cartService.getCartList(userId);

            log.info("查看购物车 - 用户ID: {}, 商品数量: {}", userId, cartList.size());

            if (cartList.isEmpty()) {
                return StepResult.success("购物车是空的", cartList);
            }

            StringBuilder message = new StringBuilder();
            message.append("您的购物车中有 ").append(cartList.size()).append(" 件商品：\n\n");

            for (int i = 0; i < cartList.size(); i++) {
                CartVO cart = cartList.get(i);
                message.append(i + 1).append(". ").append(cart.getFruitName())
                       .append(" - ¥").append(cart.getPrice())
                       .append(" x ").append(cart.getQuantity())
                       .append(" = ¥").append(cart.getSubtotal())
                       .append("\n");
            }

            return StepResult.success(message.toString(), cartList);

        } catch (Exception e) {
            log.error("查看购物车失败", e);
            return StepResult.failure("VIEW_CART_ERROR", "查看购物车失败: " + e.getMessage());
        }
    }
}
