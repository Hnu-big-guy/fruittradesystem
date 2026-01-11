package com.js.fruit_trade_system.service.impl;

import com.js.fruit_trade_system.dto.AddCartDTO;
import com.js.fruit_trade_system.dto.CartCacheDTO;
import com.js.fruit_trade_system.dto.UpdateCartDTO;
import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.AddressMapper;
import com.js.fruit_trade_system.mapper.CartMapper;
import com.js.fruit_trade_system.mapper.FruitMapper;
import com.js.fruit_trade_system.mapper.UserMapper;
import com.js.fruit_trade_system.pojo.Address;
import com.js.fruit_trade_system.pojo.Cart;
import com.js.fruit_trade_system.pojo.Fruit;
import com.js.fruit_trade_system.pojo.User;
import com.js.fruit_trade_system.service.CartService;
import com.js.fruit_trade_system.util.CartCacheClient;
import com.js.fruit_trade_system.vo.CartSettlementVO;
import com.js.fruit_trade_system.vo.CartSummaryVO;
import com.js.fruit_trade_system.vo.CartVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 购物车 Service 实现类
 * 使用 Redis 缓存 + 数据库双写策略
 */
@Slf4j
@Service
public class CartServiceImpl implements CartService {

    @Autowired
    private CartMapper cartMapper;

    @Autowired
    private FruitMapper fruitMapper;

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private AddressMapper addressMapper;

    @Autowired
    private CartCacheClient cartCacheClient;

    /**
     * 添加购物车
     * 先写数据库，再写 Redis
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void addCart(AddCartDTO dto) {
        Long userId = dto.getUserId();
        Long productId = dto.getProductId();

        // 1. 查询商品信息
        Fruit fruit = fruitMapper.findById(productId);
        if (fruit == null) {
            throw new BusinessException("商品不存在");
        }

        // 2. 检查库存
        if (fruit.getStock() < dto.getQuantity()) {
            throw new BusinessException("库存不足");
        }

        // 3. 查询卖家信息获取店铺名称
        User seller = userMapper.findById(Math.toIntExact(fruit.getSellerId()));
        String sellerName = (seller != null && seller.getShopName() != null)
                ? seller.getShopName()
                : "未知店铺";

        // 4. 检查是否已在购物车
        Cart existCart = cartMapper.selectByUserIdAndProductId(userId, productId);

        int finalQuantity;
        Long cartId;

        if (existCart != null) {
            // 已存在，更新数量
            finalQuantity = existCart.getQuantity() + dto.getQuantity();
            if (fruit.getStock() < finalQuantity) {
                throw new BusinessException("库存不足");
            }
            cartMapper.updateQuantity(userId, productId, finalQuantity);
            cartId = existCart.getId();
        } else {
            // 不存在，新增
            Cart cart = new Cart();
            cart.setUserId(userId);
            cart.setProductId(productId);
            cart.setQuantity(dto.getQuantity());
            cart.setFruitName(fruit.getName());
            cart.setFruitImage(fruit.getMainImage());
            cart.setSellerId(fruit.getSellerId());
            cart.setSellerName(sellerName);
            cart.setPrice(fruit.getPrice());
            cart.setSelected(1);

            cartMapper.insert(cart);
            finalQuantity = dto.getQuantity();
            cartId = cart.getId();
        }

        // 5. 同步到 Redis
        CartCacheDTO cacheDTO = buildCartCacheDTO(cartId, userId, productId, fruit, sellerName, finalQuantity, 1);
        cartCacheClient.addCartItem(userId, productId, cacheDTO);

        log.info("用户{}添加商品{}到购物车，数量：{}", userId, productId, dto.getQuantity());
    }

    /**
     * 获取购物车列表
     * 优先从 Redis 读取，没有则从数据库读取并回填
     */
    @Override
    public List<CartVO> getCartList(Long userId) {
        // 1. 先从 Redis 获取
        List<CartCacheDTO> cacheList = cartCacheClient.getCartList(userId);

        if (!cacheList.isEmpty()) {
            log.info("用户{}购物车从Redis获取，共{}件商品", userId, cacheList.size());
            return convertCacheToVOList(cacheList);
        }

        // 2. Redis 没有，从数据库获取
        List<CartVO> cartVOList = cartMapper.selectCartListByUserId(userId);

        // 3. 回填到 Redis
        if (cartVOList != null && !cartVOList.isEmpty()) {
            for (CartVO vo : cartVOList) {
                CartCacheDTO cacheDTO = convertVOToCache(vo, userId);
                cartCacheClient.addCartItem(userId, vo.getProductId(), cacheDTO);
            }
            log.info("用户{}购物车从数据库获取并回填Redis，共{}件商品", userId, cartVOList.size());
        }

        return cartVOList != null ? cartVOList : new ArrayList<>();
    }

