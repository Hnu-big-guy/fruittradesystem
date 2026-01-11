package com.js.fruit_trade_system.util;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.function.Function;
import java.util.function.Supplier;

import org.springframework.beans.factory.DisposableBean;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.data.redis.core.script.DefaultRedisScript;
import org.springframework.stereotype.Component;

import static com.js.fruit_trade_system.util.RedisConstants.BATCH_DELAY_MS;
import static com.js.fruit_trade_system.util.RedisConstants.BATCH_DELETE_SIZE;
import static com.js.fruit_trade_system.util.RedisConstants.CACHE_NULL_TTL;
import static com.js.fruit_trade_system.util.RedisConstants.LOCK_MAX_RETRIES;
import static com.js.fruit_trade_system.util.RedisConstants.LOCK_TTL;

import cn.hutool.core.util.RandomUtil;
import cn.hutool.core.util.StrUtil;
import cn.hutool.json.JSONObject;
import cn.hutool.json.JSONUtil;
import lombok.extern.slf4j.Slf4j;

/**
 * 增强版缓存工具类（解决击穿、雪崩、穿透、分布式锁）
 */
@Slf4j
@Component
public class RedisUtils implements DisposableBean {

    private final StringRedisTemplate stringRedisTemplate;

    // 修复空值判断
    private static final String NULL_CACHE_VALUE = "";

    // 修复锁值管理
    private final ThreadLocal<String> lockValueHolder = new ThreadLocal<>();

    // Lua脚本：原子性删除锁
    private static final DefaultRedisScript<Long> UNLOCK_SCRIPT;
    private static final DefaultRedisScript<String> GET_AND_SET_SCRIPT;

    static {
        // 释放锁的Lua脚本
        UNLOCK_SCRIPT = new DefaultRedisScript<>();
        UNLOCK_SCRIPT.setScriptText(
            "if redis.call('get', KEYS[1]) == ARGV[1] then " +
                "return redis.call('del', KEYS[1]) " +
                "else " +
                "return 0 " +
                "end"
        );
        UNLOCK_SCRIPT.setResultType(Long.class);

        // 获取并设置缓存的Lua脚本
        GET_AND_SET_SCRIPT = new DefaultRedisScript<>();
        GET_AND_SET_SCRIPT.setScriptText(
            "local value = redis.call('get', KEYS[1]) " +
                "if not value then " +
                "redis.call('set', KEYS[1], ARGV[1], 'EX', ARGV[2]) " +
                "return 'SET' " +
                "else " +
                "return value " +
                "end"
        );
        GET_AND_SET_SCRIPT.setResultType(String.class);
    }

    private static final ExecutorService CACHE_REBUILD_EXECUTOR = Executors.newFixedThreadPool(10);

    public RedisUtils(StringRedisTemplate stringRedisTemplate) {
        this.stringRedisTemplate = stringRedisTemplate;
    }

    // ========== 基础缓存操作 ==========

    /**
     * 普通缓存写入（带随机过期防雪崩）
     */
    public void set(String key, Object value, Long time, TimeUnit unit) {
        try {
            long baseSeconds = unit.toSeconds(time);
            // 添加随机偏移（防止雪崩）：基础时间 ± 20%
            long randomOffset = (long) (baseSeconds * 0.2 * RandomUtil.randomDouble(-1, 1));
            long expireSeconds = Math.max(60, baseSeconds + randomOffset); // 最少1分钟

            stringRedisTemplate.opsForValue().set(key, JSONUtil.toJsonStr(value),
                expireSeconds, TimeUnit.SECONDS);
            log.debug("缓存设置成功: key={}, expireSeconds={}", key, expireSeconds);
        } catch (Exception e) {
            log.error("缓存设置失败: key={}", key, e);
            throw new RuntimeException("缓存设置失败", e);
        }
    }

    /**
     * 逻辑过期写入(热点key)
     */
    public void setWithLogicalExpire(String key, Object value, Long time, TimeUnit unit) {
        try {
            RedisData redisData = new RedisData();
            redisData.setData(value);
            redisData.setExpireTime(LocalDateTime.now().plusSeconds(unit.toSeconds(time)));
            stringRedisTemplate.opsForValue().set(key, JSONUtil.toJsonStr(redisData));
            log.debug("逻辑过期缓存设置成功: key={}", key);
        } catch (Exception e) {
            log.error("逻辑过期缓存设置失败: key={}", key, e);
            throw new RuntimeException("逻辑过期缓存设置失败", e);
        }
    }

