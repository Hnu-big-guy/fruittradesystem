package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.CommentDTO;
import com.js.fruit_trade_system.service.CommentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/comments")
public class CommentController {

    @Autowired
    private CommentService commentService;

    /**
     * 评论
     * @return 评论成功
     */
    @PostMapping("/comment")
    public Result commentSeller(@Validated @RequestBody CommentDTO commentDTO) {
        try{
            return commentService.commentSeller(commentDTO) ? Result.success("评价成功") : Result.error("评价失败");
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取某商品所有评论
     * @param fruitId 商品ID
     * @return 获取成功
     */
    @GetMapping("/get-fruit")
    public Result getComments(@RequestParam("fruitId") Long fruitId) {
        try{
            return Result.success(commentService.getComments(fruitId));
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取我的所有评价
     * @param userId 用户ID
     * @return 获取成功
     */
    @GetMapping("/get-mine")
    public Result getMineComments(@RequestParam("userId") Long userId) {
        try{
            return Result.success(commentService.getMineComments(userId));
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取订单内指定商品评论
     * @param orderNo 订单号
     * @param fruitId 商品ID
     * @return 商品评论
     */
    @GetMapping("get-order-fruit")
    public  Result getOrderFruitComment(@RequestParam("orderNo") String orderNo, @RequestParam("fruitId") Long fruitId) {
        try{
            return Result.success(commentService.getOrderFruitComment(orderNo, fruitId));
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 获取订单内所有评论
     * @param orderNo 订单号
     * @return 获取成功
     */
    @GetMapping("get-order")
    public Result getOrderComments(@RequestParam("orderNo") String orderNo) {
        try{
            return Result.success(commentService.getOrderComments(orderNo));
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }
}
