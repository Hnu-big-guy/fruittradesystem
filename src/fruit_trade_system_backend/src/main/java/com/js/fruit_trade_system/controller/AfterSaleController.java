package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.CreateAfterSaleDTO;
import com.js.fruit_trade_system.dto.SellerHandleDTO;
import com.js.fruit_trade_system.service.AfterSaleService;
import com.js.fruit_trade_system.vo.AfterSaleVO;
import jakarta.validation.Valid;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 售后Controller
 */
@Slf4j
@RestController
@RequestMapping("/after-sale")
public class AfterSaleController {

    @Autowired
    private AfterSaleService afterSaleService;

    /**
     * 创建售后申请
     * 申请提交后直接进入商家审核环节
     */
    @PostMapping("/create")
    public Result createAfterSale(@Valid @RequestBody CreateAfterSaleDTO dto) {
        log.info("创建售后申请：userId={}, orderItemId={}, type={}",
                dto.getUserId(), dto.getOrderItemId(), dto.getAfterSaleType());
        String afterSaleNo = afterSaleService.createAfterSale(dto);
        return Result.success(afterSaleNo);
    }

    /**
     * 获取售后详情
     */
    @GetMapping("/detail/{afterSaleNo}")
    public Result getAfterSaleDetail(@PathVariable String afterSaleNo) {
        log.info("查询售后详情：{}", afterSaleNo);
        AfterSaleVO vo = afterSaleService.getAfterSaleDetail(afterSaleNo);
        return Result.success(vo);
    }

    /**
     * 获取买家的售后列表
     *
     * @param status 可选状态筛选
     *               1: 待商家审核
     *               2: 待管理员仲裁
     *               3: 退款处理中
     *               4: 已完成
     *               5: 已驳回
     *               6: 已取消
     *               7: 强制执行中
     */
    @GetMapping("/customer/list")
    public Result getCustomerAfterSaleList(@RequestParam Long userId,
                                           @RequestParam(required = false) Integer status) {
        log.info("查询买家售后列表：userId={}, status={}", userId, status);
        List<AfterSaleVO> list = afterSaleService.getCustomerAfterSaleList(userId, status);
        return Result.success(list);
    }

    /**
     * 获取卖家的售后列表
     *
     * @param status 可选状态筛选
     *               1: 待商家审核（需要商家处理）
     *               2: 待管理员仲裁（商家已拒绝）
     *               3: 退款处理中
     *               4: 已完成
     *               5: 已驳回
     *               6: 已取消
     *               7: 强制执行中
     */
    @GetMapping("/seller/list")
    public Result getSellerAfterSaleList(@RequestParam Long sellerId,
                                         @RequestParam(required = false) Integer status) {
        log.info("查询卖家售后列表：sellerId={}, status={}", sellerId, status);
        List<AfterSaleVO> list = afterSaleService.getSellerAfterSaleList(sellerId, status);
        return Result.success(list);
    }

    /**
     * 商家处理售后
     * 处理逻辑：
     * - approved=true: 商家同意，直接执行退款
     * - approved=false: 商家拒绝，转入管理员仲裁
     *   - 拒绝次数+1
     *   - 状态变为待管理员仲裁（status=2）
     */
    @PostMapping("/seller/handle")
    public Result sellerHandle(@Valid @RequestBody SellerHandleDTO dto) {
        log.info("商家处理售后：afterSaleId={}, sellerId={}, approved={}",
                dto.getAfterSaleId(), dto.getSellerId(), dto.getApproved());
        afterSaleService.sellerHandle(dto);
        return Result.success();
    }

    /**
     * 买家取消售后
     * 只有状态为"待商家审核"或"待管理员仲裁"时可以取消
     */
    @PutMapping("/cancel/{afterSaleNo}")
    public Result cancelAfterSale(@RequestParam Long userId,
                                  @PathVariable String afterSaleNo) {
        log.info("取消售后申请：userId={}, afterSaleNo={}", userId, afterSaleNo);
        afterSaleService.cancelAfterSale(userId, afterSaleNo);
        return Result.success();
    }

    /**
     * 检查是否可以申请售后
     * 检查规则：
     * - 订单状态必须是已收货或待评价
     * - 不能有进行中的售后申请（状态1,2,3,4,7）
     */
    @GetMapping("/can-apply/{orderItemId}")
    public Result canApplyAfterSale(@PathVariable Long orderItemId) {
        boolean canApply = afterSaleService.canApplyAfterSale(orderItemId);
        return Result.success(canApply);
    }
}