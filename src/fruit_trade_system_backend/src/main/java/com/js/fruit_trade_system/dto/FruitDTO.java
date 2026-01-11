package com.js.fruit_trade_system.dto;

import lombok.Data;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import java.math.BigDecimal;
import java.time.LocalDate;

/**
 * 水果商品DTO类
 */
@Data
public class FruitDTO {

    /**
     * 商品ID
     */
    private Long id;

    /**
     * 商品编号
     */
    @NotBlank(message = "商品编号不能为空")
    @Size(max = 32, message = "商品编号不能超过32个字符")
    private String productNo;

    /**
     * 商品名称
     */
    @NotBlank(message = "商品名称不能为空")
    @Size(max = 200, message = "商品名称不能超过200个字符")
    private String name;

    /**
     * 商品副标题
     */
    @Size(max = 500, message = "商品副标题不能超过500个字符")
    private String subtitle;

    /**
     * 分类
     */
    @NotNull(message = "分类ID不能为空")
    private String type;

    /**
     * 质量层级
     */
    @NotNull(message = "质量层级不能为空")
    private String quality;

    /**
     * 商家ID
     */
    @NotNull(message = "商家ID不能为空")
    private Long sellerId;

    /**
     * 主图(url)
     */
    @NotBlank(message = "主图不能为空")
    @Size(max = 500, message = "主图路径不能超过500个字符")
    private String mainImage;

    /**
     * 子图，多个图片用逗号分隔(url)
     */
    @Size(max = 2000, message = "子图路径不能超过2000个字符")
    private String subImages;

    /**
     * 商品详情
     */
    @NotBlank(message = "商品详情不能为空")
    @Size(max = 10000, message = "商品详情不能超过10000个字符")
    private String detail;

    /**
     * 销售价格
     */
    @NotNull(message = "销售价格不能为空")
    private BigDecimal price;

    /**
     * 原价
     */
    private BigDecimal originalPrice;

    /**
     * 库存数量（按销售单位计）
     */
    @NotNull(message = "库存数量不能为空")
    private Integer stock;

    /**
     * 库存预警数量
     */
    private Integer stockWarning;

    /**
     * 销售单位
     */
    @NotBlank(message = "销售单位不能为空")
    @Size(max = 20, message = "单位不能超过20个字符")
    private String unit;

    /**
     * 重量（千克）
     */
    @NotNull(message = "重量不能为空")
    private BigDecimal weight;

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
    @Size(max = 100, message = "产地不能超过100个字符")
    private String originPlace;

    /**
     * 营养信息
     */
    @Size(max = 500, message = "营养信息不能超过500个字符")
    private String nutritionInfo;

    /**
     * 储存方式
     */
    @Size(max = 500, message = "储存方式不能超过500个字符")
    private String storageMethod;

    /**
     * 配送信息
     */
    @Size(max = 500, message = "配送信息不能超过500个字符")
    private String shippingInfo;

    /**
     * 售后服务
     */
    @Size(max = 500, message = "售后服务不能超过500个字符")
    private String afterSaleService;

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
    @Size(max = 200, message = "SEO标题不能超过200个字符")
    private String seoTitle;

    /**
     * SEO关键词
     */
    @Size(max = 500, message = "SEO关键词不能超过500个字符")
    private String seoKeywords;

    /**
     * SEO描述
     */
    @Size(max = 1000, message = "SEO描述不能超过1000个字符")
    private String seoDescription;
}