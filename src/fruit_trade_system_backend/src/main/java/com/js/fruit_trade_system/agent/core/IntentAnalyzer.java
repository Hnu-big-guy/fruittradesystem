package com.js.fruit_trade_system.agent.core;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@Slf4j
@Component
public class IntentAnalyzer {

    private static final Map<Intent.IntentType, Pattern[]> INTENT_PATTERNS = new HashMap<>();

    static {
        INTENT_PATTERNS.put(Intent.IntentType.SEARCH_FRUIT, new Pattern[]{
                Pattern.compile("(搜索|找|查找|看看).*?(水果|苹果|香蕉|橙子|葡萄|草莓|西瓜|芒果|梨|桃|樱桃|柠檬|猕猴桃|火龙果)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("(买|购|订购).*?(水果|苹果|香蕉|橙子|葡萄|草莓|西瓜|芒果|梨|桃|樱桃|柠檬|猕猴桃|火龙果)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("(推荐|介绍).*?(水果|苹果|香蕉|橙子|葡萄|草莓|西瓜|芒果|梨|桃|樱桃|柠檬|猕猴桃|火龙果)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("有什么.*?(水果|苹果|香蕉|橙子|葡萄|草莓|西瓜|芒果|梨|桃|樱桃|柠檬|猕猴桃|火龙果)", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.ADD_TO_CART, new Pattern[]{
                Pattern.compile("(加入|添加).*?(购物车|购物篮)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("把.*?加入购物车", Pattern.CASE_INSENSITIVE),
                Pattern.compile("加购", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.CREATE_ORDER, new Pattern[]{
                Pattern.compile("(下单|创建订单|生成订单|提交订单)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("我要.*?买", Pattern.CASE_INSENSITIVE),
                Pattern.compile("结算", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.VIEW_ORDER, new Pattern[]{
                Pattern.compile("(查看|显示|看看).*?(订单|我的订单)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("订单.*?(列表|详情|状态)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("我的订单", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.CANCEL_ORDER, new Pattern[]{
                Pattern.compile("(取消|撤销).*?(订单)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("不要.*?订单", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.CONFIRM_RECEIPT, new Pattern[]{
                Pattern.compile("(确认|签收).*?(收货|收到)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("已.*?(收到|收货)", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.VIEW_CART, new Pattern[]{
                Pattern.compile("(查看|看看).*?(购物车|购物篮)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("购物车.*?(里面|有什么)", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.VIEW_FAVORITE, new Pattern[]{
                Pattern.compile("(查看|看看).*?(收藏|喜欢|关注)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("我的收藏", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.ADD_FAVORITE, new Pattern[]{
                Pattern.compile("(收藏|喜欢|关注).*?(商品|水果)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("加入收藏", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.REMOVE_FAVORITE, new Pattern[]{
                Pattern.compile("(取消|删除).*?(收藏|喜欢)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("移除收藏", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.VIEW_ADDRESS, new Pattern[]{
                Pattern.compile("(查看|看看).*?(地址|收货地址)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("我的地址", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.ADD_ADDRESS, new Pattern[]{
                Pattern.compile("(添加|新增).*?(地址|收货地址)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("新建地址", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.UPDATE_ADDRESS, new Pattern[]{
                Pattern.compile("(修改|更新).*?(地址|收货地址)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("编辑地址", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.DELETE_ADDRESS, new Pattern[]{
                Pattern.compile("(删除|移除).*?(地址|收货地址)", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.PAYMENT, new Pattern[]{
                Pattern.compile("(支付|付款|结算)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("去支付", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.VIEW_COUPON, new Pattern[]{
                Pattern.compile("(查看|看看).*?(优惠券|券)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("我的优惠券", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.USE_COUPON, new Pattern[]{
                Pattern.compile("(使用|用).*?(优惠券|券)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("使用优惠券", Pattern.CASE_INSENSITIVE)
        });

        INTENT_PATTERNS.put(Intent.IntentType.SEARCH_SIMILAR, new Pattern[]{
                Pattern.compile("(相似|类似).*?(推荐|商品|水果)", Pattern.CASE_INSENSITIVE),
                Pattern.compile("找.*?相似的", Pattern.CASE_INSENSITIVE)
        });
    }

    public Intent analyze(String userQuery, AgentState state) {
        log.info("分析用户意图: {}", userQuery);

        Intent.IntentType detectedType = Intent.IntentType.GENERAL_CHAT;
        double maxConfidence = 0.0;

        for (Map.Entry<Intent.IntentType, Pattern[]> entry : INTENT_PATTERNS.entrySet()) {
            for (Pattern pattern : entry.getValue()) {
                Matcher matcher = pattern.matcher(userQuery);
                if (matcher.find()) {
                    double confidence = calculateConfidence(matcher, userQuery);
                    if (confidence > maxConfidence) {
                        maxConfidence = confidence;
                        detectedType = entry.getKey();
                    }
                }
            }
        }

        Map<String, Object> parameters = extractParameters(userQuery, detectedType);
        String clarificationQuestion = checkClarificationNeeded(detectedType, parameters, state);

        Intent.IntentType finalType = detectedType;
        if (clarificationQuestion != null) {
            finalType = Intent.IntentType.GENERAL_CHAT;
        }

        return Intent.builder()
                .type(finalType)
                .originalQuery(userQuery)
                .parameters(parameters)
                .clarificationQuestion(clarificationQuestion)
                .needsClarification(clarificationQuestion != null)
                .confidence(maxConfidence)
                .build();
    }

    private double calculateConfidence(Matcher matcher, String query) {
        int matchedLength = matcher.end() - matcher.start();
        double lengthRatio = (double) matchedLength / query.length();
        return Math.min(1.0, lengthRatio * 2);
    }

    private Map<String, Object> extractParameters(String query, Intent.IntentType intentType) {
        Map<String, Object> parameters = new HashMap<>();

        switch (intentType) {
            case SEARCH_FRUIT:
                extractFruitParameters(query, parameters);
                break;
            case CREATE_ORDER:
                extractOrderParameters(query, parameters);
                break;
            case CANCEL_ORDER:
                extractOrderNoParameter(query, parameters);
                break;
            case VIEW_ORDER:
                extractOrderStatusParameter(query, parameters);
                break;
            default:
                break;
        }

        return parameters;
    }

    private void extractFruitParameters(String query, Map<String, Object> parameters) {
        String[] fruits = {"苹果", "香蕉", "橙子", "葡萄", "草莓", "西瓜", "芒果", "梨", "桃", "樱桃", "柠檬", "猕猴桃", "火龙果"};
        for (String fruit : fruits) {
            if (query.contains(fruit)) {
                parameters.put("fruitName", fruit);
                break;
            }
        }

        Pattern quantityPattern = Pattern.compile("(\\d+).*?(斤|公斤|kg|个|箱)");
        Matcher quantityMatcher = quantityPattern.matcher(query);
        if (quantityMatcher.find()) {
            parameters.put("quantity", Integer.parseInt(quantityMatcher.group(1)));
            parameters.put("unit", quantityMatcher.group(2));
        }

        Pattern pricePattern = Pattern.compile("(\\d+).*?(元|块钱|块)");
        Matcher priceMatcher = pricePattern.matcher(query);
        if (priceMatcher.find()) {
            parameters.put("maxPrice", Integer.parseInt(priceMatcher.group(1)));
        }

        if (query.contains("便宜") || query.contains("实惠")) {
            parameters.put("sortBy", "price");
        } else if (query.contains("好") || query.contains("推荐")) {
            parameters.put("sortBy", "rating");
        } else if (query.contains("热") || query.contains("卖")) {
            parameters.put("sortBy", "sales");
        }
    }

    private void extractOrderParameters(String query, Map<String, Object> parameters) {
        if (query.contains("全部") || query.contains("所有")) {
            parameters.put("selectAll", true);
        }
    }

    private void extractOrderNoParameter(String query, Map<String, Object> parameters) {
        Pattern orderNoPattern = Pattern.compile("订单[号]?[:：]?\\s*([A-Za-z0-9]+)");
        Matcher matcher = orderNoPattern.matcher(query);
        if (matcher.find()) {
            parameters.put("orderNo", matcher.group(1));
        }
    }

    private void extractOrderStatusParameter(String query, Map<String, Object> parameters) {
        if (query.contains("待支付")) {
            parameters.put("status", 0);
        } else if (query.contains("待发货")) {
            parameters.put("status", 1);
        } else if (query.contains("待收货")) {
            parameters.put("status", 2);
        } else if (query.contains("已完成")) {
            parameters.put("status", 3);
        } else if (query.contains("已取消")) {
            parameters.put("status", 4);
        }
    }

    private String checkClarificationNeeded(Intent.IntentType intentType, Map<String, Object> parameters, AgentState state) {
        if (intentType == Intent.IntentType.SEARCH_FRUIT && !parameters.containsKey("fruitName")) {
            return "请问您想搜索哪种水果？比如苹果、香蕉、橙子等？";
        }

        if (intentType == Intent.IntentType.CREATE_ORDER && state != null) {
            Object cartItems = state.getFromContext("cartItems");
            if (cartItems == null) {
                return "您的购物车是空的，请先添加商品到购物车。";
            }
        }

        if (intentType == Intent.IntentType.CANCEL_ORDER && !parameters.containsKey("orderNo")) {
            return "请提供您要取消的订单号。";
        }

        return null;
    }
}