    /**
     * 更新购物车数量
     * 先更新数据库，再更新 Redis
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void updateCartQuantity(UpdateCartDTO dto) {
        Long userId = dto.getUserId();
        Long productId = dto.getProductId();
        Integer newQuantity = dto.getQuantity();

        // 1. 查询购物车中是否有该商品
        Cart cart = cartMapper.selectByUserIdAndProductId(userId, productId);
        if (cart == null) {
            throw new BusinessException("购物车中没有该商品");
        }

        // 2. 查询商品信息和库存
        Fruit fruit = fruitMapper.findById(productId);
        if (fruit == null) {
            throw new BusinessException("商品不存在");
        }

        // 3. 库存校验
        if (fruit.getStock() < newQuantity) {
            throw new BusinessException("库存不足，当前库存：" + fruit.getStock());
        }

        // 4. 更新数据库
        cartMapper.updateQuantity(userId, productId, newQuantity);

        // 5. 更新 Redis
        cartCacheClient.updateQuantity(userId, productId, newQuantity);

        log.info("用户{}更新商品{}数量：{} -> {}", userId, productId, cart.getQuantity(), newQuantity);
    }

    /**
     * 更新购物车选中状态
     * 先更新数据库，再更新 Redis
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void updateCartSelected(Long userId, Long productId, Integer selected) {
        // 更新数据库
        cartMapper.updateSelected(userId, productId, selected);

        // 更新 Redis
        cartCacheClient.updateSelected(userId, productId, selected);

        log.info("用户{}更新商品{}选中状态为{}", userId, productId, selected);
    }

    /**
     * 删除购物车商品
     * 先删除数据库，再删除 Redis
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void deleteCart(Long userId, Long productId) {
        // 删除数据库
        cartMapper.deleteById(productId, userId);

        // 删除 Redis
        cartCacheClient.deleteCartItem(userId, productId);

        log.info("用户{}删除购物车中商品{}", userId, productId);
    }

    /**
     * 批量删除购物车商品
     * 先删除数据库，再删除 Redis
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void deleteBatchCart(Long userId, List<Long> productIds) {
        if (productIds == null || productIds.isEmpty()) {
            return;
        }

        // 删除数据库
        cartMapper.deleteBatch(productIds, userId);

        // 删除 Redis
        cartCacheClient.deleteCartItems(userId, productIds);

        log.info("用户{}批量删除购物车中商品：{}", userId, productIds);
    }

    /**
     * 获取购物车统计
     * 优先从 Redis 计算，没有则从数据库获取
     */
    @Override
    public CartSummaryVO getCartSummary(Long userId) {
        // 1. 先从 Redis 获取购物车列表计算
        List<CartCacheDTO> cacheList = cartCacheClient.getCartList(userId);

        if (!cacheList.isEmpty()) {
            return calculateSummaryFromCache(cacheList);
        }

        // 2. Redis 没有，从数据库获取
        CartSummaryVO summary = cartMapper.getCartSummary(userId);

        // 处理 null 值
        if (summary == null) {
            summary = new CartSummaryVO();
            summary.setSelectedCount(0);
            summary.setTotalQuantity(0);
            summary.setTotalAmount(BigDecimal.ZERO);
        } else {
            if (summary.getTotalQuantity() == null) {
                summary.setTotalQuantity(0);
            }
            if (summary.getTotalAmount() == null) {
                summary.setTotalAmount(BigDecimal.ZERO);
            }
        }

        log.info("用户{}购物车统计: 选中{}种商品, 共{}件, 总金额{}",
                userId, summary.getSelectedCount(), summary.getTotalQuantity(), summary.getTotalAmount());

        return summary;
    }

