package com.js.fruit_trade_system.runner;

import com.js.fruit_trade_system.mapper.FavoriteMapper;
import com.js.fruit_trade_system.mapper.FollowMapper;
import com.js.fruit_trade_system.pojo.Favorite;
import com.js.fruit_trade_system.pojo.Follow;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Component;

import java.util.List;

import static com.js.fruit_trade_system.util.RedisConstants.*;

/**
 * 缓存预热：系统启动时将关注和收藏数据加载到 Redis
 */
@Component
@Slf4j
public class CacheWarmUpRunner implements CommandLineRunner {

    @Autowired
    private FollowMapper followMapper;

    @Autowired
    private FavoriteMapper favoriteMapper;

    @Autowired
    private StringRedisTemplate redisTemplate;

    @Override
    public void run(String... args) {
        log.info("==================== 开始预热缓存 ====================");

        long startTime = System.currentTimeMillis();

        try {
            // 预热关注数据
            warmUpFollowCache();

            // 预热收藏数据
            warmUpFavoriteCache();

            long endTime = System.currentTimeMillis();
            log.info("==================== 缓存预热完成，耗时 {} ms ====================", endTime - startTime);

        } catch (Exception e) {
            log.error("缓存预热失败", e);
        }
    }

    /**
     * 预热关注数据
     */
    private void warmUpFollowCache() {
        log.info("开始预热关注数据...");

        List<Follow> follows = followMapper.findAll();

        if (follows == null || follows.isEmpty()) {
            log.info("关注数据为空，跳过预热");
            return;
        }

        int count = 0;
        for (Follow follow : follows) {
            try {
                // 用户关注列表：follow:{customerId} -> Set<sellerId>
                String followKey = FOLLOW_KEY + follow.getCustomerId();
                redisTemplate.opsForSet().add(followKey, follow.getSellerId().toString());

                // 卖家粉丝列表：follower:{sellerId} -> Set<customerId>
                String followerKey = FOLLOWER_KEY + follow.getSellerId();
                redisTemplate.opsForSet().add(followerKey, follow.getCustomerId().toString());

                count++;
            } catch (Exception e) {
                log.error("预热关注数据失败: customerId={}, sellerId={}",
                        follow.getCustomerId(), follow.getSellerId(), e);
            }
        }

        log.info("关注数据预热完成，共 {} 条", count);
    }

    /**
     * 预热收藏数据
     */
    private void warmUpFavoriteCache() {
        log.info("开始预热收藏数据...");

        List<Favorite> favorites = favoriteMapper.findAll();

        if (favorites == null || favorites.isEmpty()) {
            log.info("收藏数据为空，跳过预热");
            return;
        }

        int count = 0;
        for (Favorite favorite : favorites) {
            try {
                // 用户收藏列表：favorite:{userId} -> Set<fruitId>
                String favoriteKey = FAVORITE_KEY + favorite.getUserId();
                redisTemplate.opsForSet().add(favoriteKey, favorite.getFruitId().toString());

                // 商品收藏计数：fruit:fav:count:{fruitId} -> count
                String countKey = FRUIT_FAV_COUNT_KEY + favorite.getFruitId();
                redisTemplate.opsForValue().increment(countKey);

                count++;
            } catch (Exception e) {
                log.error("预热收藏数据失败: userId={}, fruitId={}",
                        favorite.getUserId(), favorite.getFruitId(), e);
            }
        }

        log.info("收藏数据预热完成，共 {} 条", count);
    }
}