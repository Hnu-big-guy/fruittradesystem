package com.js.fruit_trade_system.agent.core;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@Slf4j
@Component
public class TaskPlanner {

    public List<TaskStep> plan(Intent intent, AgentState state) {
        log.info("规划任务 - 意图类型: {}, 参数: {}", intent.getType(), intent.getParameters());

        List<TaskStep> steps = new ArrayList<>();

        switch (intent.getType()) {
            case SEARCH_FRUIT:
                steps.addAll(planSearchFruit(intent));
                break;
            case ADD_TO_CART:
                steps.addAll(planAddToCart(intent, state));
                break;
            case CREATE_ORDER:
                steps.addAll(planCreateOrder(intent, state));
                break;
            case VIEW_ORDER:
                steps.addAll(planViewOrder(intent));
                break;
            case CANCEL_ORDER:
                steps.addAll(planCancelOrder(intent));
                break;
            case CONFIRM_RECEIPT:
                steps.addAll(planConfirmReceipt(intent));
                break;
            case VIEW_CART:
                steps.addAll(planViewCart());
                break;
            case VIEW_FAVORITE:
                steps.addAll(planViewFavorite());
                break;
            case ADD_FAVORITE:
                steps.addAll(planAddFavorite(intent));
                break;
            case REMOVE_FAVORITE:
                steps.addAll(planRemoveFavorite(intent));
                break;
            case VIEW_ADDRESS:
                steps.addAll(planViewAddress());
                break;
            case ADD_ADDRESS:
                steps.addAll(planAddAddress(intent));
                break;
            case UPDATE_ADDRESS:
                steps.addAll(planUpdateAddress(intent));
                break;
            case DELETE_ADDRESS:
                steps.addAll(planDeleteAddress(intent));
                break;
            case PAYMENT:
                steps.addAll(planPayment(intent, state));
                break;
            case VIEW_COUPON:
                steps.addAll(planViewCoupon());
                break;
            case USE_COUPON:
                steps.addAll(planUseCoupon(intent));
                break;
            case SEARCH_SIMILAR:
                steps.addAll(planSearchSimilar(intent));
                break;
            case GENERAL_CHAT:
                steps.addAll(planGeneralChat(intent));
                break;
            default:
                steps.add(createStep("未知意图", TaskStep.StepType.VIEW, "unknown", null));
                break;
        }

        return steps;
    }

    private List<TaskStep> planSearchFruit(Intent intent) {
        List<TaskStep> steps = new ArrayList<>();
        Map<String, Object> params = intent.getParameters();

        TaskStep searchStep = createStep(
                "搜索水果",
                TaskStep.StepType.SEARCH,
                "searchFruit",
                params
        );
        steps.add(searchStep);

        if (params.containsKey("sortBy")) {
            TaskStep filterStep = createStep(
                    "筛选排序",
                    TaskStep.StepType.FILTER,
                    "filterFruits",
                    params
            );
            steps.add(filterStep);
        }

        return steps;
    }

    private List<TaskStep> planAddToCart(Intent intent, AgentState state) {
        List<TaskStep> steps = new ArrayList<>();
        Map<String, Object> params = intent.getParameters();

        if (!params.containsKey("fruitId") && state != null) {
            Object lastSearchResult = state.getFromContext("lastSearchResult");
            if (lastSearchResult != null) {
                params.put("fruitId", lastSearchResult);
            }
        }

        TaskStep addStep = createStep(
                "添加到购物车",
                TaskStep.StepType.ADD_TO_CART,
                "addToCart",
                params
        );
        steps.add(addStep);

        return steps;
    }

    private List<TaskStep> planCreateOrder(Intent intent, AgentState state) {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep viewCartStep = createStep(
                "查看购物车",
                TaskStep.StepType.VIEW,
                "viewCart",
                null
        );
        steps.add(viewCartStep);

        TaskStep createOrderStep = createStep(
                "创建订单",
                TaskStep.StepType.CREATE_ORDER,
                "createOrder",
                intent.getParameters()
        );
        steps.add(createOrderStep);

        TaskStep confirmStep = createStep(
                "确认订单信息",
                TaskStep.StepType.CONFIRMATION,
                "confirmOrder",
                null
        );
        confirmStep.setRequiresConfirmation(true);
        confirmStep.setConfirmationMessage("请确认订单信息：商品、价格、收货地址是否正确？回复'确认'继续，或'取消'放弃。");
        steps.add(confirmStep);

        return steps;
    }

    private List<TaskStep> planViewOrder(Intent intent) {
        List<TaskStep> steps = new ArrayList<>();
        Map<String, Object> params = intent.getParameters();

        TaskStep viewStep = createStep(
                "查看订单",
                TaskStep.StepType.VIEW,
                "viewOrder",
                params
        );
        steps.add(viewStep);

        return steps;
    }

    private List<TaskStep> planCancelOrder(Intent intent) {
        List<TaskStep> steps = new ArrayList<>();
        Map<String, Object> params = intent.getParameters();

        TaskStep cancelStep = createStep(
                "取消订单",
                TaskStep.StepType.DELETE,
                "cancelOrder",
                params
        );
        cancelStep.setRequiresConfirmation(true);
        cancelStep.setConfirmationMessage("确认要取消订单吗？此操作不可恢复。回复'确认'继续，或'取消'放弃。");
        steps.add(cancelStep);

        return steps;
    }

