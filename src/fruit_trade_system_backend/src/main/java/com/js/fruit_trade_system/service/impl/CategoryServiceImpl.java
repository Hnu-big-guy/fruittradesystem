package com.js.fruit_trade_system.service.impl;

import com.alibaba.fastjson.JSON;
import com.js.fruit_trade_system.dto.CategoryDTO;
import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.CategoryMapper;
import com.js.fruit_trade_system.pojo.Category;
import com.js.fruit_trade_system.service.CategoryService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.concurrent.TimeUnit;

import static com.js.fruit_trade_system.util.RedisConstants.*;

@Service
@Slf4j
public class CategoryServiceImpl implements CategoryService {

    @Autowired
    private CategoryMapper categoryMapper;

    @Autowired
    private StringRedisTemplate redisTemplate;

    @Override
    @Transactional
    public Category addCategory(CategoryDTO categoryDTO) {
        // 检查分类编码是否已存在
        if (categoryDTO.getCode() != null && !categoryDTO.getCode().isEmpty()) {
            Category existingCategory = categoryMapper.findByCode(categoryDTO.getCode());
            if (existingCategory != null) {
                throw new BusinessException("分类编码已存在");
            }
        }

        Category category = new Category();
        BeanUtils.copyProperties(categoryDTO, category);
        category.setCreatedAt(LocalDateTime.now());
        category.setUpdatedAt(LocalDateTime.now());

        categoryMapper.insert(category);

        // 清除分类缓存
        clearCategoryCache();

        log.info("添加分类成功: {}", category.getName());
        return category;
    }

    @Override
    @Transactional
    public Category updateCategory(CategoryDTO categoryDTO) {
        Category existingCategory = categoryMapper.findById(categoryDTO.getId());
        if (existingCategory == null) {
            throw new BusinessException("分类不存在");
        }

        if (categoryDTO.getCode() != null && !categoryDTO.getCode().isEmpty() &&
                !categoryDTO.getCode().equals(existingCategory.getCode())) {
            Category codeExists = categoryMapper.findByCode(categoryDTO.getCode());
            if (codeExists != null && !codeExists.getId().equals(categoryDTO.getId())) {
                throw new BusinessException("分类编码已存在");
            }
        }

        BeanUtils.copyProperties(categoryDTO, existingCategory);
        existingCategory.setUpdatedAt(LocalDateTime.now());
        categoryMapper.update(existingCategory);

        // 清除分类缓存
        clearCategoryCache();

        log.info("更新分类成功: {}", existingCategory.getName());
        return existingCategory;
    }

    @Override
    @Transactional
    public boolean deleteCategory(Long id) {
        Category category = categoryMapper.findById(id);
        if (category == null) {
            throw new BusinessException("分类不存在");
        }

        List<Category> subCategories = categoryMapper.findByParentId(id);
        if (!subCategories.isEmpty()) {
            throw new BusinessException("该分类下还有子分类，无法删除");
        }

        int result = categoryMapper.deleteById(id);

        // 清除分类缓存
        clearCategoryCache();

        log.info("删除分类成功: {}", category.getName());
        return result > 0;
    }

    @Override
    public Category getCategoryById(Long id) {
        String key = CATEGORY_KEY + id;

        // 1. 查缓存
        String json = redisTemplate.opsForValue().get(key);
        if (json != null) {
            return JSON.parseObject(json, Category.class);
        }

        // 2. 查数据库
        Category category = categoryMapper.findById(id);
        if (category == null) {
            throw new BusinessException("分类不存在");
        }

        // 3. 写入缓存
        redisTemplate.opsForValue().set(key, JSON.toJSONString(category), CATEGORY_EXPIRE_HOURS, TimeUnit.HOURS);

        return category;
    }

    @Override
    public Category getCategoryByCode(String code) {
        Category category = categoryMapper.findByCode(code);
        if (category == null) {
            throw new BusinessException("分类不存在");
        }
        return category;
    }

    @Override
    public List<Category> getAllCategories() {
        String key = CATEGORY_ALL_KEY;

        // 1. 查缓存
        String json = redisTemplate.opsForValue().get(key);
        if (json != null) {
            return JSON.parseArray(json, Category.class);
        }

        // 2. 查数据库
        List<Category> categories = categoryMapper.findAll();

        // 3. 写入缓存
        redisTemplate.opsForValue().set(key, JSON.toJSONString(categories), CATEGORY_EXPIRE_HOURS, TimeUnit.HOURS);

        return categories;
    }

    @Override
    public List<Category> getCategoriesByParentId(Long parentId) {
        String key = CATEGORY_PARENT_KEY + parentId;

        // 1. 查缓存
        String json = redisTemplate.opsForValue().get(key);
        if (json != null) {
            return JSON.parseArray(json, Category.class);
        }

        // 2. 查数据库
        List<Category> categories = categoryMapper.findByParentId(parentId);

        // 3. 写入缓存
        redisTemplate.opsForValue().set(key, JSON.toJSONString(categories), CATEGORY_EXPIRE_HOURS, TimeUnit.HOURS);

        return categories;
    }

    @Override
    public List<Category> getCategoriesByLevel(Integer level) {
        String key = CATEGORY_LEVEL_KEY + level;

        // 1. 查缓存
        String json = redisTemplate.opsForValue().get(key);
        if (json != null) {
            return JSON.parseArray(json, Category.class);
        }

        // 2. 查数据库
        List<Category> categories = categoryMapper.findByLevel(level);

        // 3. 写入缓存
        redisTemplate.opsForValue().set(key, JSON.toJSONString(categories), CATEGORY_EXPIRE_HOURS, TimeUnit.HOURS);

        return categories;
    }

    @Override
    public List<Category> getCategoriesByIsShow(Integer isShow) {
        return categoryMapper.findByIsShow(isShow);
    }

    @Override
    @Transactional
    public boolean updateCategoryIsShow(Long id, Integer isShow) {
        Category category = categoryMapper.findById(id);
        if (category == null) {
            throw new BusinessException("分类不存在");
        }

        int result = categoryMapper.updateIsShow(id, isShow);

        // 清除分类缓存
        clearCategoryCache();

        return result > 0;
    }

    @Override
    public List<Category> getCategoriesByCondition(CategoryDTO categoryDTO, int start, int size) {
        Category category = new Category();
        BeanUtils.copyProperties(categoryDTO, category);
        return categoryMapper.findByCondition(category, start, size);
    }

    @Override
    public int countCategoriesByCondition(CategoryDTO categoryDTO) {
        Category category = new Category();
        BeanUtils.copyProperties(categoryDTO, category);
        return categoryMapper.countByCondition(category);
    }

    /**
     * 清除所有分类相关缓存
     */
    private void clearCategoryCache() {
        // 删除所有分类缓存
        redisTemplate.delete(CATEGORY_ALL_KEY);

        // 删除按前缀匹配的缓存
        var keys = redisTemplate.keys(CATEGORY_KEY + "*");
        if (keys != null && !keys.isEmpty()) {
            redisTemplate.delete(keys);
        }

        var parentKeys = redisTemplate.keys(CATEGORY_PARENT_KEY + "*");
        if (parentKeys != null && !parentKeys.isEmpty()) {
            redisTemplate.delete(parentKeys);
        }

        var levelKeys = redisTemplate.keys(CATEGORY_LEVEL_KEY + "*");
        if (levelKeys != null && !levelKeys.isEmpty()) {
            redisTemplate.delete(levelKeys);
        }

        log.info("分类缓存已清除");
    }
}