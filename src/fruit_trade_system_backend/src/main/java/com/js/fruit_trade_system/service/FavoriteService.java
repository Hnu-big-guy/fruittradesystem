package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.pojo.FavoriteFruit;

import java.util.List;

/**
 * 收藏服务接口
 */
public interface FavoriteService {

    /**
     * 添加收藏
     * @param userId 用户ID
     * @param fruitId 商品ID
     * @return 收藏结果
     */
    boolean addFavorite(Long userId, Long fruitId);

    /**
     * 取消收藏
     * @param userId 用户ID
     * @param fruitId 商品ID
     * @return 取消结果
     */
    boolean removeFavorite(Long userId, Long fruitId);

    /**
     * 检查是否已收藏
     * @param userId 用户ID
     * @param fruitId 商品ID
     * @return 是否已收藏
     */
    boolean isFavorite(Long userId, Long fruitId);

    /**
     * 获取用户收藏的商品列表
     * @param userId 用户ID
     * @return 收藏的商品列表
     */
    List<FavoriteFruit> getFavoriteList(Long userId);

    /**
     * 统计用户收藏数量
     * @param userId 用户ID
     * @return 收藏数量
     */
    int countUserFavorites(Long userId);

    /**
     * 统计商品被收藏数量
     * @param fruitId 商品ID
     * @return 被收藏数量
     */
    int countFruitFavorites(Long fruitId);
}