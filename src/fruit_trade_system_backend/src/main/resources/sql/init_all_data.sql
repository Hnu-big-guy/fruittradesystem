-- 水果交易智能管理系统 - 完整初始化脚本
-- 创建数据库
CREATE DATABASE IF NOT EXISTS fruit_trade_system DEFAULT CHARACTER SET utf8mb4;
USE fruit_trade_system;

-- 清空已存在的数据（按照外键依赖关系的逆序）
-- 注意：以下操作仅用于初始化数据库，会删除所有表中的数据
SET FOREIGN_KEY_CHECKS = 0;
-- 使用TRUNCATE代替DELETE更高效且安全（在初始化场景下）
TRUNCATE TABLE tb_notification;
TRUNCATE TABLE tb_review;
TRUNCATE TABLE tb_favorite;
TRUNCATE TABLE tb_cart;
TRUNCATE TABLE tb_order_item;
TRUNCATE TABLE tb_order;
TRUNCATE TABLE tb_address;
TRUNCATE TABLE tb_fruit;
TRUNCATE TABLE tb_category;
TRUNCATE TABLE tb_user;
TRUNCATE TABLE tb_admin;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. 用户表（无外键依赖，优先创建）
CREATE TABLE IF NOT EXISTS tb_user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL COMMENT '用户名',
    email VARCHAR(100) UNIQUE NOT NULL COMMENT '邮箱',
    password VARCHAR(255) NOT NULL COMMENT '密码',
    phone VARCHAR(20) COMMENT '手机号',
    avatar VARCHAR(255) COMMENT '头像URL',
    pay_code VARCHAR(255) COMMENT '收款码',
    status TINYINT DEFAULT 1 COMMENT '状态(1:启用, 0:禁用)',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 插入用户数据
INSERT INTO tb_user (name, email, password, phone, avatar, pay_code, status, created_at, updated_at) VALUES
('张三', 'zhangsan@fruits.com', 'user123', '13912345678', '/avatars/zhangsan.jpg', '/paycodes/zhangsan_qr.png', 1, NOW(), NOW()),
('李四', 'lisi@fruits.com', 'user123', '13912345679', '/avatars/lisi.jpg', '/paycodes/lisi_qr.png', 1, NOW(), NOW()),
('王五', 'wangwu@fruits.com', 'user123', '13912345680', '/avatars/wangwu.jpg', '/paycodes/wangwu_qr.png', 1, NOW(), NOW()),
('赵六', 'zhaoliu@fruits.com', 'user123', '13912345681', '/avatars/zhaoliu.jpg', '/paycodes/zhaoliu_qr.png', 1, NOW(), NOW()),
('钱七', 'qianqi@fruits.com', 'user123', '13912345682', '/avatars/qianqi.jpg', '/paycodes/qianqi_qr.png', 1, NOW(), NOW()),
('孙八', 'sunba@fruits.com', 'user123', '13912345683', '/avatars/sunba.jpg', '/paycodes/sunba_qr.png', 1, NOW(), NOW()),
('周九', 'zhoujiu@fruits.com', 'user123', '13912345684', '/avatars/zhoujiu.jpg', '/paycodes/zhoujiu_qr.png', 1, NOW(), NOW()),
('吴十', 'wushi@fruits.com', 'user123', '13912345685', '/avatars/wushi.jpg', '/paycodes/wushi_qr.png', 0, NOW(), NOW()), -- 禁用用户
('郑十一', 'zhengshiyi@fruits.com', 'user123', '13912345686', '/avatars/zhengshiyi.jpg', '/paycodes/zhengshiyi_qr.png', 1, NOW(), NOW()),
('王十二', 'wangshier@fruits.com', 'user123', '13912345687', '/avatars/wangshier.jpg', '/paycodes/wangshier_qr.png', 1, NOW(), NOW());

