-- 创建数据库
CREATE DATABASE IF NOT EXISTS fruit_trade_system DEFAULT CHARACTER SET utf8mb4;

USE fruit_trade_system;

-- 创建用户表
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
-- 插入活跃用户
INSERT INTO tb_user (name, email, password, phone, avatar, pay_code, status, created_at, updated_at) VALUES
                                                                                                         ('张三', 'zhangsan@fruits.com', 'user123', '13912345678', '/avatars/zhangsan.jpg', '/paycodes/zhangsan_qr.png', 1, NOW(), NOW()),
                                                                                                         ('李四', 'lisi@fruits.com', 'user123', '13912345679', '/avatars/lisi.jpg', '/paycodes/lisi_qr.png', 1, NOW(), NOW()),
                                                                                                         ('王五', 'wangwu@fruits.com', 'user123', '13912345680', '/avatars/wangwu.jpg', '/paycodes/wangwu_qr.png', 1, NOW(), NOW()),
                                                                                                         ('赵六', 'zhaoliu@fruits.com', 'user123', '13912345681', '/avatars/zhaoliu.jpg', '/paycodes/zhaoliu_qr.png', 1, NOW(), NOW()),
                                                                                                         ('钱七', 'qianqi@fruits.com', 'user123', '13912345682', '/avatars/qianqi.jpg', '/paycodes/qianqi_qr.png', 1, NOW(), NOW());

-- 插入更多测试用户
INSERT INTO tb_user (name, email, password, phone, avatar, pay_code, status, created_at, updated_at) VALUES
                                                                                                         ('孙八', 'sunba@fruits.com', 'user123', '13912345683', '/avatars/sunba.jpg', '/paycodes/sunba_qr.png', 1, NOW(), NOW()),
                                                                                                         ('周九', 'zhoujiu@fruits.com', 'user123', '13912345684', '/avatars/zhoujiu.jpg', '/paycodes/zhoujiu_qr.png', 1, NOW(), NOW()),
                                                                                                         ('吴十', 'wushi@fruits.com', 'user123', '13912345685', '/avatars/wushi.jpg', '/paycodes/wushi_qr.png', 0, NOW(), NOW()), -- 禁用用户
                                                                                                         ('郑十一', 'zhengshiyi@fruits.com', 'user123', '13912345686', '/avatars/zhengshiyi.jpg', '/paycodes/zhengshiyi_qr.png', 1, NOW(), NOW()),
                                                                                                         ('王十二', 'wangshier@fruits.com', 'user123', '13912345687', '/avatars/wangshier.jpg', '/paycodes/wangshier_qr.png', 1, NOW(), NOW());