    // ========== 防缓存击穿（热点Key） ==========

    /**
     * 查询缓存（互斥锁解决缓存击穿）
     */
    public <R, ID> R queryWithMutex(String keyPrefix, ID id, Class<R> type,
                                    Function<ID, R> dbFallback, Long time, TimeUnit unit) {
        String key = keyPrefix + id;
        String json;
        R r = null;
        boolean isLocked = false;
        int maxRetries = 30; // 最大重试次数，避免无限循环
        int retryCount = 0;

        while (retryCount < maxRetries) {
            // 1. 从缓存查询
            json = stringRedisTemplate.opsForValue().get(key);

            // 2. 缓存存在且不为空
            if (StrUtil.isNotBlank(json)) {
                // 检查是否为空值缓存
                if (NULL_CACHE_VALUE.equals(json)) {
                    log.debug("命中空值缓存: key={}", key);
                    return null;
                }
                try {
                    return JSONUtil.toBean(json, type);
                } catch (Exception e) {
                    log.error("JSON解析失败，清除缓存并重新查询: key={}", key, e);
                    stringRedisTemplate.delete(key);
                    break; // 跳出循环重新获取数据
                }
            }

            // 3. 缓存不存在，获取互斥锁
            String lockKey = "lock:" + keyPrefix + id;

            try {
                isLocked = tryLockWithValue(lockKey);
                if (isLocked) {
                    log.debug("获取锁成功，开始查询数据库: key={}", key);
                    // 4. 双重检查（获取锁后再次检查缓存）
                    json = stringRedisTemplate.opsForValue().get(key);
                    if (StrUtil.isNotBlank(json)) {
                        // 检查是否为空值缓存
                        if (NULL_CACHE_VALUE.equals(json)) {
                            return null;
                        }
                        try {
                            return JSONUtil.toBean(json, type);
                        } catch (Exception e) {
                            log.error("JSON解析失败，清除缓存并重新查询: key={}", key, e);
                            stringRedisTemplate.delete(key);
                        }
                    }

                    // 5. 查询数据库
                    r = dbFallback.apply(id);

                    // 6. 处理空值（防穿透）
                    if (r == null) {
                        log.debug("数据库查询结果为空，设置空值缓存: key={}", key);
                        long nullTtlMinutes = CACHE_NULL_TTL + RandomUtil.randomLong(1, 10);
                        stringRedisTemplate.opsForValue().set(key, NULL_CACHE_VALUE,
                            nullTtlMinutes, TimeUnit.MINUTES);
                        return null;
                    }

                    // 7. 写入缓存（带随机过期防雪崩）
                    this.set(key, r, time, unit);
                    break;
                } else {
                    // 获取锁失败，休眠后重试
                    retryCount++;
                    log.debug("获取锁失败，重试第{}次: key={}", retryCount, key);
                    Thread.sleep(50);
                }
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw new RuntimeException("缓存查询被中断", e);
            } finally {
                // 8. 释放锁（只要获取到锁就释放，不管查询结果如何）
                if (isLocked) {
                    unlockWithLua(lockKey);
                }
            }
        }

        // 如果达到最大重试次数仍未获取到锁，直接查询数据库
        if (r == null) {
            log.debug("超过最大重试次数，直接查询数据库: key={}", key);
            r = dbFallback.apply(id);
            // 写入缓存（可选）
            if (r != null) {
                this.set(key, r, time, unit);
            }
        }

        return r;
    }

