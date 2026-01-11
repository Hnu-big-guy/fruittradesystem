package com.js.fruit_trade_system.util;

import java.util.concurrent.TimeUnit;

public class RedisConstants {
    // token Key
    public static final String TOKEN_KEY = "token:";
    // token 过期时间
    public static final int TOKEN_EXPIRE_DAYS = 7;
    // 验证码过期时间
    public static final int CODE_EXPIRE_MINUTES = 5;
    // 验证码 Key
    public static final String CODE_KEY = "sms:code:";
    // 用户信息 Key
    public static final String USER_INFO_KEY = "user:info:";
    // 缓存空值时间
    public static final Long CACHE_NULL_TTL = 2L;

    // 水果相关
    public static final String FRUIT_INFO_KEY = "fruit:info:";
    public static final String FRUIT_RANK_SALE_KEY = "fruit:rank:sale:";
    public static final String FRUIT_RANK_RATING_KEY = "fruit:rank:rating:";
    public static final String FRUIT_RANK_LATEST_KEY = "fruit:rank:latest:";

    // 水果信息缓存时间
    public static final Long FRUIT_INFO_TTL = 30L;
    public static final Long FRUIT_RANK_TTL = 60L;

    // 订单支付计时相关
    public static final String ORDER_DELAY_KEY = "order:delay:queue";
    public static final String PAYMENT_DELAY_KEY = "payment:delay:queue";

    // 订单相关
    public static final String ORDER_DETAIL_KEY = "order:detail:";
    public static final String ORDER_SEQ_KEY = "order:seq:";


    // 支付相关
    public static final String PAYMENT_SEQ_KEY = "payment:seq:";
    public static final String PAYMENT_LOCK_KEY = "payment:lock:";
    public static final String PAYMENT_STATUS_KEY = "payment:status:";

    // 购物车相关
    public static final String CART_KEY_PREFIX = "cart:";
    public static final Long CART_EXPIRE_DAYS = 30L;

    // 关注相关
    public static final String FOLLOW_KEY = "follow:";           // 用户关注的卖家集合 follow:{userId} -> Set<sellerId>
    public static final String FOLLOWER_KEY = "follower:";       // 卖家的粉丝集合 follower:{sellerId} -> Set<userId>

    // 收藏相关
    public static final String FAVORITE_KEY = "favorite:";       // 用户收藏的商品集合 favorite:{userId} -> Set<fruitId>
    public static final String FRUIT_FAV_COUNT_KEY = "fruit:fav:count:";  // 商品收藏数 fruit:fav:count:{fruitId} -> count

    // 评论相关
    public static final String COMMENT_FRUIT_KEY = "comment:fruit:";    // 商品评论列表 comment:fruit:{fruitId}
    public static final Long COMMENT_EXPIRE_HOURS = 2L;                 // 缓存2小时

    // 分类相关
    public static final String CATEGORY_ALL_KEY = "category:all";           // 所有分类
    public static final String CATEGORY_KEY = "category:";                  // 单个分类 category:{id}
    public static final String CATEGORY_PARENT_KEY = "category:parent:";    // 按父级分类 category:parent:{parentId}
    public static final String CATEGORY_LEVEL_KEY = "category:level:";      // 按层级分类 category:level:{level}
    public static final Long CATEGORY_EXPIRE_HOURS = 24L;                   // 缓存24小时

    // 地址相关
    public static final String ADDRESS_KEY = "address:";                    // 单个地址 address:{addressId}
    public static final String ADDRESS_USER_KEY = "address:user:";          // 用户地址列表 address:user:{userId}
    public static final String ADDRESS_DEFAULT_KEY = "address:default:";    // 用户默认地址 address:default:{userId}
    public static final Long ADDRESS_EXPIRE_HOURS = 2L;                     // 地址缓存2小时

    // 优惠券相关
    public static final String COUPON_USER_KEY = "coupon:user:";            // 用户优惠券列表 coupon:user:{userId}:{status}
    public static final String COUPON_COUNT_KEY = "coupon:count:";          // 用户可用优惠券数量 coupon:count:{userId}
    public static final String COUPON_DETAIL_KEY = "coupon:detail:";        // 优惠券详情 coupon:detail:{userId}:{userCouponId}
    public static final Long COUPON_EXPIRE_HOURS = 2L;                      // 优惠券缓存2小时

    // 售后相关
    public static final String AFTER_SALE_DETAIL_KEY = "aftersale:detail:";
    public static final String AFTER_SALE_SELLER_LIST_KEY = "aftersale:seller:";
    public static final String AFTER_SALE_USER_LIST_KEY = "aftersale:user:";
    public static final String AFTER_SALE_ALL_LIST_KEY = "aftersale:all:";
    public static final Long AFTER_SALE_EXPIRE_MINUTES = 15L;

