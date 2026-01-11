package com.js.fruit_trade_system.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 关注统计 VO
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class FollowStatsVO {
    private Integer followingCount;  // 关注数
    private Integer followerCount;   // 粉丝数
}