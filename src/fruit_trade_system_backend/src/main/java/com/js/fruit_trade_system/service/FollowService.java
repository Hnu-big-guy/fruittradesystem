package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.pojo.FollowSeller;
import com.js.fruit_trade_system.pojo.FollowUser;
import com.js.fruit_trade_system.vo.FollowStatsVO;

import java.util.List;

public interface FollowService {

    /**
     * 关注卖家
     */
    void followSeller(Long customerId, Long sellerId);

    /**
     * 取消关注卖家
     */
    void unfollowSeller(Long customerId, Long sellerId);

    /**
     * 检查是否已关注
     */
    boolean isFollowing(Long customerId, Long sellerId);

    /**
     * 获取用户关注的卖家列表
     */
    List<FollowSeller> getFollowingList(Long customerId);

    /**
     * 获取卖家的粉丝列表
     */
    List<FollowUser> getFollowerList(Long sellerId);

    /**
     * 统计用户关注数量
     */
    int countFollowing(Long customerId);

    /**
     * 统计卖家粉丝数量
     */
    int countFollowers(Long sellerId);

    /**
     * 获取用户关注统计信息
     */
    FollowStatsVO getFollowStats(Long userId);
}