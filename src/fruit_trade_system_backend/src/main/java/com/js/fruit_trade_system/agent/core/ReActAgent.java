package com.js.fruit_trade_system.agent.core;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.js.fruit_trade_system.agent.state.AgentStateManager;
import com.js.fruit_trade_system.agent.tools.AgentTool;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
public class ReActAgent {

    @Autowired
    private List<AgentTool> tools;

    @Autowired
    private AgentStateManager stateManager;

    private final Map<String, AgentTool> toolRegistry = new HashMap<>();

    public void init() {
        if (tools != null) {
            for (AgentTool tool : tools) {
                toolRegistry.put(tool.getName(), tool);
                log.info("注册工具: {} - {}", tool.getName(), tool.getDescription());
            }
        }
    }

    public AgentResponse processUserRequest(String sessionId, Long userId, String userMessage) {
        log.info("========== ReAct Agent 开始处理 ==========");
        log.info("用户消息: {}", userMessage);

        AgentState state = stateManager.getOrCreateState(sessionId, userId);
        log.info("获取或创建Agent状态");
        log.info("当前状态上下文: {}", state.getContext());

        try {
            ReActThought thought = analyzeAndPlan(userMessage, state);
            
            if (thought.isNeedsConfirmation()) {
                log.info("需要用户确认步骤");
                state.saveThought(thought);
                return buildConfirmationResponse(sessionId, userId, thought);
            }
            
            if (thought.isComplete()) {
                log.info("所有步骤已完成");
                return buildCompletionResponse(sessionId, userId, thought, state);
            }
            
            AgentResponse response = executeNextStep(sessionId, userId, thought, state);
            log.info("========== ReAct Agent 处理完成 ==========");
            return response;

        } catch (Exception e) {
            log.error("ReAct Agent 处理失败", e);
            AgentResponse errorResponse = new AgentResponse();
            errorResponse.setSuccess(false);
            errorResponse.setMessage("处理失败: " + e.getMessage());
            return errorResponse;
        }
    }

    public AgentResponse processConfirmation(String sessionId, Long userId, boolean confirmed) {
        log.info("========== 处理用户确认 ==========");
        log.info("用户确认: {}", confirmed);

        AgentState state = stateManager.getOrCreateState(sessionId, userId);
        ReActThought thought = state.getThought();

        if (thought == null) {
            log.warn("未找到待确认的步骤");
            AgentResponse errorResponse = new AgentResponse();
            errorResponse.setSuccess(false);
            errorResponse.setMessage("未找到待确认的步骤");
            return errorResponse;
        }

        if (!confirmed) {
            log.info("用户取消了操作");
            thought.setComplete(true);
            AgentResponse response = new AgentResponse();
            response.setSuccess(true);
            response.setMessage("操作已取消");
            response.setSessionId(sessionId);
            response.setUserId(userId);
            return response;
        }

        thought.setNeedsConfirmation(false);
        log.info("用户确认执行，开始执行步骤");

        try {
            AgentResponse response = executeNextStep(sessionId, userId, thought, state);
            log.info("========== 用户确认处理完成 ==========");
            return response;
        } catch (Exception e) {
            log.error("执行步骤失败", e);
            AgentResponse errorResponse = new AgentResponse();
            errorResponse.setSuccess(false);
            errorResponse.setMessage("执行失败: " + e.getMessage());
            return errorResponse;
        }
    }

