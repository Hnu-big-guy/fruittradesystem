package com.js.fruit_trade_system.dto;

import lombok.Data;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

/**
 * 水果种类DTO类
 */
@Data
public class CategoryDTO {

    /**
     * 分类ID（更新时使用）
     */
    private Long id;

    /**
     * 父分类ID
     */
    private Long parentId;

    /**
     * 分类名称
     */
    @NotBlank(message = "分类名称不能为空")
    @Size(max = 50, message = "分类名称不能超过50个字符")
    private String name;

    /**
     * 分类编码
     */
    @Size(max = 20, message = "分类编码不能超过20个字符")
    private String code;

    /**
     * 分类级别
     */
    private Integer level;

    /**
     * 排序顺序
     */
    private Integer sortOrder;

    /**
     * 图标
     */
    @Size(max = 100, message = "图标不能超过100个字符")
    private String icon;

    /**
     * 图片
     */
    @Size(max = 100, message = "图片不能超过100个字符")
    private String image;

    /**
     * 分类描述
     */
    @Size(max = 200, message = "分类描述不能超过200个字符")
    private String description;

    /**
     * 是否显示（0:不显示 1:显示）
     */
    private Integer isShow;
}