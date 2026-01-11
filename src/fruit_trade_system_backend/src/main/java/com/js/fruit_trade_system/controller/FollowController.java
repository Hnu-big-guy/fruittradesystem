package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.pojo.FollowSeller;
import com.js.fruit_trade_system.pojo.FollowUser;
import com.js.fruit_trade_system.service.FollowService;
import com.js.fruit_trade_system.vo.FollowStatsVO;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 关注控制器
 */
@RestController
@RequestMapping("/follow")
public class FollowController {

    @Autowired
    private FollowService followService;

    /**
     * 关注卖家
     */
    @PostMapping("/add/{sellerId}")
    public Result followSeller(@PathVariable Long sellerId, HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        followService.followSeller(userId, sellerId);
        return Result.success("关注成功");
    }

    /**
     * 取消关注卖家
     */
    @DeleteMapping("/remove/{sellerId}")
    public Result unfollowSeller(@PathVariable Long sellerId, HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        followService.unfollowSeller(userId, sellerId);
        return Result.success("取消关注成功");
    }

    /**
     * 检查是否已关注
     */
    @GetMapping("/check/{sellerId}")
    public Result checkFollow(@PathVariable Long sellerId, HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        return Result.success(followService.isFollowing(userId, sellerId));
    }

    /**
     * 获取用户关注的卖家列表
     */
    @GetMapping("/following")
    public Result getFollowingList(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        return Result.success(followService.getFollowingList(userId));
    }

    /**
     * 获取卖家的粉丝列表
     */
    @GetMapping("/followers/{sellerId}")
    public Result getFollowerList(@PathVariable Long sellerId) {
        return Result.success(followService.getFollowerList(sellerId));
    }

    /**
     * 获取关注统计信息
     */
    @GetMapping("/stats")
    public Result getFollowStats(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        return Result.success(followService.getFollowStats(userId));
    }

    /**
     * 获取指定卖家的粉丝数量
     */
    @GetMapping("/follower-count/{sellerId}")
    public Result getFollowerCount(@PathVariable Long sellerId) {
        return Result.success(followService.countFollowers(sellerId));
    }
}