-- 2. 管理员表（无外键依赖）
CREATE TABLE IF NOT EXISTS tb_admin (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    real_name VARCHAR(50),
    role ENUM('super_admin', 'admin') DEFAULT 'admin',
    status TINYINT DEFAULT 1,
    last_login_time DATETIME,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='管理员表';

-- 插入管理员数据
INSERT INTO tb_admin (username, password, email, phone, real_name, role, status, created_at, updated_at) VALUES
('superadmin', '123456', 'superadmin@fruits.com', '13800138000', '张超级', 'super_admin', 1, NOW(), NOW()),
('admin', 'admin123', 'admin@fruits.com', '13800138001', '李管理员', 'admin', 1, NOW(), NOW()),
('fruitmaster', 'fruit888', 'master@fruits.com', '13800138002', '王果神', 'super_admin', 1, NOW(), NOW()),
('manager1', 'mgr111', 'manager1@fruits.com', '13900139001', '赵经理', 'admin', 1, NOW(), NOW()),
('manager2', 'mgr222', 'manager2@fruits.com', '13900139002', '钱助理', 'admin', 1, NOW(), NOW()),
('operator1', 'opr111', 'operator1@fruits.com', '13900139003', '孙操作员', 'admin', 0, NOW(), NOW()); -- 禁用状态

-- 3. 分类表（自引用外键，需要特殊处理）
DROP TABLE IF EXISTS tb_category;
CREATE TABLE tb_category (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL COMMENT '分类名称',
    parent_id INT DEFAULT NULL COMMENT '父级分类ID',
    sort_order INT DEFAULT 0 COMMENT '排序',
    icon VARCHAR(100) COMMENT '分类图标',
    status TINYINT DEFAULT 1 COMMENT '状态',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) COMMENT='水果分类表';

-- 插入分类数据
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

-- 添加外键约束
ALTER TABLE tb_category ADD CONSTRAINT fk_category_parent FOREIGN KEY (parent_id) REFERENCES tb_category(id);

-- 4. 水果商品表（依赖用户表）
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

-- 插入水果数据
INSERT INTO tb_fruit (seller_id, name, category, price, unit, stock_quantity, description, origin_place, freshness_level, images, status, view_count, like_count) VALUES
(1, '海南芒果', '热带水果', 15.80, '斤', 100.50, '新鲜海南芒果，香甜多汁，富含维生素C', '海南三亚', '新鲜', '["/images/mango1.jpg","/images/mango2.jpg"]', '上架', 156, 42),
(2, '烟台苹果', '温带水果', 8.50, '斤', 200.00, '红富士苹果，脆甜可口，天然种植', '山东烟台', '新鲜', '["/images/apple1.jpg","/images/apple2.jpg"]', '上架', 234, 56),
(3, '赣南脐橙', '柑橘类', 12.00, '斤', 150.00, '赣南脐橙，果肉饱满，甜度适中', '江西赣州', '较新鲜', '["/images/orange1.jpg","/images/orange2.jpg"]', '上架', 189, 38),
(1, '海南椰子', '热带水果', 9.90, '个', 80.00, '新鲜椰子，汁多味美，清凉解渴', '海南海口', '新鲜', '["/images/coconut1.jpg","/images/coconut2.jpg"]', '上架', 145, 32),
(2, '泰国山竹', '进口水果', 35.00, '斤', 50.00, '泰国进口山竹，果肉雪白，酸甜可口', '泰国清迈', '新鲜', '["/images/mangosteen1.jpg","/images/mangosteen2.jpg"]', '上架', 98, 24),
(3, '新疆香梨', '温带水果', 18.00, '斤', 120.00, '新疆特产香梨，酥脆多汁，香气浓郁', '新疆库尔勒', '较新鲜', '["/images/pear1.jpg","/images/pear2.jpg"]', '上架', 167, 45),
(4, '草莓', '浆果类', 25.00, '盒', 60.00, '新鲜草莓，个大饱满，甜中带酸', '本地种植', '新鲜', '["/images/strawberry1.jpg","/images/strawberry2.jpg"]', '上架', 210, 67),
(5, '蓝莓', '浆果类', 80.00, '盒', 30.00, '优质蓝莓，富含花青素，营养丰富', '东北种植', '新鲜', '["/images/blueberry1.jpg","/images/blueberry2.jpg"]', '上架', 123, 31),
(1, '香蕉', '热带水果', 6.50, '斤', 300.00, '广西香蕉，香甜软糯，自然成熟', '广西南宁', '一般', '["/images/banana1.jpg","/images/banana2.jpg"]', '上架', 289, 78),
(2, '车厘子', '进口水果', 120.00, '斤', 20.00, '智利进口车厘子，个大肉厚，甜度高', '智利', '新鲜', '["/images/cherry1.jpg","/images/cherry2.jpg"]', '售罄', 345, 120);

-- 5. 用户地址表（依赖用户表）
CREATE TABLE IF NOT EXISTS tb_address (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL COMMENT '用户ID',
    consignee VARCHAR(50) NOT NULL COMMENT '收货人',
    phone VARCHAR(20) NOT NULL COMMENT '手机号',
    province VARCHAR(50) NOT NULL COMMENT '省',
    city VARCHAR(50) NOT NULL COMMENT '市',
    district VARCHAR(50) NOT NULL COMMENT '区',
    detail_address VARCHAR(200) NOT NULL COMMENT '详细地址',
    is_default TINYINT DEFAULT 0 COMMENT '是否默认地址',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES tb_user(id)
) COMMENT='用户地址表';

-- 插入地址数据
INSERT INTO tb_address (user_id, consignee, phone, province, city, district, detail_address, is_default) VALUES
(1, '张三', '13912345678', '湖南省', '长沙市', '岳麓区', '湖南大学信息科学与工程学院', 1),
(2, '李四', '13912345679', '湖南省', '长沙市', '岳麓区', '湖南大学机械与运载工程学院', 1),
(1, '张三', '13912345678', '北京市', '北京市', '海淀区', '清华大学计算机科学与技术系', 0),
(3, '王五', '13912345680', '广东省', '广州市', '天河区', '华南理工大学大学城校区', 1),
(4, '赵六', '13912345681', '浙江省', '杭州市', '西湖区', '浙江大学紫金港校区', 1);

-- 6. 订单表（依赖用户表）
CREATE TABLE IF NOT EXISTS tb_order (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_no VARCHAR(50) UNIQUE NOT NULL COMMENT '订单编号',
    buyer_id INT NOT NULL COMMENT '买家ID',
    seller_id INT NOT NULL COMMENT '卖家ID',
    total_amount DECIMAL(10,2) NOT NULL COMMENT '订单总金额',
    actual_amount DECIMAL(10,2) NOT NULL COMMENT '实付金额',
    order_status ENUM('待付款','待发货','待收货','已完成','已取消','退款中') DEFAULT '待付款',
    payment_status ENUM('未支付','已支付','支付失败','已退款') DEFAULT '未支付',
    payment_time DATETIME COMMENT '支付时间',
    delivery_time DATETIME COMMENT '发货时间',
    receive_time DATETIME COMMENT '收货时间',
    cancel_time DATETIME COMMENT '取消时间',
    cancel_reason VARCHAR(200) COMMENT '取消原因',
    buyer_notes VARCHAR(200) COMMENT '买家备注',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (buyer_id) REFERENCES tb_user(id),
    FOREIGN KEY (seller_id) REFERENCES tb_user(id)
) COMMENT='订单表';

-- 插入订单数据
INSERT INTO tb_order (order_no, buyer_id, seller_id, total_amount, actual_amount, order_status, payment_status, payment_time, delivery_time, receive_time, cancel_reason, buyer_notes) VALUES
('ORD2024102500001', 1, 2, 170.00, 165.00, '已完成', '已支付', '2024-10-25 10:30:00', '2024-10-25 14:00:00', '2024-10-26 16:00:00', NULL, '请尽快发货'),
('ORD2024102500002', 2, 1, 158.00, 158.00, '待收货', '已支付', '2024-10-25 11:00:00', '2024-10-25 15:30:00', NULL, NULL, NULL),
('ORD2024102500003', 3, 2, 120.00, 110.00, '待发货', '已支付', '2024-10-25 12:00:00', NULL, NULL, NULL, '包装好一些'),
('ORD2024102500004', 4, 3, 240.00, 240.00, '待付款', '未支付', NULL, NULL, NULL, NULL, NULL),
('ORD2024102500005', 1, 5, 80.00, 80.00, '已取消', '未支付', NULL, NULL, NULL, '不想要了', '商品不新鲜'),
('ORD2024102500006', 2, 4, 50.00, 45.00, '已完成', '已支付', '2024-10-24 09:00:00', '2024-10-24 13:00:00', '2024-10-25 10:00:00', NULL, NULL);

-- 7. 订单商品表（依赖订单表和水果表）
CREATE TABLE IF NOT EXISTS tb_order_item (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL COMMENT '订单ID',
    fruit_id INT NOT NULL COMMENT '水果ID',
    fruit_name VARCHAR(100) NOT NULL COMMENT '水果名称(快照)',
    fruit_price DECIMAL(10,2) NOT NULL COMMENT '单价(快照)',
    quantity DECIMAL(8,2) NOT NULL COMMENT '购买数量',
    subtotal DECIMAL(10,2) NOT NULL COMMENT '小计金额',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES tb_order(id),
    FOREIGN KEY (fruit_id) REFERENCES tb_fruit(id)
) COMMENT='订单商品明细表';

-- 插入订单商品数据
INSERT INTO tb_order_item (order_id, fruit_id, fruit_name, fruit_price, quantity, subtotal) VALUES
(1, 2, '烟台苹果', 8.50, 20.00, 170.00),
(2, 1, '海南芒果', 15.80, 10.00, 158.00),
(3, 3, '赣南脐橙', 12.00, 10.00, 120.00),
(4, 5, '泰国山竹', 35.00, 6.86, 240.00),
(5, 8, '蓝莓', 80.00, 1.00, 80.00),
(6, 4, '海南椰子', 9.90, 5.00, 49.50);

-- 8. 购物车表（依赖用户表和水果表）
CREATE TABLE IF NOT EXISTS tb_cart (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL COMMENT '用户ID',
    fruit_id INT NOT NULL COMMENT '水果ID',
    quantity DECIMAL(8,2) NOT NULL COMMENT '数量',
    selected TINYINT DEFAULT 1 COMMENT '是否选中(1:是,0:否)',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES tb_user(id),
    FOREIGN KEY (fruit_id) REFERENCES tb_fruit(id),
    UNIQUE KEY uk_user_fruit (user_id, fruit_id)
) COMMENT='购物车表';

-- 插入购物车数据
INSERT INTO tb_cart (user_id, fruit_id, quantity, selected) VALUES
(1, 1, 5.00, 1),
(1, 3, 3.00, 1),
(2, 2, 10.00, 1),
(2, 4, 2.00, 0),
(3, 5, 1.00, 1),
(4, 6, 8.00, 1),
(5, 7, 2.00, 1);

-- 9. 收藏表（依赖用户表和水果表）
CREATE TABLE IF NOT EXISTS tb_favorite (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL COMMENT '用户ID',
    fruit_id INT NOT NULL COMMENT '水果ID',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES tb_user(id),
    FOREIGN KEY (fruit_id) REFERENCES tb_fruit(id),
    UNIQUE KEY uk_user_fruit (user_id, fruit_id)
) COMMENT='收藏表';

-- 插入收藏数据
INSERT INTO tb_favorite (user_id, fruit_id) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 4),
(4, 5),
(5, 6),
(1, 7),
(2, 8);