    private ReActThought analyzeAndPlan(String userMessage, AgentState state) {
        log.info("========== 开始连续思考 ==========");
        log.info("用户消息: {}", userMessage);
        log.info("当前状态上下文: {}", state.getContext());

        ReActThought thought = ReActThought.builder()
                .currentStep(0)
                .totalSteps(0)
                .plannedSteps(new ArrayList<>())
                .maxRetries(3)
                .currentRetryCount(0)
                .build();

        List<ReActThought.StepInfo> steps = new ArrayList<>();
        int stepNumber = 1;

        String thoughtProcess = "分析用户请求: " + userMessage + "\n";

        if (isSearchRequest(userMessage)) {
            String keyword = extractKeyword(userMessage);
            String sortBy = extractSortBy(userMessage);
            Integer limit = extractLimit(userMessage);

            Map<String, Object> params = new HashMap<>();
            params.put("fruitName", keyword);
            if (sortBy != null) {
                params.put("sortBy", sortBy);
            }
            if (limit != null) {
                params.put("limit", limit);
            }

            thoughtProcess += String.format("步骤%d: 用户想要搜索水果 '%s'%s%s\n",
                    stepNumber, keyword,
                    sortBy != null ? ", 按" + sortBy + "排序" : "",
                    limit != null ? ", 限制" + limit + "条结果" : "");

            steps.add(ReActThought.StepInfo.builder()
                    .stepNumber(stepNumber++)
                    .description("搜索" + (keyword.isEmpty() ? "水果" : keyword) + (limit != null ? " (前" + limit + "条)" : ""))
                    .toolName("searchFruit")
                    .parameters(params)
                    .reasoning("用户想要搜索水果商品")
                    .isExecuted(false)
                    .build());
        }

        if (isAddToCartRequest(userMessage)) {
            List<Long> fruitIds = extractFruitIds(userMessage, state);
            Integer quantity = extractQuantity(userMessage);

            if (!fruitIds.isEmpty()) {
                for (Long fruitId : fruitIds) {
                    Map<String, Object> params = new HashMap<>();
                    params.put("fruitId", fruitId);
                    if (quantity != null) {
                        params.put("quantity", quantity);
                    }

                    thoughtProcess += String.format("步骤%d: 用户想要添加商品(ID: %s)到购物车 (数量: %s)\n",
                            stepNumber, fruitId, quantity != null ? quantity : 1);

                    steps.add(ReActThought.StepInfo.builder()
                            .stepNumber(stepNumber++)
                            .description("添加商品到购物车")
                            .toolName("addToCart")
                            .parameters(params)
                            .reasoning("用户想要添加商品到购物车")
                            .isExecuted(false)
                            .build());
                }
            }
        }

        if (isViewCartRequest(userMessage)) {
            thoughtProcess += String.format("步骤%d: 用户想要查看购物车\n", stepNumber);

            steps.add(ReActThought.StepInfo.builder()
                    .stepNumber(stepNumber++)
                    .description("查看购物车")
                    .toolName("viewCart")
                    .parameters(new HashMap<>())
                    .reasoning("用户想要查看购物车内容")
                    .isExecuted(false)
                    .build());
        }

        if (isCreateOrderRequest(userMessage)) {
            thoughtProcess += String.format("步骤%d: 用户想要创建订单\n", stepNumber);

            steps.add(ReActThought.StepInfo.builder()
                    .stepNumber(stepNumber++)
                    .description("创建订单")
                    .toolName("createOrder")
                    .parameters(new HashMap<>())
                    .reasoning("用户想要创建订单")
                    .isExecuted(false)
                    .build());
        }

        if (isPaymentRequest(userMessage)) {
            Long orderId = extractOrderId(userMessage);
            if (orderId == null) {
                orderId = getLastOrderId(state);
            }

            Map<String, Object> params = new HashMap<>();
            if (orderId != null) {
                params.put("orderId", orderId);
            }

            thoughtProcess += String.format("步骤%d: 用户想要支付订单 (ID: %s)\n", stepNumber, orderId);

            steps.add(ReActThought.StepInfo.builder()
                    .stepNumber(stepNumber++)
                    .description("支付订单")
                    .toolName("payment")
                    .parameters(params)
                    .reasoning("用户想要支付订单")
                    .isExecuted(false)
                    .build());
        }

        thought.setThought(thoughtProcess);
        thought.setTotalSteps(steps.size());
        thought.setPlannedSteps(steps);

        if (steps.size() > 1) {
            thought.setNeedsConfirmation(true);
            thought.setConfirmationMessage(generateConfirmationMessage(steps));
            log.info("规划了{}个步骤，需要用户确认", steps.size());
        } else if (steps.size() == 1) {
            log.info("规划了1个步骤，直接执行");
        } else {
            log.info("未识别到需要执行的步骤");
            thought.setComplete(true);
        }

        log.info("思考过程: {}", thoughtProcess);
        log.info("========== 连续思考完成 ==========");

        return thought;
    }

    private String generateConfirmationMessage(List<ReActThought.StepInfo> steps) {
        log.info("生成确认消息");

        StringBuilder message = new StringBuilder();
        message.append("我理解您的需求，我将按以下步骤为您执行：\n\n");

        for (ReActThought.StepInfo step : steps) {
            message.append(String.format("%d. %s\n", step.getStepNumber(), step.getDescription()));
        }

        message.append("\n请确认是否继续执行？");

        return message.toString();
    }

