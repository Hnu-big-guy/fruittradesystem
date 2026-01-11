package com.js.fruit_trade_system.pojo;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import java.time.LocalDateTime;

/**
 * 用户收藏关系表实体类
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Favorite {
    /**
     * 收藏ID
     */
    private Long id;

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 水果商品ID
     */
    private Long fruitId;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;
}