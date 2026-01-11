USE fruit_trade_system;

CREATE TABLE IF NOT EXISTS tb_fruit (
                                        id INT PRIMARY KEY AUTO_INCREMENT,
                                        seller_id INT NOT NULL COMMENT '卖家ID',
                                        name VARCHAR(100) NOT NULL COMMENT '水果名称',
                                        category VARCHAR(50) COMMENT '分类(如:热带水果、浆果类、柑橘类等)',
                                        price DECIMAL(10,2) NOT NULL COMMENT '价格(元/斤)',
                                        unit VARCHAR(20) DEFAULT '斤' COMMENT '单位(斤、个、箱等)',
                                        stock_quantity DECIMAL(8,2) NOT NULL COMMENT '库存数量',
                                        description TEXT COMMENT '商品描述',
                                        origin_place VARCHAR(100) COMMENT '产地',
                                        freshness_level ENUM('新鲜','较新鲜','一般') DEFAULT '新鲜' COMMENT '新鲜度',
                                        images JSON COMMENT '商品图片JSON数组',
                                        status ENUM('上架','下架','售罄') DEFAULT '上架' COMMENT '商品状态',
                                        view_count INT DEFAULT 0 COMMENT '浏览量',
                                        like_count INT DEFAULT 0 COMMENT '收藏数',
                                        created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                                        updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                        FOREIGN KEY (seller_id) REFERENCES tb_user(id)
) COMMENT='水果商品表';