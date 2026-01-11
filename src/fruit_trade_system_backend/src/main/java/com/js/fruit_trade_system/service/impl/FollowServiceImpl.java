package com.js.fruit_trade_system.service.impl;

import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.FollowMapper;
import com.js.fruit_trade_system.mapper.UserMapper;
import com.js.fruit_trade_system.pojo.Follow;
import com.js.fruit_trade_system.pojo.FollowSeller;
import com.js.fruit_trade_system.pojo.FollowUser;
import com.js.fruit_trade_system.pojo.User;
import com.js.fruit_trade_system.service.FollowService;
import com.js.fruit_trade_system.vo.FollowStatsVO;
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
public class FollowServiceImpl implements FollowService {

    @Autowired
    private FollowMapper followMapper;

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private StringRedisTemplate redisTemplate;

    /**
     * 关注卖家
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public void followSeller(Long customerId, Long sellerId) {
        // 不能关注自己
        if (customerId.equals(sellerId)) {
            throw new BusinessException("不能关注自己");
        }

        String followKey = FOLLOW_KEY + customerId;

        // 通过 Redis 检查是否已关注
        if (Boolean.TRUE.equals(redisTemplate.opsForSet().isMember(followKey, sellerId.toString()))) {
            throw new BusinessException("已经关注过该卖家");
        }

        // 检查卖家是否存在
        User seller = userMapper.findById(sellerId.intValue());
        if (seller == null) {
            throw new BusinessException("卖家不存在");
        }

        // 写入数据库
        Follow follow = new Follow();
        follow.setCustomerId(customerId);
        follow.setSellerId(sellerId);
        follow.setCreateTime(LocalDateTime.now());
        followMapper.insert(follow);

        // 写入 Redis
        redisTemplate.opsForSet().add(followKey, sellerId.toString());
        redisTemplate.opsForSet().add(FOLLOWER_KEY + sellerId, customerId.toString());

        log.info("用户{}关注卖家{}", customerId, sellerId);
    }

    /**
     * 取消关注卖家
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public void unfollowSeller(Long customerId, Long sellerId) {
        String followKey = FOLLOW_KEY + customerId;

        // 通过 Redis 检查是否已关注
        if (Boolean.FALSE.equals(redisTemplate.opsForSet().isMember(followKey, sellerId.toString()))) {
            throw new BusinessException("未关注该卖家");
        }

        // 从数据库删除
        followMapper.delete(customerId, sellerId);

        // 从 Redis 删除
        redisTemplate.opsForSet().remove(followKey, sellerId.toString());
        redisTemplate.opsForSet().remove(FOLLOWER_KEY + sellerId, customerId.toString());

        log.info("用户{}取消关注卖家{}", customerId, sellerId);
    }

    /**
     * 检查是否已关注
     */
    @Override
    public boolean isFollowing(Long customerId, Long sellerId) {
        String followKey = FOLLOW_KEY + customerId;
        return Boolean.TRUE.equals(redisTemplate.opsForSet().isMember(followKey, sellerId.toString()));
    }

    /**
     * 获取用户关注的卖家列表
     */
    @Override
    public List<FollowSeller> getFollowingList(Long customerId) {
        return followMapper.findSellersByCustomerId(customerId);
    }

    /**
     * 获取卖家的粉丝列表
     */
    @Override
    public List<FollowUser> getFollowerList(Long sellerId) {
        return followMapper.findUsersBySellerId(sellerId);
    }

    /**
     * 统计用户关注数量
     */
    @Override
    public int countFollowing(Long customerId) {
        String followKey = FOLLOW_KEY + customerId;
        Long size = redisTemplate.opsForSet().size(followKey);
        return size != null ? size.intValue() : 0;
    }

    /**
     * 统计卖家粉丝数量
     */
    @Override
    public int countFollowers(Long sellerId) {
        String followerKey = FOLLOWER_KEY + sellerId;
        Long size = redisTemplate.opsForSet().size(followerKey);
        return size != null ? size.intValue() : 0;
    }

    /**
     * 获取用户关注统计信息
     */
    @Override
    public FollowStatsVO getFollowStats(Long userId) {
        int followingCount = countFollowing(userId);
        int followerCount = countFollowers(userId);
        return new FollowStatsVO(followingCount, followerCount);
    }
}