    /**
     * 获取购物车结算信息
     */
    @Override
    public CartSettlementVO getCartSettlement(Long userId, List<Long> productIds) {
        // 1. 参数校验
        if (productIds == null || productIds.isEmpty()) {
            throw new BusinessException("请选择要结算的商品");
        }

        // 2. 查询购物车商品（根据商品ID列表）
        List<Cart> cartList = cartMapper.selectByProductIds(userId, productIds);
        if (cartList == null || cartList.isEmpty()) {
            throw new BusinessException("购物车商品不存在");
        }

        // 3. 检查是否所有商品都找到了
        if (cartList.size() != productIds.size()) {
            throw new BusinessException("部分商品不在购物车中");
        }

        // 4. 查询默认地址
        Address defaultAddress = addressMapper.findDefaultByUserId(userId);

        // 5. 按卖家分组
        Map<Long, List<Cart>> sellerCartMap = cartList.stream()
                .collect(Collectors.groupingBy(Cart::getSellerId));

        // 6. 构建返回数据
        CartSettlementVO settlementVO = new CartSettlementVO();
        settlementVO.setDefaultAddress(defaultAddress);

        List<CartSettlementVO.SellerCartGroup> sellerGroups = new ArrayList<>();
        BigDecimal totalAmount = BigDecimal.ZERO;

        for (Map.Entry<Long, List<Cart>> entry : sellerCartMap.entrySet()) {
            CartSettlementVO.SellerCartGroup group = new CartSettlementVO.SellerCartGroup();
            group.setSellerId(entry.getKey());

            List<CartVO> cartVOList = new ArrayList<>();
            BigDecimal sellerSubtotal = BigDecimal.ZERO;

            for (Cart cart : entry.getValue()) {
                // 查询商品信息（获取最新价格和库存）
                Fruit fruit = fruitMapper.findById(cart.getProductId());
                if (fruit == null) {
                    throw new BusinessException("商品不存在：" + cart.getFruitName());
                }

                // 检查库存
                if (fruit.getStock() < cart.getQuantity()) {
                    throw new BusinessException("商品库存不足：" + cart.getFruitName()
                            + "（当前库存：" + fruit.getStock() + "）");
                }

                CartVO cartVO = buildCartVO(cart, fruit);
                cartVOList.add(cartVO);

                sellerSubtotal = sellerSubtotal.add(cartVO.getSubtotal());
                totalAmount = totalAmount.add(cartVO.getSubtotal());

                group.setSellerName(cart.getSellerName());
            }

            group.setItems(cartVOList);
            group.setSubtotal(sellerSubtotal);
            sellerGroups.add(group);
        }

        settlementVO.setSellerGroups(sellerGroups);
        settlementVO.setTotalAmount(totalAmount);
        settlementVO.setShippingFee(BigDecimal.ZERO);
        settlementVO.setDiscountAmount(BigDecimal.ZERO);
        settlementVO.setPayAmount(totalAmount);

        log.info("用户{}获取结算信息，商品数：{}，总金额：{}", userId, cartList.size(), totalAmount);

        return settlementVO;
    }

    // ==================== 购物车实现类私有方法 ====================

    /**
     * 构建购物车缓存 DTO
     */
    private CartCacheDTO buildCartCacheDTO(Long cartId, Long userId, Long productId,
                                           Fruit fruit, String sellerName, Integer quantity, Integer selected) {
        CartCacheDTO cacheDTO = new CartCacheDTO();
        cacheDTO.setId(cartId);
        cacheDTO.setUserId(userId);
        cacheDTO.setProductId(productId);
        cacheDTO.setFruitName(fruit.getName());
        cacheDTO.setFruitImage(fruit.getMainImage());
        cacheDTO.setSellerId(fruit.getSellerId());
        cacheDTO.setSellerName(sellerName);
        cacheDTO.setPrice(fruit.getPrice());
        cacheDTO.setQuantity(quantity);
        cacheDTO.setSelected(selected);
        return cacheDTO;
    }

