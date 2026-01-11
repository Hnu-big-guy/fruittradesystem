package com.js.fruit_trade_system.controller;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import com.github.pagehelper.PageInfo;
import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.FruitDTO;
import com.js.fruit_trade_system.pojo.Fruit;
import com.js.fruit_trade_system.service.FruitService;
import com.js.fruit_trade_system.util.UserContext;

import jakarta.validation.constraints.NotNull;

@RestController
@RequestMapping("/fruit")
public class FruitController {

    @Autowired
    private FruitService fruitService;

    /**
     * 分析水果图片
     */
    @PostMapping("/analyse")
    public Result analyseImage(@RequestParam("imageUrl") String imageUrl) {
        return Result.success(fruitService.analysisFruit(imageUrl));
    }

    /**
     * 添加水果商品
     */
    @PostMapping("/add")
    public Result addFruit(@Validated @RequestBody FruitDTO fruitDTO) {
        fruitService.addFruit(fruitDTO);
        return Result.success("添加成功");
    }

    /**
     * 更新水果商品
     */
    @PutMapping("/update")
    public Result updateFruit(@Validated @RequestBody FruitDTO fruitDTO) {
        boolean success = fruitService.updateFruit(fruitDTO);
        return success ? Result.success("更新成功") : Result.error("商品不存在");
    }

    /**
     * 删除水果商品
     */
    @DeleteMapping("/delete/{id}")
    public Result deleteFruit(@PathVariable @NotNull(message = "商品ID不能为空") Long id) {
        boolean success = fruitService.deleteFruitById(id);
        return success ? Result.success("删除成功") : Result.error("商品不存在");
    }

    /**
     * 批量删除水果商品
     */
    @DeleteMapping("/batch-delete")
    public Result batchDeleteFruits(@RequestBody List<Long> ids) {
        boolean success = fruitService.batchDeleteFruits(ids);
        return success ? Result.success("批量删除成功") : Result.error("批量删除失败");
    }

    /**
     * 根据ID查询水果商品
     */
    @GetMapping("/detail-by-id/{id}")
    public Result getFruitDetail(@PathVariable @NotNull(message = "商品ID不能为空") Long id) {
        Fruit fruit = fruitService.getFruitById(id);
        return fruit != null ? Result.success(fruit) : Result.error("商品不存在");
    }

    /**
     * 根据商品编号查询水果
     */
    @GetMapping("" +
            "/detail-by-productNo/{productNo}")
    public Result getFruitDetailByProductNo(@PathVariable String productNo) {
        Fruit fruit = fruitService.getFruitByProductNo(productNo);
        return fruit != null ? Result.success(fruit) : Result.error("商品不存在");
    }

    /**
     * 根据分类查询水果商品列表
     */
    @GetMapping("/list-by-type")
    public Result findFruitsByType(@RequestParam("type") String type) {
        List<Fruit> fruits = fruitService.findFruitsByType(type);
        return Result.success(fruits);
    }

    /**
     * 根据商家ID查询水果商品列表
     */
    @GetMapping("/list-by-sellerId")
    public Result findFruitListBySellerId(@RequestParam("sellerId") Long sellerId) {
        List<Fruit> fruits = fruitService.findFruitsBySellerId(sellerId);
        return Result.success(fruits);
    }

    /**
     * 分页查询水果商品列表
     */
    @GetMapping("/list/page")
    public Result getFruitListByPage(
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize,
            @RequestParam(required = false) String type,
            @RequestParam(required = false) Long sellerId) {
        PageInfo<Fruit> pageInfo = fruitService.findFruitListByPage(type, sellerId, pageNum, pageSize);
        return Result.success(pageInfo);
    }

    /**
     * 查询所有上架商品列表
     */
    @GetMapping("/list/all")
    public Result getAllOnSaleFruits() {
        List<Fruit> fruits = fruitService.findAllOnSaleFruits();
        return Result.success(fruits);
    }

    /**
     * 关键词搜索水果商品
     */
    @GetMapping("/search")
    public Result searchFruits(
            @RequestParam String keyword,
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize) {
        PageInfo<Fruit> pageInfo = fruitService.searchFruits(keyword, pageNum, pageSize);
        return Result.success(pageInfo);
    }

    /**
     * 获取水果排行榜
     */
    @GetMapping("/ranking")
    public Result getRanking(
            @RequestParam(defaultValue = "sale") String type,
            @RequestParam(defaultValue = "10") Integer limit) {
        List<Fruit> fruits = fruitService.getRankingByType(type, limit);
        return Result.success(fruits);
    }

    /**
     * 获取综合排行榜
     */
    @GetMapping("/ranking/all")
    public Result getAllRankings(@RequestParam(defaultValue = "10") Integer limit) {
        Map<String, List<Fruit>> rankings = fruitService.getAllRankings(limit);
        return Result.success(rankings);
    }

