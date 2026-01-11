USE fruit_trade_system;

-- 先删除表（如果存在）
DROP TABLE IF EXISTS tb_category;

-- 重新创建表（暂时不加外键约束）
CREATE TABLE tb_category (
                             id INT PRIMARY KEY AUTO_INCREMENT,
                             name VARCHAR(50) NOT NULL COMMENT '分类名称',
                             parent_id INT DEFAULT NULL COMMENT '父级分类ID',
                             sort_order INT DEFAULT 0 COMMENT '排序',
                             icon VARCHAR(100) COMMENT '分类图标',
                             status TINYINT DEFAULT 1 COMMENT '状态',
                             created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) COMMENT='水果分类表';

-- 插入初始数据（一次性插入，避免外键约束问题）
INSERT INTO tb_category (id, name, parent_id, sort_order, status) VALUES
                                                                      (1, '水果', NULL, 1, 1),
                                                                      (2, '蔬菜', NULL, 2, 1),
                                                                      (3, '干果', NULL, 3, 1),
                                                                      (4, '热带水果', 1, 1, 1),
                                                                      (5, '温带水果', 1, 2, 1),
                                                                      (6, '进口水果', 1, 3, 1),
                                                                      (7, '叶菜类', 2, 1, 1),
                                                                      (8, '根茎类', 2, 2, 1),
                                                                      (9, '坚果类', 3, 1, 1);

-- 等数据插入完成后，再添加外键约束（可选）
ALTER TABLE tb_category
    ADD CONSTRAINT fk_category_parent
        FOREIGN KEY (parent_id) REFERENCES tb_category(id)
            ON DELETE SET NULL ON UPDATE CASCADE;