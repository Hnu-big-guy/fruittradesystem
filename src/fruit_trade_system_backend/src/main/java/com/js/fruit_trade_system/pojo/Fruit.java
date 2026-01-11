package com.js.fruit_trade_system.pojo;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 水果商品表实体类
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Fruit {
    /**
     * 商品ID
     */
    private Long id;

    /**
     * 商品编号
     */
    private String productNo;

    /**
     * 商品名称
     */
    private String name;

    /**
     * 商品副标题
     */
    private String subtitle;

    /**
     * 分类
     */
    private String type;

    /**
     * 质量层级
     */
    private String quality;

    /**
     * 商家ID
     */
    private Long sellerId;

    /**
     * 主图
     */
    private String mainImage;

    /**
     * 子图，多个图片用逗号分隔
     */
    private String subImages;

    /**
     * 商品详情
     */
    private String detail;

    /**
     * 销售价格
     */
    private BigDecimal price;

    /**
     * 原价
     */
    private BigDecimal originalPrice;

    /**
     * 库存数量
     */
    private Integer stock;

    /**
     * 库存预警数量
     */
    private Integer stockWarning;

    /**
     * 销售单位
     */
    private String unit;

    /**
     * 重量（千克）
     */
    private BigDecimal weight;

    /**
     * 规格
     */
    private String specification;

    /**
     * 保质期（天）
     */
    private Integer shelfLife;

    /**
     * 生产日期
     */
    private LocalDate productionDate;

    /**
     * 产地
     */
    private String originPlace;

    /**
     * 营养信息
     */
    private String nutritionInfo;

    /**
     * 储存方式
     */
    private String storageMethod;

    /**
     * 配送信息
     */
    private String shippingInfo;

    /**
     * 售后服务
     */
    private String afterSaleService;

    /**
     * 评分（1-5分）
     */
    private BigDecimal rating;

    /**
     * 评论数量
     */
    private Integer reviewCount;

    /**
     * 销售数量
     */
    private Integer saleCount;

    /**
     * 浏览数量
     */
    private Integer viewCount;

    /**
     * 收藏数量
     */
    private Integer collectCount;

    /**
     * 是否上架（0-否 1-是）
     */
    private Integer Status;

    /**
     * 是否新品（0-否 1-是）
     */
    private Integer isNew;

    /**
     * 是否热销（0-否 1-是）
     */
    private Integer isHot;

    /**
     * 是否推荐（0-否 1-是）
     */
    private Integer isRecommend;

    /**
     * 排序顺序
     */
    private Integer sortOrder;

    /**
     * SEO标题
     */
    private String seoTitle;

    /**
     * SEO关键词
     */
    private String seoKeywords;

    /**
     * SEO描述
     */
    private String seoDescription;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;

    /**
     * 更新时间
     */
    private LocalDateTime updatedAt;

    /**
     * 软删除时间
     */
    private LocalDateTime deletedAt;
}