    /**
     * 查询缓存（逻辑过期解决缓存击穿）
     */
    public <R, ID> R queryWithLogicalExpire(String keyPrefix, ID id, Class<R> type,
                                            Function<ID, R> dbFallback, Long time, TimeUnit unit) {
        String key = keyPrefix + id;
        String json = stringRedisTemplate.opsForValue().get(key);

        if (StrUtil.isBlank(json)) {
            // 缓存不存在，返回null（需要其他策略如回源查询）
            return null;
        }

        try {
            RedisData redisData = JSONUtil.toBean(json, RedisData.class);
            R r = JSONUtil.toBean((JSONObject) redisData.getData(), type);
            LocalDateTime expireTime = redisData.getExpireTime();

            // 1. 未过期，直接返回
            if (expireTime.isAfter(LocalDateTime.now())) {
                return r;
            }

            // 2. 已过期，尝试获取锁重建
            String lockKey = "lock:" + keyPrefix + id;
            boolean isLock = tryLockWithValue(lockKey);

            if (isLock) {
                log.debug("缓存已过期，获取到锁进行异步重建: key={}", key);
                // 保存当前线程的锁值
                String currentLockValue = lockValueHolder.get();

                // 3. 获取到锁，异步重建缓存
                CACHE_REBUILD_EXECUTOR.submit(() -> {
                    // 将锁值传递给异步线程
                    lockValueHolder.set(currentLockValue);
                    try {
                        R newData = dbFallback.apply(id);
                        if (newData != null) {
                            this.setWithLogicalExpire(key, newData, time, unit);
                            log.debug("异步缓存重建成功: key={}", key);
                        }
                    } catch (Exception e) {
                        log.error("缓存重建失败: key={}", key, e);
                    } finally {
                        try {
                            unlockWithLua(lockKey);
                        } catch (Exception e) {
                            log.error("异步释放锁失败: key={}", lockKey, e);
                        } finally {
                            lockValueHolder.remove();
                        }
                    }
                });
            }

            // 4. 返回旧数据（允许短暂的不一致）
            return r;
        } catch (Exception e) {
            log.error("逻辑过期缓存解析失败: key={}", key, e);
            // 清除无效缓存
            stringRedisTemplate.delete(key);
            return null;
        }
    }

    /**
     * 查询列表缓存（防缓存击穿）
     */
    public <R> List<R> queryListWithMutex(String key, Class<R> type,
                                          Supplier<List<R>> dbFallback, Long time, TimeUnit unit) {
        // 1. 查询缓存
        String json = stringRedisTemplate.opsForValue().get(key);

        if (StrUtil.isNotBlank(json)) {
            // 2. 缓存存在，直接返回
            try {
                return JSONUtil.toList(json, type);
            } catch (Exception e) {
                log.error("JSON列表解析失败，清除缓存并重新查询: key={}", key, e);
                stringRedisTemplate.delete(key);
            }
        }

        // 处理空值缓存（json要么是null，要么是空字符串）
        if (json != null && NULL_CACHE_VALUE.equals(json)) {
            return Collections.emptyList();
        }

        // 3. 缓存不存在，获取互斥锁
        String lockKey = "lock:" + key;
        List<R> result = null;
        int maxRetries = 10;
        int retryCount = 0;
        boolean isLock = false;

        try {
            // 使用循环代替递归，避免栈溢出
            while (!isLock && retryCount < maxRetries) {
                isLock = tryLockWithValue(lockKey);
                if (!isLock) {
                    retryCount++;
                    Thread.sleep(50);
                }
            }

            if (!isLock) {
                log.debug("获取锁失败，直接查询数据库: key={}", key);
                result = dbFallback.get();
                if (result != null && !result.isEmpty()) {
                    this.set(key, result, time, unit);
                }
                return result != null ? result : Collections.emptyList();
            }

            // 4. 双重检查（获取锁后再次检查缓存）
            json = stringRedisTemplate.opsForValue().get(key);
            if (StrUtil.isNotBlank(json)) {
                try {
                    return JSONUtil.toList(json, type);
                } catch (Exception e) {
                    log.error("JSON列表解析失败，清除缓存: key={}", key, e);
                    stringRedisTemplate.delete(key);
                }
            }
            // 处理空值缓存
            if (json != null && NULL_CACHE_VALUE.equals(json)) {
                return Collections.emptyList();
            }

            // 5. 查询数据库
            result = dbFallback.get();

            // 6. 处理空值（防穿透）
            if (result == null || result.isEmpty()) {
                long nullTtlMinutes = CACHE_NULL_TTL + RandomUtil.randomLong(1, 10);
                stringRedisTemplate.opsForValue().set(key, NULL_CACHE_VALUE,
                    nullTtlMinutes, TimeUnit.MINUTES);
                return Collections.emptyList();
            }

            // 7. 写入缓存（带随机过期防雪崩）
            this.set(key, result, time, unit);

        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new RuntimeException("缓存查询被中断", e);
        } finally {
            // 8. 释放锁
            if (isLock) {
                unlockWithLua(lockKey);
            }
        }

        return result != null ? result : Collections.emptyList();
    }

    // ========== 分布式锁方法 ==========

