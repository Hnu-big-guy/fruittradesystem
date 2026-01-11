package com.js.fruit_trade_system.pojo;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import java.time.LocalDateTime;

/**
 * 用户关注关系表实体类
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Follow {
    /**
     * 主键ID
     */
    private Long id;

    /**
     * 买家ID(关注者)
     */
    private Long customerId;

    /**
     * 卖家ID(被关注者)
     */
    private Long sellerId;

    /**
     * 创建时间
     */
    private LocalDateTime createTime;
}