    // 图表相关
    public static final String CHART_SALES_TABLE_KEY = "chart:sales:table:";        // 销售表格数据
    public static final String CHART_SALES_BAR_KEY = "chart:sales:bar:";            // 销售柱状图数据
    public static final String CHART_SALES_PIE_KEY = "chart:sales:pie:";            // 销售饼图数据
    public static final String CHART_SALE_COUNT_PIE_KEY = "chart:sale:count:pie:";   // 销量占比饼图数据
    public static final String CHART_VIEW_COUNT_PIE_KEY = "chart:view:count:pie:";   // 浏览量占比饼图数据
    public static final String CHART_COLLECT_COUNT_PIE_KEY = "chart:collect:count:pie:";   // 收藏量占比饼图数据
    public static final String CHART_SALES_TREND_KEY = "chart:sales:trend:";        // 销售趋势数据
    public static final String CHART_SUMMARY_KEY = "chart:summary:";                // 销售汇总数据
    public static final String CHART_DASHBOARD_KEY = "chart:dashboard:";            // 仪表盘数据
    public static final String CHART_FRUIT_TYPES_KEY = "chart:fruit:types";        // 水果类型列表
    public static final String CHART_AVG_PRICE_BAR_KEY = "chart:avg:price:bar:";   // 平均价格柱状图数据
    public static final Long CHART_EXPIRE_MINUTES = 15L;                            // 图表数据缓存15分钟

    // ========== AI聊天相关（补充完整） ==========

    // 缓存Key前缀
    public static final String AI_CONVERSATION_KEY = "ai:conversation:";             // 会话详情 ai:conversation:{sessionId}
    public static final String AI_CONVERSATION_USER_KEY = "ai:conversation:user:";   // 用户会话列表 ai:conversation:user:{userId}
    public static final String AI_MESSAGE_KEY = "ai:message:";                       // 会话消息 ai:message:{sessionId}
    public static final String AI_STATS_KEY = "ai:conversation:stats:";              // 会话统计 ai:conversation:stats:{sessionId}

    // 缓存过期时间
    public static final Long AI_CONVERSATION_EXPIRE_DAYS = 7L;                       // 会话详情缓存7天
    public static final Long AI_CONVERSATION_LIST_EXPIRE_DAYS = 3L;                  // 用户会话列表缓存3天
    public static final Long AI_MESSAGE_EXPIRE_HOURS = 24L;                          // 消息缓存24小时
    public static final Long AI_STATS_EXPIRE_HOURS = 6L;                             // 统计信息缓存6小时

    // 分布式锁Key前缀
    public static final String AI_CONVERSATION_LOCK_KEY = "lock:ai:conversation:";   // 会话操作锁
    public static final String AI_MESSAGE_LOCK_KEY = "lock:ai:message:";             // 消息操作锁
    public static final String AI_USER_LOCK_KEY = "lock:ai:user:";                   // 用户相关操作锁

    // 分布式锁过期时间（新增）
    public static final Long LOCK_TTL = 10L;                                         // 锁过期时间10秒
    public static final Long LOCK_WAIT_TIME = 3L;                                    // 锁等待时间3秒
    public static final int LOCK_MAX_RETRIES = 3;                                    // 最大重试次数

    // 逻辑过期时间（防击穿）
    public static final Long LOGICAL_EXPIRE_TTL = 30L;                               // 逻辑过期30分钟

    // 热点数据标识
    public static final String AI_HOT_CONVERSATION_KEY = "ai:hot:conversation:";     // 热点会话标识

    // ========== 系统级常量 ==========

    // 默认缓存时间单位（分钟）
    public static final TimeUnit DEFAULT_TIME_UNIT = TimeUnit.MINUTES;

    // 批量操作相关
    public static final int BATCH_DELETE_SIZE = 100;                                 // 批量删除大小
    public static final long BATCH_DELAY_MS = 50;                                    // 批量操作延迟ms

    // ========== RAG服务相关（新增） ==========
    
    // 缓存Key前缀
    public static final String RAG_CONVERSATION_KEY = "rag:conversation:";             // RAG会话详情 rag:conversation:{sessionId}
    public static final String RAG_CONVERSATION_USER_KEY = "rag:conversation:user:";   // RAG用户会话列表 rag:conversation:user:{userId}
    public static final String RAG_MESSAGE_KEY = "rag:message:";                       // RAG会话消息 rag:message:{sessionId}
    
    // 缓存过期时间
    public static final Long RAG_CONVERSATION_EXPIRE_MINUTES = 1440L;                 // RAG会话详情缓存1440分钟（7天）
    public static final Long RAG_MESSAGE_EXPIRE_HOURS = 24L;                          // RAG消息缓存24小时
    
    // 分布式锁Key前缀
    public static final String RAG_CONVERSATION_LOCK_KEY = "lock:rag:conversation:";   // RAG会话操作锁
    public static final String RAG_MESSAGE_LOCK_KEY = "lock:rag:message:";             // RAG消息操作锁
}