    /**
     * 构建购物车 VO
     */
    private CartVO buildCartVO(Cart cart, Fruit fruit) {
        CartVO cartVO = new CartVO();
        cartVO.setId(cart.getId());
        cartVO.setProductId(cart.getProductId());
        cartVO.setFruitName(cart.getFruitName());
        cartVO.setFruitImage(cart.getFruitImage());
        cartVO.setSellerId(cart.getSellerId());
        cartVO.setShopName(cart.getSellerName());
        cartVO.setPrice(cart.getPrice());
        cartVO.setQuantity(cart.getQuantity());
        cartVO.setStock(fruit.getStock());
        cartVO.setSelected(cart.getSelected());
        cartVO.setSubtotal(cart.getPrice().multiply(new BigDecimal(cart.getQuantity())));
        return cartVO;
    }

    /**
     * CartCacheDTO 列表转 CartVO 列表
     */
    private List<CartVO> convertCacheToVOList(List<CartCacheDTO> cacheList) {
        List<CartVO> voList = new ArrayList<>();
        for (CartCacheDTO cache : cacheList) {
            CartVO vo = new CartVO();
            vo.setId(cache.getId());
            vo.setProductId(cache.getProductId());
            vo.setFruitName(cache.getFruitName());
            vo.setFruitImage(cache.getFruitImage());
            vo.setSellerId(cache.getSellerId());
            vo.setShopName(cache.getSellerName());
            vo.setPrice(cache.getPrice());
            vo.setQuantity(cache.getQuantity());
            vo.setSelected(cache.getSelected());
            vo.setSubtotal(cache.getPrice().multiply(new BigDecimal(cache.getQuantity())));

            // 查询最新库存（保证实时性）
            Fruit fruit = fruitMapper.findById(cache.getProductId());
            vo.setStock(fruit != null ? fruit.getStock() : 0);

            voList.add(vo);
        }
        return voList;
    }

    /**
     * CartVO 转 CartCacheDTO（用于回填缓存）
     */
    private CartCacheDTO convertVOToCache(CartVO vo, Long userId) {
        CartCacheDTO cacheDTO = new CartCacheDTO();
        cacheDTO.setId(vo.getId());
        cacheDTO.setUserId(userId);
        cacheDTO.setProductId(vo.getProductId());
        cacheDTO.setFruitName(vo.getFruitName());
        cacheDTO.setFruitImage(vo.getFruitImage());
        cacheDTO.setSellerId(vo.getSellerId());
        cacheDTO.setSellerName(vo.getShopName());
        cacheDTO.setPrice(vo.getPrice());
        cacheDTO.setQuantity(vo.getQuantity());
        cacheDTO.setSelected(vo.getSelected());
        return cacheDTO;
    }

    /**
     * 从缓存数据计算购物车统计
     */
    private CartSummaryVO calculateSummaryFromCache(List<CartCacheDTO> cacheList) {
        CartSummaryVO summary = new CartSummaryVO();
        int selectedCount = 0;
        int totalQuantity = 0;
        BigDecimal totalAmount = BigDecimal.ZERO;

        for (CartCacheDTO cache : cacheList) {
            if (cache.getSelected() != null && cache.getSelected() == 1) {
                selectedCount++;
                totalQuantity += cache.getQuantity();
                BigDecimal subtotal = cache.getPrice().multiply(new BigDecimal(cache.getQuantity()));
                totalAmount = totalAmount.add(subtotal);
            }
        }

        summary.setSelectedCount(selectedCount);
        summary.setTotalQuantity(totalQuantity);
        summary.setTotalAmount(totalAmount);

        return summary;
    }
}