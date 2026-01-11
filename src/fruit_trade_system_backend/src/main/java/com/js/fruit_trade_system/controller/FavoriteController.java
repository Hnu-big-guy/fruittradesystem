package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.service.FavoriteService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 收藏控制器
 */
@RestController
@RequestMapping("/favorite")
public class FavoriteController {

    @Autowired
    private FavoriteService favoriteService;

    /**
     * 添加收藏
     */
    @PostMapping("/add/{fruitId}")
    public Result addFavorite(@PathVariable Long fruitId, HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        favoriteService.addFavorite(userId, fruitId);
        return Result.success("收藏成功");
    }

    /**
     * 取消收藏
     */
    @DeleteMapping("/remove/{fruitId}")
    public Result removeFavorite(@PathVariable Long fruitId, HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        favoriteService.removeFavorite(userId, fruitId);
        return Result.success("取消收藏成功");
    }

    /**
     * 检查是否已收藏
     */
    @GetMapping("/check/{fruitId}")
    public Result checkFavorite(@PathVariable Long fruitId, HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        return Result.success(favoriteService.isFavorite(userId, fruitId));
    }

    /**
     * 获取用户收藏的商品列表
     */
    @GetMapping("/list")
    public Result getFavoriteList(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        return Result.success(favoriteService.getFavoriteList(userId));
    }

    /**
     * 获取用户收藏数量
     */
    @GetMapping("/count")
    public Result getUserFavoriteCount(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        return Result.success(favoriteService.countUserFavorites(userId));
    }

    /**
     * 获取商品被收藏数量
     */
    @GetMapping("/fruit-count/{fruitId}")
    public Result getFruitFavoriteCount(@PathVariable Long fruitId) {
        return Result.success(favoriteService.countFruitFavorites(fruitId));
    }
}