    private List<TaskStep> planConfirmReceipt(Intent intent) {
        List<TaskStep> steps = new ArrayList<>();
        Map<String, Object> params = intent.getParameters();

        TaskStep confirmStep = createStep(
                "确认收货",
                TaskStep.StepType.UPDATE,
                "confirmReceipt",
                params
        );
        confirmStep.setRequiresConfirmation(true);
        confirmStep.setConfirmationMessage("确认已收到商品？确认后将自动完成订单。回复'确认'继续，或'取消'放弃。");
        steps.add(confirmStep);

        return steps;
    }

    private List<TaskStep> planViewCart() {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep viewStep = createStep(
                "查看购物车",
                TaskStep.StepType.VIEW,
                "viewCart",
                null
        );
        steps.add(viewStep);

        return steps;
    }

    private List<TaskStep> planViewFavorite() {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep viewStep = createStep(
                "查看收藏",
                TaskStep.StepType.VIEW,
                "viewFavorite",
                null
        );
        steps.add(viewStep);

        return steps;
    }

    private List<TaskStep> planAddFavorite(Intent intent) {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep addStep = createStep(
                "添加收藏",
                TaskStep.StepType.ADD_TO_CART,
                "addFavorite",
                intent.getParameters()
        );
        steps.add(addStep);

        return steps;
    }

    private List<TaskStep> planRemoveFavorite(Intent intent) {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep removeStep = createStep(
                "取消收藏",
                TaskStep.StepType.DELETE,
                "removeFavorite",
                intent.getParameters()
        );
        steps.add(removeStep);

        return steps;
    }

    private List<TaskStep> planViewAddress() {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep viewStep = createStep(
                "查看收货地址",
                TaskStep.StepType.VIEW,
                "viewAddress",
                null
        );
        steps.add(viewStep);

        return steps;
    }

    private List<TaskStep> planAddAddress(Intent intent) {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep addStep = createStep(
                "添加收货地址",
                TaskStep.StepType.ADD_TO_CART,
                "addAddress",
                intent.getParameters()
        );
        steps.add(addStep);

        return steps;
    }

    private List<TaskStep> planUpdateAddress(Intent intent) {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep updateStep = createStep(
                "更新收货地址",
                TaskStep.StepType.UPDATE,
                "updateAddress",
                intent.getParameters()
        );
        steps.add(updateStep);

        return steps;
    }

    private List<TaskStep> planDeleteAddress(Intent intent) {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep deleteStep = createStep(
                "删除收货地址",
                TaskStep.StepType.DELETE,
                "deleteAddress",
                intent.getParameters()
        );
        deleteStep.setRequiresConfirmation(true);
        deleteStep.setConfirmationMessage("确认要删除此地址吗？回复'确认'继续，或'取消'放弃。");
        steps.add(deleteStep);

        return steps;
    }

    private List<TaskStep> planPayment(Intent intent, AgentState state) {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep paymentStep = createStep(
                "支付订单",
                TaskStep.StepType.PAYMENT,
                "payment",
                intent.getParameters()
        );
        paymentStep.setRequiresConfirmation(true);
        paymentStep.setConfirmationMessage("确认支付？请核对订单金额和支付方式。回复'确认'继续支付，或'取消'放弃。");
        steps.add(paymentStep);

        return steps;
    }

    private List<TaskStep> planViewCoupon() {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep viewStep = createStep(
                "查看优惠券",
                TaskStep.StepType.VIEW,
                "viewCoupon",
                null
        );
        steps.add(viewStep);

        return steps;
    }

    private List<TaskStep> planUseCoupon(Intent intent) {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep useStep = createStep(
                "使用优惠券",
                TaskStep.StepType.UPDATE,
                "useCoupon",
                intent.getParameters()
        );
        steps.add(useStep);

        return steps;
    }

    private List<TaskStep> planSearchSimilar(Intent intent) {
        List<TaskStep> steps = new ArrayList<>();

        TaskStep searchStep = createStep(
                "搜索相似商品",
                TaskStep.StepType.SEARCH,
                "searchSimilar",
                intent.getParameters()
        );
        steps.add(searchStep);

        return steps;
    }

    private List<TaskStep> planGeneralChat(Intent intent) {
        List<TaskStep> steps = new ArrayList<>();

        if (intent.isNeedsClarification()) {
            TaskStep clarifyStep = createStep(
                    "澄清意图",
                    TaskStep.StepType.AI_RESPONSE,
                    "clarify",
                    null
            );
            steps.add(clarifyStep);
        } else {
            TaskStep chatStep = createStep(
                    "AI对话",
                    TaskStep.StepType.AI_RESPONSE,
                    "chat",
                    Map.of("query", intent.getOriginalQuery())
            );
            steps.add(chatStep);
        }

        return steps;
    }

    private TaskStep createStep(String stepName, TaskStep.StepType type, String toolName, Map<String, Object> parameters) {
        return TaskStep.builder()
                .stepId(UUID.randomUUID().toString())
                .stepName(stepName)
                .type(type)
                .toolName(toolName)
                .parameters(parameters)
                .requiresConfirmation(false)
                .order(0)
                .build();
    }
}