    private AgentResponse buildConfirmationResponse(String sessionId, Long userId, ReActThought thought) {
        log.info("构建确认响应");

        AgentResponse response = new AgentResponse();
        response.setSuccess(true);
        response.setMessage(thought.getConfirmationMessage());
        response.setSessionId(sessionId);
        response.setUserId(userId);

        Map<String, Object> metadata = new HashMap<>();
        metadata.put("needsConfirmation", true);
        metadata.put("totalSteps", thought.getTotalSteps());
        metadata.put("plannedSteps", thought.getPlannedSteps());
        response.setMetadata(metadata);

        return response;
    }

    private AgentResponse executeNextStep(String sessionId, Long userId, ReActThought thought, AgentState state) {
        log.info("执行下一步");

        List<ReActThought.StepInfo> steps = thought.getPlannedSteps();
        if (steps == null || steps.isEmpty()) {
            log.warn("没有可执行的步骤");
            thought.setComplete(true);
            return buildCompletionResponse(sessionId, userId, thought, state);
        }

        ReActThought.StepInfo currentStep = steps.get(thought.getCurrentStep());
        log.info("执行步骤 {}: {}", currentStep.getStepNumber(), currentStep.getDescription());

        AgentTool tool = toolRegistry.get(currentStep.getToolName());
        if (tool == null) {
            log.error("工具未找到: {}", currentStep.getToolName());
            AgentResponse errorResponse = new AgentResponse();
            errorResponse.setSuccess(false);
            errorResponse.setMessage("工具未找到: " + currentStep.getToolName());
            return errorResponse;
        }

        log.info("调用工具: {}", currentStep.getToolName());
        log.info("参数: {}", currentStep.getParameters());

        StepResult result = tool.execute(currentStep.getParameters(), userId, state);

        log.info("工具执行结果 - 成功: {}, 消息: {}", result.isSuccess(), result.getMessage());

        currentStep.setExecuted(true);
        currentStep.setResult(result.getMessage());

        if (result.getMetadata() != null) {
            state.addToContext("lastToolResult", result.getMetadata());
        }

        saveContextToState(state, currentStep, result);

        thought.setCurrentStep(thought.getCurrentStep() + 1);

        String reflection = reflectOnResult(currentStep, result, state);
        log.info("步骤反思: {}", reflection);
        thought.setThought(thought.getThought() + "\n" + reflection);

        if (!result.isSuccess()) {
            log.warn("步骤执行失败");
            
            if (shouldRetry(currentStep, thought)) {
                log.info("尝试重试步骤 (第{}次)", currentStep.getRetryCount() + 1);
                currentStep.setRetryCount(currentStep.getRetryCount() + 1);
                thought.setCurrentStep(thought.getCurrentStep() - 1);
                return executeNextStep(sessionId, userId, thought, state);
            }
            
            log.warn("重试次数已达上限，尝试调整策略");
            boolean adjusted = adjustStrategy(thought, currentStep, result, state);
            if (adjusted) {
                log.info("策略已调整，继续执行");
                return executeNextStep(sessionId, userId, thought, state);
            } else {
                log.error("无法调整策略，终止执行");
                thought.setComplete(true);
                return buildCompletionResponse(sessionId, userId, thought, state);
            }
        }

        if (thought.getCurrentStep() >= thought.getTotalSteps()) {
            log.info("所有步骤执行完成");
            thought.setComplete(true);
            return buildCompletionResponse(sessionId, userId, thought, state);
        }

        return buildStepResponse(sessionId, userId, thought, result);
    }

    private boolean shouldRetry(ReActThought.StepInfo step, ReActThought thought) {
        if (step.getRetryCount() >= thought.getMaxRetries()) {
            log.warn("步骤{}已达到最大重试次数({})", step.getStepNumber(), thought.getMaxRetries());
            return false;
        }

        String toolName = step.getToolName();
        
        if ("searchFruit".equals(toolName)) {
            return true;
        }
        
        if ("addToCart".equals(toolName)) {
            return true;
        }
        
        if ("createOrder".equals(toolName)) {
            return true;
        }
        
        if ("payment".equals(toolName)) {
            return false;
        }

        return false;
    }

