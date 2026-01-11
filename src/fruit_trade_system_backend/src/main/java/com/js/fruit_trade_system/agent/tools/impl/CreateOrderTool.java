package com.js.fruit_trade_system.agent.tools.impl;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.StepResult;
import com.js.fruit_trade_system.agent.tools.AgentTool;
import com.js.fruit_trade_system.dto.CreateOrderDTO;
import com.js.fruit_trade_system.service.AddressService;
import com.js.fruit_trade_system.service.CartService;
import com.js.fruit_trade_system.service.OrderService;
import com.js.fruit_trade_system.vo.CartSettlementVO;
import com.js.fruit_trade_system.vo.CartVO;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
public class CreateOrderTool implements AgentTool {

    @Autowired
    private OrderService orderService;

    @Autowired
    private CartService cartService;

    @Autowired
    private AddressService addressService;

    @Override
    public String getName() {
        return "createOrder";
    }

    @Override
    public String getDescription() {
        return "创建订单";
    }

    @Override
    public StepResult execute(Map<String, Object> parameters, Long userId, AgentState state) {
        try {
            List<CartVO> cartList = cartService.getCartList(userId);

            if (cartList.isEmpty()) {
                return StepResult.failure("CART_EMPTY", "购物车是空的，无法创建订单");
            }

            List<Long> productIds = cartList.stream()
                    .map(CartVO::getProductId)
                    .collect(Collectors.toList());

            CartSettlementVO settlement = cartService.getCartSettlement(userId, productIds);

            var defaultAddress = addressService.getDefaultAddress(userId);
            if (defaultAddress == null) {
                return StepResult.failure("NO_ADDRESS", "请先设置收货地址");
            }

            CreateOrderDTO dto = new CreateOrderDTO();
            dto.setUserId(userId);
            dto.setReceiverName(defaultAddress.getReceiverName());
            dto.setReceiverPhone(defaultAddress.getReceiverPhone());
            dto.setReceiverAddress(defaultAddress.getProvince() + defaultAddress.getCity() + 
                                  defaultAddress.getDistrict() + defaultAddress.getDetailAddress());
            dto.setProductIds(productIds);

            String orderNo = orderService.createOrderFromCart(dto);

            log.info("创建订单成功 - 用户ID: {}, 订单号: {}", userId, orderNo);

            StringBuilder message = new StringBuilder();
            message.append("订单创建成功！\n");
            message.append("订单号: ").append(orderNo).append("\n");
            message.append("商品数量: ").append(cartList.size()).append(" 件\n");
            message.append("总金额: ¥").append(settlement.getPayAmount()).append("\n");
            message.append("收货地址: ").append(defaultAddress.getProvince())
                   .append(defaultAddress.getCity())
                   .append(defaultAddress.getDistrict())
                   .append(defaultAddress.getDetailAddress());

            Map<String, Object> data = Map.of(
                    "orderNo", orderNo,
                    "totalPrice", settlement.getPayAmount(),
                    "address", defaultAddress.getProvince() + defaultAddress.getCity() + 
                              defaultAddress.getDistrict() + defaultAddress.getDetailAddress()
            );

            return StepResult.success(message.toString(), data);

        } catch (Exception e) {
            log.error("创建订单失败", e);
            return StepResult.failure("CREATE_ORDER_ERROR", "创建订单失败: " + e.getMessage());
        }
    }
}
