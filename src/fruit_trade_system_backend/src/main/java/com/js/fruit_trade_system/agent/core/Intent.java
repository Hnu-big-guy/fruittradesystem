package com.js.fruit_trade_system.agent.core;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Intent {
    private IntentType type;
    private String originalQuery;
    private Map<String, Object> parameters;
    private String clarificationQuestion;
    private boolean needsClarification;
    private double confidence;

    public enum IntentType {
        SEARCH_FRUIT,
        ADD_TO_CART,
        CREATE_ORDER,
        VIEW_ORDER,
        CANCEL_ORDER,
        CONFIRM_RECEIPT,
        VIEW_CART,
        VIEW_FAVORITE,
        ADD_FAVORITE,
        REMOVE_FAVORITE,
        VIEW_ADDRESS,
        ADD_ADDRESS,
        UPDATE_ADDRESS,
        DELETE_ADDRESS,
        PAYMENT,
        VIEW_COUPON,
        USE_COUPON,
        SEARCH_SIMILAR,
        GENERAL_CHAT,
        UNKNOWN
    }
}