    private String reflectOnResult(ReActThought.StepInfo step, StepResult result, AgentState state) {
        StringBuilder reflection = new StringBuilder();
        reflection.append(String.format("步骤%d反思: ", step.getStepNumber()));

        if (result.isSuccess()) {
            reflection.append("执行成功。");
            
            if ("searchFruit".equals(step.getToolName())) {
                Map<String, Object> metadata = result.getMetadata();
                if (metadata != null && metadata.containsKey("fruits")) {
                    Object fruitsObj = metadata.get("fruits");
                    if (fruitsObj instanceof List) {
                        List<?> fruits = (List<?>) fruitsObj;
                        reflection.append(String.format("找到了%d个商品。", fruits.size()));
                    }
                }
            }
            
            if ("addToCart".equals(step.getToolName())) {
                reflection.append("商品已成功添加到购物车。");
            }
            
            if ("createOrder".equals(step.getToolName())) {
                Map<String, Object> metadata = result.getMetadata();
                if (metadata != null && metadata.containsKey("orderId")) {
                    reflection.append(String.format("订单创建成功，订单ID: %s。", metadata.get("orderId")));
                }
            }
            
            if ("payment".equals(step.getToolName())) {
                reflection.append("订单支付成功。");
            }
        } else {
            reflection.append("执行失败。原因: ").append(result.getMessage());
            reflection.append(" 需要考虑是否需要调整策略或重试。");
        }

        return reflection.toString();
    }

    private boolean adjustStrategy(ReActThought thought, ReActThought.StepInfo failedStep, StepResult result, AgentState state) {
        log.info("尝试调整策略");

        if ("addToCart".equals(failedStep.getToolName())) {
            if (result.getMessage().contains("库存不足") || result.getMessage().contains("商品不存在")) {
                log.info("检测到商品问题，尝试重新搜索");
                
                Map<String, Object> searchParams = new HashMap<>();
                String keyword = extractKeyword(failedStep.getDescription());
                if (!keyword.isEmpty()) {
                    searchParams.put("fruitName", keyword);
                }
                
                ReActThought.StepInfo newStep = ReActThought.StepInfo.builder()
                        .stepNumber(thought.getPlannedSteps().size() + 1)
                        .description("重新搜索可用商品")
                        .toolName("searchFruit")
                        .parameters(searchParams)
                        .reasoning("之前的商品不可用，重新搜索")
                        .isExecuted(false)
                        .build();
                
                thought.getPlannedSteps().add(thought.getCurrentStep(), newStep);
                thought.setTotalSteps(thought.getTotalSteps() + 1);
                log.info("已添加重新搜索步骤");
                return true;
            }
        }

        if ("createOrder".equals(failedStep.getToolName())) {
            if (result.getMessage().contains("购物车为空")) {
                log.info("购物车为空，提示用户先添加商品");
                return false;
            }
        }

        log.warn("无法自动调整策略");
        return false;
    }

    private AgentResponse buildStepResponse(String sessionId, Long userId, ReActThought thought, StepResult result) {
        log.info("构建步骤响应");

        AgentResponse response = new AgentResponse();
        response.setSuccess(result.isSuccess());
        response.setMessage(result.getMessage());
        response.setSessionId(sessionId);
        response.setUserId(userId);

        Map<String, Object> metadata = new HashMap<>();
        metadata.put("currentStep", thought.getCurrentStep());
        metadata.put("totalSteps", thought.getTotalSteps());
        metadata.put("stepResult", result.getMetadata());
        response.setMetadata(metadata);

        return response;
    }

    private AgentResponse buildCompletionResponse(String sessionId, Long userId, ReActThought thought, AgentState state) {
        log.info("构建完成响应");

        StringBuilder message = new StringBuilder();
        message.append("所有操作已完成！\n\n");

        for (ReActThought.StepInfo step : thought.getPlannedSteps()) {
            if (step.isExecuted()) {
                message.append(String.format("✓ %s: %s\n", step.getDescription(), step.getResult()));
            }
        }

        AgentResponse response = new AgentResponse();
        response.setSuccess(true);
        response.setMessage(message.toString());
        response.setSessionId(sessionId);
        response.setUserId(userId);

        Map<String, Object> metadata = new HashMap<>();
        metadata.put("isComplete", true);
        metadata.put("totalSteps", thought.getTotalSteps());
        response.setMetadata(metadata);

        return response;
    }

