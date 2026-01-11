package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.CategoryDTO;
import com.js.fruit_trade_system.pojo.Category;

import java.util.List;

/**
 * 水果种类管理服务接口
 */
public interface CategoryService {

    /**
     * 添加分类
     */
    Category addCategory(CategoryDTO categoryDTO);

    /**
     * 更新分类
     */
    Category updateCategory(CategoryDTO categoryDTO);

    /**
     * 删除分类
     */
    boolean deleteCategory(Long id);

    /**
     * 根据ID查询分类
     */
    Category getCategoryById(Long id);

    /**
     * 根据编码查询分类
     */
    Category getCategoryByCode(String code);

    /**
     * 查询所有分类
     */
    List<Category> getAllCategories();

    /**
     * 根据父分类ID查询子分类
     */
    List<Category> getCategoriesByParentId(Long parentId);

    /**
     * 根据级别查询分类
     */
    List<Category> getCategoriesByLevel(Integer level);

    /**
     * 查询显示的分类
     */
    List<Category> getCategoriesByIsShow(Integer isShow);

    /**
     * 更新分类显示状态
     */
    boolean updateCategoryIsShow(Long id, Integer isShow);

    /**
     * 根据条件分页查询分类
     */
    List<Category> getCategoriesByCondition(CategoryDTO categoryDTO, int start, int size);

    /**
     * 根据条件查询分类总数
     */
    int countCategoriesByCondition(CategoryDTO categoryDTO);
}