    /**
     * 获取分布式锁（带唯一值防误删）
     */
    public boolean tryLockWithValue(String key) {
        try {
            String value = UUID.randomUUID().toString();
            boolean success = Boolean.TRUE.equals(stringRedisTemplate.opsForValue()
                .setIfAbsent(key, value, LOCK_TTL, TimeUnit.SECONDS));
            if (success) {
                lockValueHolder.set(value);
                log.debug("分布式锁获取成功: key={}, value={}", key, value);
            }
            return success;
        } catch (Exception e) {
            log.error("获取分布式锁失败: key={}", key, e);
            return false;
        }
    }

    /**
     * 尝试获取锁（带重试）
     */
    public boolean tryLockWithRetry(String key, int maxRetries, long retryIntervalMs) {
        for (int i = 0; i < maxRetries; i++) {
            if (tryLockWithValue(key)) {
                return true;
            }
            try {
                Thread.sleep(retryIntervalMs);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                log.warn("获取锁重试被中断: key={}", key, e);
                return false;
            }
        }
        log.debug("获取锁达到最大重试次数仍未成功: key={}, maxRetries={}", key, maxRetries);
        return false;
    }

    /**
     * 释放分布式锁（使用Lua脚本保证原子性）
     */
    public void unlockWithLua(String key) {
        try {
            String lockValue = lockValueHolder.get();
            if (lockValue == null) {
                log.warn("锁值不存在，可能已被清除或未正确设置: key={}", key);
                return;
            }

            Long result = stringRedisTemplate.execute(
                UNLOCK_SCRIPT,
                Collections.singletonList(key),
                lockValue
            );

            if (result != null && result == 1L) {
                log.debug("释放分布式锁成功: key={}", key);
            } else {
                log.debug("释放分布式锁失败或锁已不存在: key={}", key);
            }
        } catch (Exception e) {
            log.error("释放分布式锁异常: key={}", key, e);
        } finally {
            lockValueHolder.remove();  // 确保清理ThreadLocal
        }
    }

    /**
     * 分布式锁执行任务
     */
    public <T> T executeWithLock(String lockKey, Supplier<T> task,
                                 int maxRetries, long retryIntervalMs) {
        boolean locked = tryLockWithRetry(lockKey, maxRetries, retryIntervalMs);
        if (!locked) {
            throw new RuntimeException("获取分布式锁失败: " + lockKey);
        }

        try {
            return task.get();
        } finally {
            unlockWithLua(lockKey);
        }
    }

    /**
     * 简化的分布式锁执行（使用默认配置）
     */
    public <T> T executeWithLock(String lockKey, Supplier<T> task) {
        return executeWithLock(lockKey, task, LOCK_MAX_RETRIES, 100L);
    }

    // ========== 批量操作 ==========

    /**
     * 批量删除缓存（防雪崩）
     */
    public void deleteBatchWithDelay(String pattern, long delaySeconds) {
        try {
            Set<String> keys = stringRedisTemplate.keys(pattern);
            if (keys != null && !keys.isEmpty()) {
                log.debug("开始批量删除缓存: pattern={}, count={}", pattern, keys.size());
                // 分批删除，避免瞬时大量删除
                List<String> keyList = new ArrayList<>(keys);

                for (int i = 0; i < keyList.size(); i += BATCH_DELETE_SIZE) {
                    List<String> batch = keyList.subList(i, Math.min(i + BATCH_DELETE_SIZE, keyList.size()));
                    stringRedisTemplate.delete(batch);

                    if (i + BATCH_DELETE_SIZE < keyList.size()) {
                        try {
                            Thread.sleep(BATCH_DELAY_MS);
                        } catch (InterruptedException e) {
                            Thread.currentThread().interrupt();
                            log.warn("批量删除缓存被中断", e);
                            break;
                        }
                    }
                }
                log.info("批量删除缓存完成: pattern={}, count={}", pattern, keys.size());
            }
        } catch (Exception e) {
            log.error("批量删除缓存异常: pattern={}", pattern, e);
        }
    }

    /**
     * 原子性获取并设置缓存
     */
    public void setIfAbsentAtomic(String key, Object value, Long time, TimeUnit unit) {
        try {
            String valueJson = JSONUtil.toJsonStr(value);
            String result = stringRedisTemplate.execute(
                GET_AND_SET_SCRIPT,
                Collections.singletonList(key),
                valueJson,
                String.valueOf(unit.toSeconds(time))
            );
            log.debug("原子操作结果: key={}, result={}", key, result);
        } catch (Exception e) {
            log.error("原子性设置缓存失败: key={}", key, e);
        }
    }