    private void saveContextToState(AgentState state, ReActThought.StepInfo step, StepResult result) {
        log.info("保存步骤执行结果到状态");

        if ("searchFruit".equals(step.getToolName())) {
            if (result.getMetadata() != null) {
                state.addToContext("lastSearchResult", result.getMetadata());
                state.addToContext("lastSearchTime", System.currentTimeMillis());
                
                if (result.getMetadata().containsKey("fruits")) {
                    Object fruitsObj = result.getMetadata().get("fruits");
                    if (fruitsObj instanceof List) {
                        List<?> fruits = (List<?>) fruitsObj;
                        log.info("保存搜索结果到上下文，共{}个商品", fruits.size());
                    }
                }
            }
        }

        if ("addToCart".equals(step.getToolName())) {
            state.addToContext("lastCartOperation", "add");
            state.addToContext("lastCartTime", System.currentTimeMillis());
            
            if (result.getMetadata() != null) {
                if (result.getMetadata().containsKey("cartItems")) {
                    state.addToContext("lastCartItems", result.getMetadata().get("cartItems"));
                }
                if (result.getMetadata().containsKey("totalQuantity")) {
                    state.addToContext("lastCartTotalQuantity", result.getMetadata().get("totalQuantity"));
                }
            }
            log.info("保存购物车操作到上下文");
        }

        if ("viewCart".equals(step.getToolName())) {
            if (result.getMetadata() != null) {
                if (result.getMetadata().containsKey("cartItems")) {
                    state.addToContext("lastCartItems", result.getMetadata().get("cartItems"));
                }
                if (result.getMetadata().containsKey("totalPrice")) {
                    state.addToContext("lastCartTotalPrice", result.getMetadata().get("totalPrice"));
                }
            }
            log.info("保存购物车查看结果到上下文");
        }

        if ("createOrder".equals(step.getToolName())) {
            if (result.getMetadata() != null) {
                if (result.getMetadata().containsKey("orderId")) {
                    state.addToContext("lastOrderId", result.getMetadata().get("orderId"));
                    state.addToContext("lastOrderTime", System.currentTimeMillis());
                    log.info("保存订单ID到上下文: {}", result.getMetadata().get("orderId"));
                }
                if (result.getMetadata().containsKey("order")) {
                    state.addToContext("lastOrderDetails", result.getMetadata().get("order"));
                }
            }
        }

        if ("payment".equals(step.getToolName())) {
            if (result.getMetadata() != null) {
                if (result.getMetadata().containsKey("paymentId")) {
                    state.addToContext("lastPaymentId", result.getMetadata().get("paymentId"));
                }
                if (result.getMetadata().containsKey("paymentStatus")) {
                    state.addToContext("lastPaymentStatus", result.getMetadata().get("paymentStatus"));
                }
            }
            log.info("保存支付结果到上下文");
        }

        state.setLastActivityTime(java.time.LocalDateTime.now());
    }

    private Long getLastSearchedFruitId(AgentState state) {
        log.info("从上下文中获取最后搜索的水果ID");

        Map<String, Object> lastSearchResult = state.getFromContext("lastSearchResult", Map.class);
        if (lastSearchResult != null && lastSearchResult.containsKey("fruits")) {
            try {
                Object fruitsObj = lastSearchResult.get("fruits");
                if (fruitsObj instanceof List) {
                    List<?> fruits = (List<?>) fruitsObj;
                    if (!fruits.isEmpty()) {
                        Object firstFruit = fruits.get(0);
                        if (firstFruit instanceof Map) {
                            Map<?, ?> fruitMap = (Map<?, ?>) firstFruit;
                            Object idObj = fruitMap.get("id");
                            if (idObj != null) {
                                if (idObj instanceof Number) {
                                    Long fruitId = ((Number) idObj).longValue();
                                    log.info("找到水果ID: {}", fruitId);
                                    return fruitId;
                                }
                            }
                        }
                    }
                }
            } catch (Exception e) {
                log.warn("解析搜索结果失败", e);
            }
        }

        log.warn("未找到最后搜索的水果ID");
        return null;
    }

    private Long getLastOrderId(AgentState state) {
        log.info("从上下文中获取最后创建的订单ID");

        Object orderIdObj = state.getFromContext("lastOrderId");
        if (orderIdObj != null) {
            if (orderIdObj instanceof Number) {
                Long orderId = ((Number) orderIdObj).longValue();
                log.info("找到订单ID: {}", orderId);
                return orderId;
            }
        }

        log.warn("未找到最后创建的订单ID");
        return null;
    }

    private String extractKeyword(String message) {
        String[] keywords = {"苹果", "香蕉", "橙子", "葡萄", "草莓", "西瓜", "芒果", "梨", "桃", "樱桃", "柠檬", "猕猴桃", "火龙果", "水果"};
        for (String keyword : keywords) {
            if (message.contains(keyword)) {
                return keyword;
            }
        }
        return "";
    }