    /**
     * 商品打分
     */
    @PostMapping("/evaluate")
    public Result evaluateFruit(
            @RequestParam("id") Long fruitId,
            @RequestParam(defaultValue = "5") BigDecimal rating) {
        boolean success = fruitService.evaluateFruit(fruitId, rating);
        return success ? Result.success("评价成功") : Result.error("评价失败");
    }

    /**
     * 查询当前用户库存小于50的商品
     */
    @GetMapping("/low-stock")
    public Result findLowStockFruits() {
        Long sellerId = UserContext.getCurrentUserId();
        List<Fruit> fruits = fruitService.findLowStockFruitsBySellerId(sellerId);
        return Result.success(fruits);
    }

    /**
     * 计算商品综合分数
     */
    @GetMapping("/score/{id}")
    public Result calculateFruitScore(@PathVariable @NotNull(message = "商品ID不能为空") Long id) {
        BigDecimal score = fruitService.calculateFruitScore(id);
        return Result.success(score);
    }
    
    /**
     * 获取商品智能比对得分
     * @param id 商品ID
     * @return 统一响应结果
     */
    @GetMapping("/smart-score/{id}")
    public Result getSmartComparisonScores(@PathVariable @NotNull(message = "商品ID不能为空") Long id) {
        try {
            Map<String, BigDecimal> scores = fruitService.getSmartComparisonScores(id);
            return Result.success(scores);
        } catch (Exception e) {
            return Result.error("获取智能比对得分失败: " + e.getMessage());
        }
    }
    
    /**
     * 获取极致性价比得分
     * @param id 商品ID
     * @return 统一响应结果
     */
    @GetMapping("/score/best-value/{id}")
    public Result getBestValueScore(@PathVariable @NotNull(message = "商品ID不能为空") Long id) {
        try {
            BigDecimal score = fruitService.calculateBestValueScore(id);
            return Result.success(score);
        } catch (Exception e) {
            return Result.error("计算极致性价比得分失败: " + e.getMessage());
        }
    }
    
    /**
     * 获取品质得分
     * @param id 商品ID
     * @return 统一响应结果
     */
    @GetMapping("/score/quality/{id}")
    public Result getQualityScore(@PathVariable @NotNull(message = "商品ID不能为空") Long id) {
        try {
            BigDecimal score = fruitService.calculateQualityScore(id);
            return Result.success(score);
        } catch (Exception e) {
            return Result.error("计算品质得分失败: " + e.getMessage());
        }
    }
    
    /**
     * 获取预算有限型得分
     * @param id 商品ID
     * @param minPrice 最低价格
     * @param maxPrice 最高价格
     * @return 统一响应结果
     */
    @GetMapping("/score/budget/{id}")
    public Result getBudgetScore(
            @PathVariable @NotNull(message = "商品ID不能为空") Long id,
            @RequestParam BigDecimal minPrice,
            @RequestParam BigDecimal maxPrice) {
        try {
            BigDecimal score = fruitService.calculateBudgetScore(id, minPrice, maxPrice);
            return Result.success(score);
        } catch (Exception e) {
            return Result.error("计算预算有限型得分失败: " + e.getMessage());
        }
    }
    
    /**
     * 获取爆款热度得分
     * @param id 商品ID
     * @return 统一响应结果
     */
    @GetMapping("/score/hot/{id}")
    public Result getHotScore(@PathVariable @NotNull(message = "商品ID不能为空") Long id) {
        try {
            BigDecimal score = fruitService.calculateHotScore(id);
            return Result.success(score);
        } catch (Exception e) {
            return Result.error("计算爆款热度得分失败: " + e.getMessage());
        }
    }
    
    /**
     * 获取潜力新秀得分
     * @param id 商品ID
     * @return 统一响应结果
     */
    @GetMapping("/score/potential/{id}")
    public Result getPotentialScore(@PathVariable @NotNull(message = "商品ID不能为空") Long id) {
        try {
            BigDecimal score = fruitService.calculatePotentialScore(id);
            return Result.success(score);
        } catch (Exception e) {
            return Result.error("计算潜力新秀得分失败: " + e.getMessage());
        }
    }
    
    /**
     * 获取精明比价得分
     * @param id 商品ID
     * @return 统一响应结果
     */
    @GetMapping("/score/unit-value/{id}")
    public Result getUnitValueScore(@PathVariable @NotNull(message = "商品ID不能为空") Long id) {
        try {
            BigDecimal score = fruitService.calculateUnitValueScore(id);
            return Result.success(score);
        } catch (Exception e) {
            return Result.error("计算精明比价得分失败: " + e.getMessage());
        }
    }

    /**
     * 猜你喜欢 - 随机推荐商品
     */
    @GetMapping("/recommend")
    public Result getRecommendedFruits(
            @RequestParam(defaultValue = "7") Integer limit) {
        List<Fruit> fruits = fruitService.findRecommendedFruits(limit);
        return Result.success(fruits);
    }
}