-- 10. 评价表（依赖订单表、用户表和水果表）
CREATE TABLE IF NOT EXISTS tb_review (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL COMMENT '订单ID',
    user_id INT NOT NULL COMMENT '评价用户ID',
    fruit_id INT NOT NULL COMMENT '水果ID',
    seller_id INT NOT NULL COMMENT '卖家ID',
    rating TINYINT NOT NULL COMMENT '评分(1-5星)',
    content TEXT COMMENT '评价内容',
    images JSON COMMENT '评价图片JSON数组',
    is_anonymous TINYINT DEFAULT 0 COMMENT '是否匿名',
    reply_content TEXT COMMENT '卖家回复',
    reply_time DATETIME COMMENT '回复时间',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES tb_order(id),
    FOREIGN KEY (user_id) REFERENCES tb_user(id),
    FOREIGN KEY (fruit_id) REFERENCES tb_fruit(id),
    FOREIGN KEY (seller_id) REFERENCES tb_user(id)
) COMMENT='商品评价表';

-- 插入评价数据
INSERT INTO tb_review (order_id, user_id, fruit_id, seller_id, rating, content, images, is_anonymous, reply_content, reply_time) VALUES
(1, 1, 2, 2, 5, '苹果非常新鲜，脆甜可口，物流也很快，非常满意！', '["/review/apple1.jpg","/review/apple2.jpg"]', 0, '感谢您的好评，我们会继续努力提供更好的商品和服务！', '2024-10-26 18:00:00'),
(6, 2, 4, 4, 4, '椰子很不错，汁水清甜，就是外壳有点老了。', '["/review/coconut1.jpg"]', 0, '感谢您的评价，我们会注意挑选更新鲜的椰子！', '2024-10-25 11:00:00');

