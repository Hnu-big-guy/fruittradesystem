package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.PaymentDTO;
import com.js.fruit_trade_system.service.PaymentService;
import com.js.fruit_trade_system.vo.PaymentVO;
import jakarta.validation.Valid;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Slf4j
@RestController
@RequestMapping("/payment")
public class PaymentController {

    @Autowired
    private PaymentService paymentService;

    /**
     * 创建支付（支持多订单合并支付）
     */
    @PostMapping("/create")
    public Result createPayment(@Valid @RequestBody PaymentDTO dto) {
        PaymentVO paymentVO = paymentService.createPayment(dto);
        return Result.success(paymentVO);
    }

    /**
     * 查询支付状态
     */
    @GetMapping("/status/{paymentNo}")
    public Result getPaymentStatus(@PathVariable String paymentNo) {
        PaymentVO paymentVO = paymentService.getPaymentStatus(paymentNo);
        return Result.success(paymentVO);
    }

    /**
     * 模拟支付回调（测试用）
     */
    @PostMapping("/mock-callback/{paymentNo}")
    public Result mockPayCallback(@PathVariable String paymentNo) {
        paymentService.mockPayCallback(paymentNo);
        return Result.success();
    }

    /**
     * 取消支付
     */
    @PutMapping("/cancel/{paymentNo}")
    public Result cancelPayment(@PathVariable String paymentNo) {
        paymentService.cancelPayment(paymentNo);
        return Result.success();
    }
}