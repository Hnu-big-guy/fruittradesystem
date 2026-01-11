package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.Category;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 水果种类管理Mapper接口
 */
@Mapper
public interface CategoryMapper {

    /**
     * 添加分类
     */
    int insert(Category category);

    /**
     * 更新分类
     */
    int update(Category category);

    /**
     * 根据ID删除分类
     */
    int deleteById(Long id);

    /**
     * 根据ID查询分类
     */
    Category findById(Long id);

    /**
     * 根据编码查询分类
     */
    Category findByCode(String code);

    /**
     * 查询所有分类
     */
    List<Category> findAll();

    /**
     * 根据父分类ID查询子分类
     */
    List<Category> findByParentId(Long parentId);

    /**
     * 根据级别查询分类
     */
    List<Category> findByLevel(Integer level);

    /**
     * 查询显示的分类
     */
    List<Category> findByIsShow(Integer isShow);

    /**
     * 更新分类显示状态
     */
    int updateIsShow(@Param("id") Long id, @Param("isShow") Integer isShow);

    /**
     * 根据条件分页查询分类
     */
    List<Category> findByCondition(@Param("category") Category category, @Param("start") int start, @Param("size") int size);

    /**
     * 根据条件查询分类总数
     */
    int countByCondition(Category category);
}