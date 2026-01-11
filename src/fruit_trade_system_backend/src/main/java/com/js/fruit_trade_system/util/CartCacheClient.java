package com.js.fruit_trade_system.util;

import cn.hutool.json.JSONUtil;
import com.js.fruit_trade_system.dto.CartCacheDTO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

import static com.js.fruit_trade_system.util.RedisConstants.CART_EXPIRE_DAYS;
import static com.js.fruit_trade_system.util.RedisConstants.CART_KEY_PREFIX;

/**
 * 购物车 Redis 缓存工具类
 */
@Slf4j
@Component
public class CartCacheClient {

    @Autowired
    private StringRedisTemplate redisTemplate;

    private String getCartKey(Long userId) {
        return CART_KEY_PREFIX + userId;
    }

    /**
     * 添加或更新购物车商品
     */
    public void addCartItem(Long userId, Long productId, CartCacheDTO cacheDTO) {
        String key = getCartKey(userId);
        redisTemplate.opsForHash().put(key, productId.toString(), JSONUtil.toJsonStr(cacheDTO));
        redisTemplate.expire(key, CART_EXPIRE_DAYS, TimeUnit.DAYS);
        log.info("用户{}添加商品{}到Redis购物车", userId, productId);
    }

    /**
     * 获取单个购物车商品
     */
    public CartCacheDTO getCartItem(Long userId, Long productId) {
        String key = getCartKey(userId);
        Object value = redisTemplate.opsForHash().get(key, productId.toString());
        if (value != null) {
            return JSONUtil.toBean(value.toString(), CartCacheDTO.class);
        }
        return null;
    }

    /**
     * 获取用户所有购物车商品
     */
    public List<CartCacheDTO> getCartList(Long userId) {
        String key = getCartKey(userId);
        Map<Object, Object> entries = redisTemplate.opsForHash().entries(key);

        List<CartCacheDTO> cartList = new ArrayList<>();
        for (Object value : entries.values()) {
            cartList.add(JSONUtil.toBean(value.toString(), CartCacheDTO.class));
        }
        return cartList;
    }

    /**
     * 更新购物车商品数量
     */
    public void updateQuantity(Long userId, Long productId, Integer quantity) {
        CartCacheDTO cacheDTO = getCartItem(userId, productId);
        if (cacheDTO != null) {
            cacheDTO.setQuantity(quantity);
            addCartItem(userId, productId, cacheDTO);
        }
    }

    /**
     * 更新购物车商品选中状态
     */
    public void updateSelected(Long userId, Long productId, Integer selected) {
        CartCacheDTO cacheDTO = getCartItem(userId, productId);
        if (cacheDTO != null) {
            cacheDTO.setSelected(selected);
            addCartItem(userId, productId, cacheDTO);
        }
    }

    /**
     * 删除购物车商品
     */
    public void deleteCartItem(Long userId, Long productId) {
        String key = getCartKey(userId);
        redisTemplate.opsForHash().delete(key, productId.toString());
        log.info("用户{}从Redis购物车删除商品{}", userId, productId);
    }

    /**
     * 批量删除购物车商品
     */
    public void deleteCartItems(Long userId, List<Long> productIds) {
        String key = getCartKey(userId);
        Object[] fields = productIds.stream().map(String::valueOf).toArray();
        redisTemplate.opsForHash().delete(key, fields);
        log.info("用户{}从Redis购物车批量删除商品：{}", userId, productIds);
    }

    /**
     * 清空购物车
     */
    public void clearCart(Long userId) {
        redisTemplate.delete(getCartKey(userId));
        log.info("清空用户{}的Redis购物车", userId);
    }

    /**
     * 检查购物车缓存是否存在
     */
    public boolean existsCart(Long userId) {
        return Boolean.TRUE.equals(redisTemplate.hasKey(getCartKey(userId)));
    }
}