    // ========== 缓存预热 ==========

    /**
     * 缓存预热（防冷启动问题）
     */
    public <R, ID> void warmUpCache(String keyPrefix, List<ID> ids,
                                    Function<ID, R> dbFallback,
                                    Long time, TimeUnit unit) {
        if (ids == null || ids.isEmpty()) {
            return;
        }

        log.info("开始缓存预热: keyPrefix={}, count={}", keyPrefix, ids.size());
        int successCount = 0;

        for (ID id : ids) {
            try {
                String key = keyPrefix + id;
                String json = stringRedisTemplate.opsForValue().get(key);

                if (StrUtil.isBlank(json)) {
                    R data = dbFallback.apply(id);
                    if (data != null) {
                        this.set(key, data, time, unit);
                        successCount++;
                    }
                }

                // 避免预热过快压垮数据库
                if (successCount % 10 == 0) {
                    Thread.sleep(100);
                }
            } catch (Exception e) {
                log.error("缓存预热失败: id={}", id, e);
            }
        }

        log.info("缓存预热完成: total={}, success={}", ids.size(), successCount);
    }

    // ========== 简化查询方法 ==========

    /**
     * 查询单个对象（防击穿、防穿透、防雪崩）
     */
    public <R, ID> R querySafe(String keyPrefix, ID id, Class<R> type,
                               Function<ID, R> dbFallback, Long time, TimeUnit unit) {
        // 对于AI对话这种读多写少的数据，使用逻辑过期策略更好
        // 但这里提供通用方法，可根据业务场景选择

        // 1. 如果是热点数据（可配置），使用逻辑过期
        // 2. 否则使用互斥锁

        return queryWithMutex(keyPrefix, id, type, dbFallback, time, unit);
    }

    /**
     * 删除单个缓存键
     */
    public void delete(String key) {
        try {
            stringRedisTemplate.delete(key);
            log.debug("删除缓存键: key={}", key);
        } catch (Exception e) {
            log.error("删除缓存键失败: key={}", key, e);
        }
    }

    /**
     * 删除多个缓存键
     */
    public void delete(Collection<String> keys) {
        if (keys == null || keys.isEmpty()) {
            return;
        }
        try {
            stringRedisTemplate.delete(keys);
            log.debug("批量删除缓存键: count={}", keys.size());
        } catch (Exception e) {
            log.error("批量删除缓存键失败", e);
        }
    }

    /**
     * 根据模式删除缓存键
     */
    public void deleteByPattern(String pattern) {
        try {
            Set<String> keys = stringRedisTemplate.keys(pattern);
            if (keys != null && !keys.isEmpty()) {
                stringRedisTemplate.delete(keys);
                log.debug("按模式删除缓存键: pattern={}, count={}", pattern, keys.size());
            }
        } catch (Exception e) {
            log.error("按模式删除缓存键失败: pattern={}", pattern, e);
        }
    }

    /**
     * 检查缓存是否存在
     */
    public Boolean hasKey(String key) {
        try {
            return stringRedisTemplate.hasKey(key);
        } catch (Exception e) {
            log.error("检查缓存键是否存在失败: key={}", key, e);
            return false;
        }
    }

    /**
     * 获取缓存剩余过期时间
     */
    public Long getExpire(String key, TimeUnit unit) {
        try {
            return stringRedisTemplate.getExpire(key, unit);
        } catch (Exception e) {
            log.error("获取缓存过期时间失败: key={}", key, e);
            return null;
        }
    }

    @Override
    public void destroy() {
        // 清理ThreadLocal
        lockValueHolder.remove();

        // 关闭线程池
        if (CACHE_REBUILD_EXECUTOR != null && !CACHE_REBUILD_EXECUTOR.isShutdown()) {
            log.info("开始关闭缓存重建线程池");
            CACHE_REBUILD_EXECUTOR.shutdown();
            try {
                if (!CACHE_REBUILD_EXECUTOR.awaitTermination(10, TimeUnit.SECONDS)) {
                    CACHE_REBUILD_EXECUTOR.shutdownNow();
                    if (!CACHE_REBUILD_EXECUTOR.awaitTermination(10, TimeUnit.SECONDS)) {
                        log.error("缓存重建线程池未能正常关闭");
                    }
                }
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                CACHE_REBUILD_EXECUTOR.shutdownNow();
                log.error("关闭缓存重建线程池被中断", e);
            }
        }
        log.info("RedisUtils资源清理完成");
    }
}