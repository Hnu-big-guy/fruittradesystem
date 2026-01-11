package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.CreateOrderDTO;
import com.js.fruit_trade_system.dto.DirectBuyDTO;
import com.js.fruit_trade_system.service.OrderService;
import com.js.fruit_trade_system.vo.OrderStatusLogVO;
import com.js.fruit_trade_system.vo.OrderVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import jakarta.validation.Valid;
import java.util.List;

/**
 * 订单Controller
 */
@Slf4j
@RestController
@RequestMapping("/order")
public class OrderController {

    @Autowired
    private OrderService orderService;

    /**
     * 创建订单（从购物车）
     */
    @PostMapping("/create")
    public Result createOrder(@Valid @RequestBody CreateOrderDTO dto) {
        String orderNos = orderService.createOrderFromCart(dto);
        log.info("用户{}创建订单成功，订单号：{}", dto.getUserId(), orderNos);
        return Result.success(orderNos);
    }

    /**
     * 直接购买（从商品详情页）
     */
    @PostMapping("/directbuy")
    public Result directBuy(@Valid @RequestBody DirectBuyDTO dto) {
        String orderNo = orderService.directBuy(dto);
        return Result.success(orderNo);
    }

    /**
     * 获取订单详情（根据订单号）
     */
    @GetMapping("/detail/{orderNo}")
    public Result getOrderDetail(@PathVariable String orderNo) {
        OrderVO orderVO = orderService.getOrderDetail(orderNo);
        return Result.success(orderVO);
    }

    /**
     * 买家获取订单列表
     */
    @GetMapping("/user/list")
    public Result getUserOrderList(@RequestParam Long userId,
                                   @RequestParam(required = false) Integer orderStatus) {
        List<OrderVO> orderList = orderService.getUserOrderList(userId, orderStatus);
        return Result.success(orderList);
    }

    /**
     * 卖家获取订单列表
     */
    @GetMapping("/seller/list")
    public Result getSellerOrderList(@RequestParam Long sellerId,
                                     @RequestParam(required = false) Integer orderStatus) {
        List<OrderVO> orderList = orderService.getSellerOrderList(sellerId, orderStatus);
        return Result.success(orderList);
    }

    /**
     * 取消订单
     */
    @PutMapping("/cancel/{orderNo}")
    public Result cancelOrder(@RequestParam Long userId,
                              @PathVariable String orderNo,
                              @RequestParam String cancelReason) {
        orderService.cancelOrder(userId, orderNo, cancelReason);
        return Result.success();
    }

    /**
     * 确认收货
     */
    @PutMapping("/receive/{orderNo}")
    public Result confirmReceipt(@RequestParam Long userId, @PathVariable String orderNo) {
        orderService.confirmReceipt(userId, orderNo);
        return Result.success();
    }

    /**
     * 发货
     */
    @PutMapping("/deliver/{orderNo}")
    public Result deliverOrder(@RequestParam Long sellerId,
                               @PathVariable String orderNo,
                               @RequestParam String deliveryCompany,
                               @RequestParam String deliveryNo) {
        orderService.deliverOrder(sellerId, orderNo, deliveryCompany, deliveryNo);
        return Result.success();
    }

    /**
     * 查询订单状态变更记录
     */
    @GetMapping("/status-logs/{orderNo}")
    public Result getOrderStatusLogs(@PathVariable String orderNo) {
        List<OrderStatusLogVO> logs = orderService.getOrderStatusLogs(orderNo);
        return Result.success(logs);
    }
}