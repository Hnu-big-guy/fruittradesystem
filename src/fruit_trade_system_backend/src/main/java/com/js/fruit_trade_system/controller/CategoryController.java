package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.dto.CategoryDTO;
import com.js.fruit_trade_system.pojo.Category;
import com.js.fruit_trade_system.service.CategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 水果种类控制器
 */
@RestController
@RequestMapping("/categories")
public class CategoryController {

    @Autowired
    private CategoryService categoryService;

    /**
     * 添加新分类
     */
    @PostMapping
    public ResponseEntity<Category> addCategory(@Validated @RequestBody CategoryDTO categoryDTO) {
        Category newCategory = categoryService.addCategory(categoryDTO);
        return ResponseEntity.ok(newCategory);
    }

    /**
     * 更新分类信息
     */
    @PutMapping
    public ResponseEntity<Category> updateCategory(@Validated @RequestBody CategoryDTO categoryDTO) {
        Category updatedCategory = categoryService.updateCategory(categoryDTO);
        return ResponseEntity.ok(updatedCategory);
    }

    /**
     * 删除分类
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Boolean> deleteCategory(@PathVariable Long id) {
        boolean result = categoryService.deleteCategory(id);
        return ResponseEntity.ok(result);
    }

    /**
     * 获取单个分类详情
     */
    @GetMapping("/{id}")
    public ResponseEntity<Category> getCategoryById(@PathVariable Long id) {
        Category category = categoryService.getCategoryById(id);
        return ResponseEntity.ok(category);
    }

    /**
     * 根据编码获取分类
     */
    @GetMapping("/code/{code}")
    public ResponseEntity<Category> getCategoryByCode(@PathVariable String code) {
        Category category = categoryService.getCategoryByCode(code);
        return ResponseEntity.ok(category);
    }

    /**
     * 获取所有分类列表
     */
    @GetMapping("/list")
    public ResponseEntity<List<Category>> getAllCategories() {
        List<Category> categories = categoryService.getAllCategories();
        return ResponseEntity.ok(categories);
    }

    /**
     * 根据父分类ID获取子分类列表
     */
    @GetMapping("/parent/{parentId}")
    public ResponseEntity<List<Category>> getCategoriesByParentId(@PathVariable Long parentId) {
        List<Category> categories = categoryService.getCategoriesByParentId(parentId);
        return ResponseEntity.ok(categories);
    }

    /**
     * 根据级别获取分类列表
     */
    @GetMapping("/level/{level}")
    public ResponseEntity<List<Category>> getCategoriesByLevel(@PathVariable Integer level) {
        List<Category> categories = categoryService.getCategoriesByLevel(level);
        return ResponseEntity.ok(categories);
    }

    /**
     * 根据显示状态获取分类列表
     */
    @GetMapping("/show/{isShow}")
    public ResponseEntity<List<Category>> getCategoriesByIsShow(@PathVariable Integer isShow) {
        List<Category> categories = categoryService.getCategoriesByIsShow(isShow);
        return ResponseEntity.ok(categories);
    }

    /**
     * 更新分类显示状态
     */
    @PutMapping("/{id}/show")
    public ResponseEntity<Boolean> updateCategoryIsShow(@PathVariable Long id, @RequestParam Integer isShow) {
        boolean result = categoryService.updateCategoryIsShow(id, isShow);
        return ResponseEntity.ok(result);
    }

    /**
     * 根据条件分页查询分类
     */
    @PostMapping("/page")
    public ResponseEntity<List<Category>> getCategoriesByCondition(
            @RequestBody CategoryDTO categoryDTO,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        int start = page * size;
        List<Category> categories = categoryService.getCategoriesByCondition(categoryDTO, start, size);
        return ResponseEntity.ok(categories);
    }

    /**
     * 根据条件查询分类总数
     */
    @PostMapping("/count")
    public ResponseEntity<Integer> countCategoriesByCondition(@RequestBody CategoryDTO categoryDTO) {
        int count = categoryService.countCategoriesByCondition(categoryDTO);
        return ResponseEntity.ok(count);
    }
}