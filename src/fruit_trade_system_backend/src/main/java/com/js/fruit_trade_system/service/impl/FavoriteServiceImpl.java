package com.js.fruit_trade_system.service.impl;

import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.FavoriteMapper;
import com.js.fruit_trade_system.mapper.FruitMapper;
import com.js.fruit_trade_system.pojo.Favorite;
import com.js.fruit_trade_system.pojo.FavoriteFruit;
import com.js.fruit_trade_system.pojo.Fruit;
import com.js.fruit_trade_system.service.FavoriteService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

import static com.js.fruit_trade_system.util.RedisConstants.*;

@Service
@Slf4j
public class FavoriteServiceImpl implements FavoriteService {

    @Autowired
    private FavoriteMapper favoriteMapper;

    @Autowired
    private FruitMapper fruitMapper;

    @Autowired
    private StringRedisTemplate redisTemplate;

    /**
     * 添加收藏
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public boolean addFavorite(Long userId, Long fruitId) {
        // 检查商品是否存在
        Fruit fruit = fruitMapper.findById(fruitId);
        if (fruit == null) {
            throw new BusinessException("商品不存在");
        }

        String favoriteKey = FAVORITE_KEY + userId;

        // 通过Redis检查是否已收藏
        if (Boolean.TRUE.equals(redisTemplate.opsForSet().isMember(favoriteKey, fruitId.toString()))) {
            throw new BusinessException("已经收藏过该商品");
        }

        // 写入数据库
        Favorite favorite = new Favorite();
        favorite.setUserId(userId);
        favorite.setFruitId(fruitId);
        favorite.setCreatedAt(LocalDateTime.now());
        int result = favoriteMapper.insert(favorite);

        if (result > 0) {
            // 写入Redis：用户收藏列表
            redisTemplate.opsForSet().add(favoriteKey, fruitId.toString());
            // 增加商品收藏计数
            String countKey = FRUIT_FAV_COUNT_KEY + fruitId;
            redisTemplate.opsForValue().increment(countKey);

            // 同时更新数据库中的收藏数（保持数据一致）
            fruitMapper.increaseCollectCount(fruitId);

            log.info("用户{}收藏商品{}", userId, fruitId);
        }

        return result > 0;
    }

    /**
     * 取消收藏
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public boolean removeFavorite(Long userId, Long fruitId) {
        String favoriteKey = FAVORITE_KEY + userId;

        // 通过Redis检查是否已收藏
        if (Boolean.FALSE.equals(redisTemplate.opsForSet().isMember(favoriteKey, fruitId.toString()))) {
            throw new BusinessException("未收藏该商品");
        }

        // 从数据库删除
        int result = favoriteMapper.delete(userId, fruitId);

        if (result > 0) {
            // 从Redis删除
            redisTemplate.opsForSet().remove(favoriteKey, fruitId.toString());
            // 减少商品收藏计数
            String countKey = FRUIT_FAV_COUNT_KEY + fruitId;
            redisTemplate.opsForValue().decrement(countKey);

            // 同时更新数据库
            fruitMapper.decreaseCollectCount(fruitId);

            log.info("用户{}取消收藏商品{}", userId, fruitId);
        }

        return result > 0;
    }

    /**
     * 检查是否已收藏（直接查Redis）
     */
    @Override
    public boolean isFavorite(Long userId, Long fruitId) {
        String favoriteKey = FAVORITE_KEY + userId;
        return Boolean.TRUE.equals(redisTemplate.opsForSet().isMember(favoriteKey, fruitId.toString()));
    }

    /**
     * 获取用户收藏的商品列表
     */
    @Override
    public List<FavoriteFruit> getFavoriteList(Long userId) {
        return favoriteMapper.findFruitsByUserId(userId);
    }

    /**
     * 统计用户收藏数量
     */
    @Override
    public int countUserFavorites(Long userId) {
        String favoriteKey = FAVORITE_KEY + userId;
        Long size = redisTemplate.opsForSet().size(favoriteKey);
        return size != null ? size.intValue() : 0;
    }

    /**
     * 统计商品被收藏数量
     */
    @Override
    public int countFruitFavorites(Long fruitId) {
        String countKey = FRUIT_FAV_COUNT_KEY + fruitId;
        String count = redisTemplate.opsForValue().get(countKey);
        return count != null ? Integer.parseInt(count) : 0;
    }
}