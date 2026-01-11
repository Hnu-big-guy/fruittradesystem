package com.js.fruit_trade_system.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 排行榜表实体类
 */
@Data
@NoArgsConstructor
@AllArgsConstructor

public class FruitRank {
    private Long id;
    private String productNo;
    private Long sellerId;
    private String name;
    private Long categoryId;
    private BigDecimal price;
    private BigDecimal originalPrice;
    private Integer stock;
    private String unit;
    private String detail;
    private String mainImage;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    private Integer status;
    private String subTitle;
    private BigDecimal weight;
    private BigDecimal rating;
    private Integer saleCount;
    private Integer viewCount;
}