-- 11. 通知表
CREATE TABLE IF NOT EXISTS tb_notification (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL COMMENT '接收用户ID',
    title VARCHAR(100) NOT NULL COMMENT '通知标题',
    content TEXT NOT NULL COMMENT '通知内容',
    type ENUM('订单','系统','活动','安全') DEFAULT '系统' COMMENT '通知类型',
    is_read TINYINT DEFAULT 0 COMMENT '是否已读',
    related_id INT COMMENT '关联ID(如订单ID)',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES tb_user(id)
) COMMENT='消息通知表';

-- 插入通知数据
INSERT INTO tb_notification (user_id, title, content, type, is_read) VALUES
(1, '订单发货通知', '您的订单 ORD2024102500002 已发货，请耐心等待！', '订单', 0),
(2, '订单签收通知', '您的订单 ORD2024102500006 已签收，感谢您的购买！', '订单', 1),
(3, '新消息通知', '卖家已回复您的咨询，请前往查看。', '活动', 0),
(1, '系统通知', '平台将于今晚23:00-次日凌晨2:00进行维护，请提前做好准备。', '系统', 0);

-- 初始化完成提示
SELECT '数据库初始化完成！' AS message;
SELECT 
    (SELECT COUNT(*) FROM tb_user) AS user_count,
    (SELECT COUNT(*) FROM tb_admin) AS admin_count,
    (SELECT COUNT(*) FROM tb_fruit) AS fruit_count,
    (SELECT COUNT(*) FROM tb_order) AS order_count;