    private boolean isSearchRequest(String message) {
        return message.contains("找") || message.contains("搜索") || message.contains("看看") || 
               message.contains("查看") || message.contains("显示") || message.contains("列出");
    }

    private boolean isAddToCartRequest(String message) {
        return message.contains("加入") || message.contains("添加") || message.contains("放进") || 
               message.contains("买") || message.contains("购买");
    }

    private boolean isViewCartRequest(String message) {
        return message.contains("购物车") && (message.contains("查看") || message.contains("看看") || 
               message.contains("显示") || message.contains("列出"));
    }

    private boolean isCreateOrderRequest(String message) {
        return message.contains("下单") || message.contains("创建订单") || message.contains("结算") || 
               message.contains("生成订单");
    }

    private boolean isPaymentRequest(String message) {
        return message.contains("支付") || message.contains("付款") || message.contains("结账");
    }

    private Integer extractLimit(String message) {
        if (message.contains("最贵")) {
            return 1;
        }
        if (message.contains("两个") || message.contains("2个") || message.contains("两种") || message.contains("2种")) {
            return 2;
        }
        if (message.contains("三个") || message.contains("3个") || message.contains("三种") || message.contains("3种")) {
            return 3;
        }
        if (message.contains("五个") || message.contains("5个") || message.contains("五种") || message.contains("5种")) {
            return 5;
        }
        if (message.contains("十个") || message.contains("10个") || message.contains("十种") || message.contains("10种")) {
            return 10;
        }
        return null;
    }

    private List<Long> extractFruitIds(String message, AgentState state) {
        List<Long> fruitIds = new ArrayList<>();
        
        if (message.contains("这个") || message.contains("它") || message.contains("这些")) {
            Map<String, Object> lastSearchResult = state.getFromContext("lastSearchResult", Map.class);
            if (lastSearchResult != null && lastSearchResult.containsKey("fruits")) {
                try {
                    Object fruitsObj = lastSearchResult.get("fruits");
                    if (fruitsObj instanceof List) {
                        List<?> fruits = (List<?>) fruitsObj;
                        Integer limit = extractLimit(message);
                        
                        if (limit != null && limit > 0) {
                            fruits = fruits.subList(0, Math.min(limit, fruits.size()));
                            log.info("限制提取{}个水果ID", limit);
                        }
                        
                        for (Object fruitObj : fruits) {
                            if (fruitObj instanceof Map) {
                                Map<?, ?> fruitMap = (Map<?, ?>) fruitObj;
                                Object idObj = fruitMap.get("id");
                                if (idObj instanceof Number) {
                                    fruitIds.add(((Number) idObj).longValue());
                                }
                            }
                        }
                        log.info("从搜索结果中提取到{}个水果ID: {}", fruitIds.size(), fruitIds);
                    }
                } catch (Exception e) {
                    log.warn("解析搜索结果失败", e);
                }
            } else {
                log.warn("未找到搜索结果上下文");
            }
        } else {
            log.info("消息中未包含指代词(这个/它/这些)，无法从上下文提取");
        }
        
        return fruitIds;
    }

    private String extractSortBy(String message) {
        if (message.contains("价格") || message.contains("便宜")) {
            return "price";
        } else if (message.contains("评分") || message.contains("好评")) {
            return "rating";
        } else if (message.contains("销量") || message.contains("热销")) {
            return "sales";
        }
        return null;
    }

    private Long extractFruitId(String message) {
        return null;
    }

    private Integer extractQuantity(String message) {
        return null;
    }

    private Long extractOrderId(String message) {
        return null;
    }

    private Map<String, Object> parseToolInput(String toolInput) {
        Map<String, Object> params = new HashMap<>();
        if (toolInput != null && !toolInput.equals("{}")) {
            try {
                String[] pairs = toolInput.replaceAll("[{}\"]", "").split(",");
                for (String pair : pairs) {
                    String[] keyValue = pair.split("=");
                    if (keyValue.length == 2) {
                        params.put(keyValue[0].trim(), keyValue[1].trim());
                    }
                }
            } catch (Exception e) {
                log.warn("解析工具输入失败: {}", toolInput, e);
            }
        }
        return params;
    }

    private String formatToolInput(Map<String, Object> params) {
        if (params == null || params.isEmpty()) {
            return "{}";
        }
        return params.toString();
    }
}
