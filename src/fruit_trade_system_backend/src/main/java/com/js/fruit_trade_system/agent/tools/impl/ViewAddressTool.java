package com.js.fruit_trade_system.agent.tools.impl;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.StepResult;
import com.js.fruit_trade_system.agent.tools.AgentTool;
import com.js.fruit_trade_system.pojo.Address;
import com.js.fruit_trade_system.service.AddressService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
public class ViewAddressTool implements AgentTool {

    @Autowired
    private AddressService addressService;

    @Override
    public String getName() {
        return "viewAddress";
    }

    @Override
    public String getDescription() {
        return "查看收货地址";
    }

    @Override
    public StepResult execute(Map<String, Object> parameters, Long userId, AgentState state) {
        try {
            List<Address> addressList = addressService.getUserAddresses(userId);

            log.info("查看收货地址 - 用户ID: {}, 地址数量: {}", userId, addressList.size());

            if (addressList.isEmpty()) {
                return StepResult.success("您还没有设置收货地址", addressList);
            }

            StringBuilder message = new StringBuilder();
            message.append("您的收货地址列表：\n\n");

            for (int i = 0; i < addressList.size(); i++) {
                Address address = addressList.get(i);
                message.append(i + 1).append(". ").append(address.getReceiverName())
                       .append(" - ").append(address.getReceiverPhone())
                       .append("\n   ").append(address.getProvince())
                       .append(address.getCity())
                       .append(address.getDistrict())
                       .append(address.getDetailAddress());
                if (address.getIsDefault() == 1) {
                    message.append(" [默认]");
                }
                message.append("\n");
            }

            return StepResult.success(message.toString(), addressList);

        } catch (Exception e) {
            log.error("查看收货地址失败", e);
            return StepResult.failure("VIEW_ADDRESS_ERROR", "查看收货地址失败: " + e.getMessage());
        }
    }
}
