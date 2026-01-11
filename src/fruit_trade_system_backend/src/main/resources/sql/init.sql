-- 水果交易系统数据库建表语句
-- 创建数据库
CREATE DATABASE IF NOT EXISTS fruit_trading_sys CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE fruit_trading_sys;

-- 1. 用户收货地址表
CREATE TABLE tb_addresses (
                              id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
                              user_id BIGINT UNSIGNED NOT NULL COMMENT '用户ID',
                              receiver_name VARCHAR(50) NOT NULL COMMENT '收货人姓名',
                              receiver_phone VARCHAR(11) NOT NULL COMMENT '收货人手机号',
                              province VARCHAR(20) NOT NULL COMMENT '省份',
                              city VARCHAR(20) NOT NULL COMMENT '城市',
                              district VARCHAR(20) NOT NULL COMMENT '区县',
                              detail_address VARCHAR(200) NOT NULL COMMENT '详细地址',
                              is_default TINYINT UNSIGNED DEFAULT 0 COMMENT '是否默认地址：0-否，1-是',
                              tag VARCHAR(20) COMMENT '地址标签：家、公司、学校等',
                              created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                              updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                              deleted_at DATETIME COMMENT '软删除时间',
                              PRIMARY KEY (id),
                              INDEX idx_user_id (user_id),
                              INDEX idx_is_default (is_default)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户收货地址表';

-- 2. 管理员角色表
CREATE TABLE tb_admin_roles (
                                id INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
                                role_name VARCHAR(50) NOT NULL COMMENT '角色名称',
                                role_code VARCHAR(30) NOT NULL COMMENT '角色编码',
                                description VARCHAR(200) COMMENT '角色描述',
                                permissions TEXT COMMENT '权限列表',
                                menu_permissions TEXT COMMENT '菜单权限',
                                status TINYINT UNSIGNED DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
                                sort_order INT UNSIGNED DEFAULT 0 COMMENT '排序顺序',
                                created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                PRIMARY KEY (id),
                                UNIQUE KEY uk_role_code (role_code),
                                UNIQUE KEY uk_role_name (role_name),
                                INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='管理员角色表';

-- 3. 管理员用户表
CREATE TABLE tb_admin_users (
                                id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户ID',
                                username VARCHAR(30) NOT NULL COMMENT '用户名',
                                password VARCHAR(255) NOT NULL COMMENT '密码',
                                real_name VARCHAR(50) COMMENT '真实姓名',
                                phone VARCHAR(11) COMMENT '手机号',
                                email VARCHAR(100) COMMENT '邮箱',
                                avatar VARCHAR(500) COMMENT '头像',
                                role_id INT UNSIGNED NOT NULL COMMENT '角色ID',
                                department VARCHAR(50) COMMENT '部门',
                                position VARCHAR(50) COMMENT '职位',
                                status TINYINT UNSIGNED DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
                                created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                PRIMARY KEY (id),
                                UNIQUE KEY uk_username (username),
                                UNIQUE KEY uk_phone (phone),
                                UNIQUE KEY uk_email (email),
                                INDEX idx_role_id (role_id),
                                INDEX idx_status (status),
                                INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='管理员用户表';

-- 4. 售后服务表
CREATE TABLE tb_after_sale (
                               id BIGINT NOT NULL AUTO_INCREMENT COMMENT '服务单ID',
                               service_no VARCHAR(50) NOT NULL COMMENT '服务单号',
                               order_id BIGINT UNSIGNED NOT NULL COMMENT '订单ID',
                               customer_id BIGINT UNSIGNED NOT NULL COMMENT '客户ID',
                               seller_id BIGINT UNSIGNED NOT NULL COMMENT '商家ID',
                               service_type ENUM('refund','return','exchange') NOT NULL COMMENT '服务类型',
                               reason VARCHAR(500) NOT NULL COMMENT '申请原因',
                               process_reason VARCHAR(500) COMMENT '处理意见',
                               images JSON COMMENT '凭证图片',
                               refund_amount DECIMAL(10,2) COMMENT '退款金额',
                               status ENUM('pending','approved','rejected','completed') DEFAULT 'pending' COMMENT '状态',
                               apply_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '申请时间',
                               order_time DATETIME COMMENT '下单时间',
                               process_time DATETIME COMMENT '处理时间',
                               created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                               updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                               PRIMARY KEY (id),
                               UNIQUE KEY uk_service_no (service_no),
                               INDEX idx_order_id (order_id),
                               INDEX idx_customer_id (customer_id),
                               INDEX idx_seller_id (seller_id),
                               INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='售后服务表';

-- 5. AI对话会话表
CREATE TABLE tb_ai_conversations (
                                     id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '会话ID',
                                     user_id BIGINT UNSIGNED NOT NULL COMMENT '用户ID',
                                     session_id VARCHAR(64) NOT NULL COMMENT '会话标识',
                                     title VARCHAR(200) COMMENT '会话标题',
                                     first_question TEXT COMMENT '首次问题',
                                     message_count INT UNSIGNED DEFAULT 0 COMMENT '消息数量',
                                     status TINYINT UNSIGNED DEFAULT 1 COMMENT '状态：1-活跃，0-关闭',
                                     created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                     updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                     PRIMARY KEY (id),
                                     INDEX idx_user_id (user_id),
                                     INDEX idx_session_id (session_id),
                                     INDEX idx_status (status),
                                     INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI对话会话表';

-- 6. AI知识库表
CREATE TABLE tb_ai_knowledge_base (
                                      id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '知识ID',
                                      category VARCHAR(50) NOT NULL COMMENT '问题分类',
                                      question VARCHAR(500) NOT NULL COMMENT '问题',
                                      answer TEXT NOT NULL COMMENT '答案',
                                      keywords VARCHAR(500) COMMENT '关键词',
                                      related_questions TEXT COMMENT '相关问题',
                                      nutrition_info TEXT COMMENT '营养信息',
                                      season_info VARCHAR(100) COMMENT '季节信息',
                                      source VARCHAR(200) COMMENT '信息来源',
                                      confidence_score DECIMAL(3,2) DEFAULT 0.95 COMMENT '置信度',
                                      usage_count INT UNSIGNED DEFAULT 0 COMMENT '使用次数',
                                      helpful_count INT UNSIGNED DEFAULT 0 COMMENT '有帮助次数',
                                      rating DECIMAL(3,2) DEFAULT 5.00 COMMENT '评分',
                                      status TINYINT UNSIGNED DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
                                      created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                      updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                      PRIMARY KEY (id),
                                      INDEX idx_category (category),
                                      INDEX idx_question (question),
                                      INDEX idx_usage_count (usage_count),
                                      INDEX idx_rating (rating),
                                      INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI知识库表';

-- 7. AI消息记录表
CREATE TABLE tb_ai_messages (
                                id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '消息ID',
                                conversation_id BIGINT UNSIGNED NOT NULL COMMENT '会话ID',
                                message_type TINYINT UNSIGNED NOT NULL COMMENT '消息类型',
                                content TEXT NOT NULL COMMENT '消息内容',
                                images TEXT COMMENT '图片信息',
                                tokens_used INT UNSIGNED COMMENT '使用tokens',
                                response_time INT UNSIGNED COMMENT '响应时间',
                                model_used VARCHAR(50) COMMENT '使用模型',
                                is_helpful TINYINT UNSIGNED COMMENT '是否有帮助',
                                created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                PRIMARY KEY (id),
                                INDEX idx_conversation_id (conversation_id),
                                INDEX idx_message_type (message_type),
                                INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI消息记录表';

-- 8. 购物车表
CREATE TABLE tb_cart (
                         id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '购物车ID',
                         user_id BIGINT UNSIGNED NOT NULL COMMENT '用户ID',
                         product_id BIGINT UNSIGNED NOT NULL COMMENT '商品ID',
                         quantity INT UNSIGNED NOT NULL DEFAULT 1 COMMENT '数量',
                         fruit_name VARCHAR(100) NOT NULL COMMENT '水果名称',
                         fruit_image VARCHAR(500) COMMENT '水果图片',
                         seller_id BIGINT UNSIGNED NOT NULL COMMENT '商家ID',
                         seller_name VARCHAR(50) COMMENT '商家名称',
                         price DECIMAL(10,2) NOT NULL COMMENT '单价',
                         selected TINYINT UNSIGNED DEFAULT 1 COMMENT '是否选中：1-选中，0-未选中',
                         created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                         updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                         PRIMARY KEY (id),
                         INDEX idx_user_id (user_id),
                         INDEX idx_product_id (product_id),
                         INDEX idx_seller_id (seller_id),
                         INDEX idx_selected (selected)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='购物车表';

-- 9. 分类表
CREATE TABLE tb_category (
                             id INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '分类ID',
                             parent_id INT UNSIGNED DEFAULT 0 COMMENT '父级ID',
                             name VARCHAR(50) NOT NULL COMMENT '分类名称',
                             code VARCHAR(30) NOT NULL COMMENT '分类编码',
                             level TINYINT UNSIGNED NOT NULL COMMENT '层级',
                             sort_order INT UNSIGNED DEFAULT 0 COMMENT '排序顺序',
                             icon VARCHAR(500) COMMENT '图标',
                             image VARCHAR(500) COMMENT '图片',
                             description TEXT COMMENT '描述',
                             is_show TINYINT UNSIGNED DEFAULT 1 COMMENT '是否显示：1-显示，0-隐藏',
                             created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                             updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                             PRIMARY KEY (id),
                             UNIQUE KEY uk_name (name),
                             UNIQUE KEY uk_code (code),
                             INDEX idx_parent_id (parent_id),
                             INDEX idx_level (level),
                             INDEX idx_sort_order (sort_order),
                             INDEX idx_is_show (is_show)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='分类表';

-- 10. 优惠券表
CREATE TABLE tb_coupon (
                           id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '优惠券ID',
                           coupon_no VARCHAR(32) NOT NULL COMMENT '优惠券编号',
                           name VARCHAR(100) NOT NULL COMMENT '优惠券名称',
                           type TINYINT UNSIGNED NOT NULL COMMENT '优惠券类型',
                           discount_amount DECIMAL(8,2) COMMENT '优惠金额',
                           discount_percent DECIMAL(5,2) COMMENT '折扣比例',
                           min_amount DECIMAL(8,2) DEFAULT 0.00 COMMENT '最低消费金额',
                           max_discount_amount DECIMAL(8,2) COMMENT '最大优惠金额',
                           total_count INT UNSIGNED NOT NULL COMMENT '发行总量',
                           used_count INT UNSIGNED DEFAULT 0 COMMENT '已使用数量',
                           received_count INT UNSIGNED DEFAULT 0 COMMENT '已领取数量',
                           per_limit INT UNSIGNED DEFAULT 1 COMMENT '每人限领数量',
                           start_time DATETIME NOT NULL COMMENT '开始时间',
                           end_time DATETIME NOT NULL COMMENT '结束时间',
                           use_scope TINYINT UNSIGNED DEFAULT 1 COMMENT '使用范围',
                           scope_info TEXT COMMENT '范围信息',
                           description TEXT COMMENT '优惠券描述',
                           status TINYINT UNSIGNED DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
                           created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                           updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                           PRIMARY KEY (id),
                           UNIQUE KEY uk_coupon_no (coupon_no),
                           INDEX idx_type (type),
                           INDEX idx_start_time (start_time),
                           INDEX idx_end_time (end_time),
                           INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='优惠券表';

-- 11. 积分记录表
CREATE TABLE tb_credit_logs (
                                id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '记录ID',
                                user_id BIGINT UNSIGNED NOT NULL COMMENT '用户ID',
                                credit_change INT NOT NULL COMMENT '积分变动',
                                type TINYINT UNSIGNED NOT NULL COMMENT '变动类型',
                                description VARCHAR(200) NOT NULL COMMENT '变动描述',
                                related_order_no VARCHAR(32) COMMENT '关联订单号',
                                created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                PRIMARY KEY (id),
                                INDEX idx_user_id (user_id),
                                INDEX idx_type (type),
                                INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='积分记录表';

-- 12. 每日知识表
CREATE TABLE tb_daily_knowledge (
                                    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '内容ID',
                                    title VARCHAR(200) NOT NULL COMMENT '标题',
                                    content TEXT NOT NULL COMMENT '内容',
                                    summary VARCHAR(500) COMMENT '摘要',
                                    category VARCHAR(50) NOT NULL COMMENT '分类',
                                    tags VARCHAR(200) COMMENT '标签',
                                    fruit_names VARCHAR(200) COMMENT '关联水果',
                                    images TEXT COMMENT '图片',
                                    video_url VARCHAR(500) COMMENT '视频链接',
                                    author VARCHAR(50) COMMENT '作者',
                                    source VARCHAR(200) COMMENT '来源',
                                    publish_date DATE COMMENT '发布日期',
                                    views INT UNSIGNED DEFAULT 0 COMMENT '浏览量',
                                    likes INT UNSIGNED DEFAULT 0 COMMENT '点赞数',
                                    shares INT UNSIGNED DEFAULT 0 COMMENT '分享数',
                                    favorites INT UNSIGNED DEFAULT 0 COMMENT '收藏数',
                                    comments INT UNSIGNED DEFAULT 0 COMMENT '评论数',
                                    is_featured TINYINT UNSIGNED DEFAULT 0 COMMENT '是否推荐：0-否，1-是',
                                    is_published TINYINT UNSIGNED DEFAULT 1 COMMENT '发布状态：1-已发布，0-未发布',
                                    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                    PRIMARY KEY (id),
                                    INDEX idx_title (title),
                                    INDEX idx_category (category),
                                    INDEX idx_publish_date (publish_date),
                                    INDEX idx_views (views),
                                    INDEX idx_likes (likes),
                                    INDEX idx_is_featured (is_featured),
                                    INDEX idx_is_published (is_published)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='每日知识表';

-- 13. 收藏表
CREATE TABLE tb_favorite (
                             id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '收藏ID',
                             user_id BIGINT UNSIGNED NOT NULL COMMENT '用户ID',
                             fruit_id BIGINT UNSIGNED NOT NULL COMMENT '水果ID',
                             created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                             PRIMARY KEY (id),
                             UNIQUE KEY uk_user_fruit (user_id, fruit_id),
                             INDEX idx_user_id (user_id),
                             INDEX idx_fruit_id (fruit_id),
                             INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='收藏表';

-- 14. 关注表
CREATE TABLE tb_follow (
                           id BIGINT NOT NULL AUTO_INCREMENT COMMENT '会话ID',
                           customer_id BIGINT UNSIGNED NOT NULL COMMENT '客户ID',
                           seller_id BIGINT UNSIGNED NOT NULL COMMENT '商家ID',
                           create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                           PRIMARY KEY (id),
                           INDEX idx_customer_id (customer_id),
                           INDEX idx_seller_id (seller_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='关注表';

-- 15. 水果商品表
CREATE TABLE tb_fruit (
                          id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '商品ID',
                          product_no VARCHAR(32) NOT NULL COMMENT '商品编号',
                          name VARCHAR(200) NOT NULL COMMENT '商品名称',
                          subtitle VARCHAR(500) COMMENT '商品副标题',
                          type VARCHAR(255) COMMENT '商品类型',
                          quality VARCHAR(255) COMMENT '品质等级',
                          seller_id BIGINT UNSIGNED NOT NULL COMMENT '商家ID',
                          main_image VARCHAR(500) NOT NULL COMMENT '主图',
                          sub_images TEXT COMMENT '子图',
                          detail LONGTEXT COMMENT '商品详情',
                          price DECIMAL(10,2) NOT NULL COMMENT '销售价格',
                          original_price DECIMAL(10,2) COMMENT '原价',
                          stock INT UNSIGNED DEFAULT 0 COMMENT '库存数量',
                          stock_warning INT UNSIGNED DEFAULT 10 COMMENT '库存预警',
                          unit VARCHAR(20) DEFAULT '个' COMMENT '商品单位',
                          weight DECIMAL(8,2) COMMENT '重量',
                          specification VARCHAR(200) COMMENT '规格',
                          shelf_life INT COMMENT '保质期',
                          production_date DATE COMMENT '生产日期',
                          origin_place VARCHAR(100) COMMENT '产地',
                          nutrition_info TEXT COMMENT '营养信息',
                          storage_method VARCHAR(500) COMMENT '存储方法',
                          shipping_info VARCHAR(500) COMMENT '配送信息',
                          after_sale_service VARCHAR(500) COMMENT '售后服务',
                          rating DECIMAL(3,2) DEFAULT 5.00 COMMENT '评分',
                          review_count INT UNSIGNED DEFAULT 0 COMMENT '评价数量',
                          sale_count INT UNSIGNED DEFAULT 0 COMMENT '销量',
                          view_count INT UNSIGNED DEFAULT 0 COMMENT '浏览量',
                          collect_count INT UNSIGNED DEFAULT 0 COMMENT '收藏量',
                          status TINYINT UNSIGNED DEFAULT 1 COMMENT '状态：1-上架，0-下架',
                          is_new TINYINT UNSIGNED DEFAULT 0 COMMENT '是否新品：0-否，1-是',
                          is_hot TINYINT UNSIGNED DEFAULT 0 COMMENT '是否热销：0-否，1-是',
                          is_recommend TINYINT UNSIGNED DEFAULT 0 COMMENT '是否推荐：0-否，1-是',
                          sort_order INT UNSIGNED DEFAULT 0 COMMENT '排序',
                          seo_title VARCHAR(200) COMMENT 'SEO标题',
                          seo_keywords VARCHAR(500) COMMENT 'SEO关键词',
                          seo_description TEXT COMMENT 'SEO描述',
                          created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                          updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                          deleted_at DATETIME COMMENT '删除时间',
                          PRIMARY KEY (id),
                          UNIQUE KEY uk_product_no (product_no),
                          INDEX idx_name (name),
                          INDEX idx_type (type),
                          INDEX idx_seller_id (seller_id),
                          INDEX idx_price (price),
                          INDEX idx_rating (rating),
                          INDEX idx_sale_count (sale_count),
                          INDEX idx_status (status),
                          INDEX idx_is_new (is_new),
                          INDEX idx_is_hot (is_hot),
                          INDEX idx_is_recommend (is_recommend),
                          INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='水果商品表';

-- 16. 订单表
CREATE TABLE tb_order (
                          id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '订单ID',
                          order_no VARCHAR(32) NOT NULL COMMENT '订单编号',
                          customer_id BIGINT UNSIGNED NOT NULL COMMENT '客户ID',
                          seller_id BIGINT UNSIGNED NOT NULL COMMENT '商家ID',
                          total_amount DECIMAL(10,2) NOT NULL COMMENT '订单总金额',
                          pay_amount DECIMAL(10,2) NOT NULL COMMENT '实付金额',
                          discount_amount DECIMAL(10,2) DEFAULT 0.00 COMMENT '优惠金额',
                          shipping_fee DECIMAL(6,2) DEFAULT 0.00 COMMENT '运费',
                          coupon_id BIGINT UNSIGNED COMMENT '优惠券ID',
                          coupon_discount_amount DECIMAL(6,2) DEFAULT 0.00 COMMENT '优惠券折扣金额',
                          receiver_name VARCHAR(50) NOT NULL COMMENT '收货人姓名',
                          receiver_phone VARCHAR(11) NOT NULL COMMENT '收货人手机号',
                          receiver_address VARCHAR(500) NOT NULL COMMENT '收货地址',
                          buyer_message VARCHAR(200) COMMENT '买家留言',
                          order_status TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT '订单状态',
                          pay_status TINYINT UNSIGNED DEFAULT 0 COMMENT '支付状态',
                          pay_way TINYINT UNSIGNED COMMENT '支付方式',
                          pay_time DATETIME COMMENT '支付时间',
                          pay_transaction_no VARCHAR(64) COMMENT '支付交易号',
                          delivery_time DATETIME COMMENT '发货时间',
                          receive_time DATETIME COMMENT '收货时间',
                          comment_time DATETIME COMMENT '评价时间',
                          auto_receive_time DATETIME COMMENT '自动收货时间',
                          cancel_time DATETIME COMMENT '取消时间',
                          cancel_reason VARCHAR(200) COMMENT '取消原因',
                          delivery_company VARCHAR(50) COMMENT '物流公司',
                          delivery_no VARCHAR(50) COMMENT '物流单号',
                          created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                          updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                          seller_name VARCHAR(20) COMMENT '商家名称',
                          PRIMARY KEY (id),
                          UNIQUE KEY uk_order_no (order_no),
                          INDEX idx_customer_id (customer_id),
                          INDEX idx_seller_id (seller_id),
                          INDEX idx_order_status (order_status),
                          INDEX idx_pay_status (pay_status),
                          INDEX idx_pay_time (pay_time),
                          INDEX idx_delivery_no (delivery_no),
                          INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- 17. 订单商品表
CREATE TABLE tb_order_items (
                                id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '订单商品ID',
                                order_id BIGINT UNSIGNED NOT NULL COMMENT '订单ID',
                                product_id BIGINT UNSIGNED NOT NULL COMMENT '商品ID',
                                product_name VARCHAR(200) NOT NULL COMMENT '商品名称',
                                product_image VARCHAR(500) NOT NULL COMMENT '商品图片',
                                price DECIMAL(10,2) NOT NULL COMMENT '商品单价',
                                quantity INT UNSIGNED NOT NULL COMMENT '购买数量',
                                subtotal DECIMAL(10,2) NOT NULL COMMENT '小计金额',
                                review_status TINYINT UNSIGNED DEFAULT 0 COMMENT '评价状态',
                                after_sale_status TINYINT UNSIGNED DEFAULT 0 COMMENT '售后状态',
                                created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                PRIMARY KEY (id),
                                INDEX idx_order_id (order_id),
                                INDEX idx_product_id (product_id),
                                INDEX idx_review_status (review_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单商品表';

-- 18. 订单状态记录表
CREATE TABLE tb_order_status_logs (
                                      id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '记录ID',
                                      order_id BIGINT UNSIGNED NOT NULL COMMENT '订单ID',
                                      from_status TINYINT UNSIGNED NOT NULL COMMENT '原状态',
                                      to_status TINYINT UNSIGNED NOT NULL COMMENT '新状态',
                                      remark VARCHAR(200) COMMENT '备注说明',
                                      operator_type TINYINT UNSIGNED NOT NULL COMMENT '操作者类型',
                                      operator_id BIGINT UNSIGNED COMMENT '操作者ID',
                                      created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                      PRIMARY KEY (id),
                                      INDEX idx_order_id (order_id),
                                      INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单状态记录表';

-- 19. 支付记录表
CREATE TABLE tb_payment_records (
                                    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '支付记录ID',
                                    order_id BIGINT UNSIGNED NOT NULL COMMENT '订单ID',
                                    payment_no VARCHAR(32) NOT NULL COMMENT '支付流水号',
                                    pay_way TINYINT UNSIGNED NOT NULL COMMENT '支付方式',
                                    amount DECIMAL(10,2) NOT NULL COMMENT '支付金额',
                                    status TINYINT UNSIGNED DEFAULT 1 COMMENT '支付状态',
                                    third_party_transaction_no VARCHAR(64) COMMENT '第三方交易号',
                                    payment_time DATETIME COMMENT '支付时间',
                                    refund_amount DECIMAL(10,2) DEFAULT 0.00 COMMENT '退款金额',
                                    refund_time DATETIME COMMENT '退款时间',
                                    refund_reason VARCHAR(200) COMMENT '退款原因',
                                    expire_time DATETIME COMMENT '支付过期时间',
                                    notify_data TEXT COMMENT '通知数据',
                                    order_no VARCHAR(32) COMMENT '订单编号',
                                    user_id BIGINT UNSIGNED COMMENT '用户ID',
                                    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                    PRIMARY KEY (id),
                                    UNIQUE KEY uk_order_id (order_id),
                                    UNIQUE KEY uk_payment_no (payment_no),
                                    INDEX idx_status (status),
                                    INDEX idx_payment_time (payment_time),
                                    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='支付记录表';

-- 20. 商品统计表
CREATE TABLE tb_product_statistics (
                                       id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '统计ID',
                                       product_id BIGINT UNSIGNED NOT NULL COMMENT '商品ID',
                                       stat_date DATE NOT NULL COMMENT '统计日期',
                                       views INT UNSIGNED DEFAULT 0 COMMENT '浏览量',
                                       sales INT UNSIGNED DEFAULT 0 COMMENT '销量',
                                       sales_amount DECIMAL(10,2) DEFAULT 0.00 COMMENT '销售金额',
                                       collects INT UNSIGNED DEFAULT 0 COMMENT '收藏量',
                                       carts INT UNSIGNED DEFAULT 0 COMMENT '加购量',
                                       reviews INT UNSIGNED DEFAULT 0 COMMENT '评价数',
                                       avg_rating DECIMAL(3,2) DEFAULT 0.00 COMMENT '平均评分',
                                       created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                       updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                       PRIMARY KEY (id),
                                       UNIQUE KEY uk_product_date (product_id, stat_date),
                                       INDEX idx_product_id (product_id),
                                       INDEX idx_stat_date (stat_date),
                                       INDEX idx_sales (sales),
                                       INDEX idx_sales_amount (sales_amount),
                                       INDEX idx_avg_rating (avg_rating)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品统计表';

-- 21. 商品评价表
CREATE TABLE tb_review (
                           id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '评价ID',
                           product_id BIGINT UNSIGNED NOT NULL COMMENT '商品ID',
                           user_id BIGINT UNSIGNED NOT NULL COMMENT '用户ID',
                           order_id BIGINT UNSIGNED NOT NULL COMMENT '订单ID',
                           rating TINYINT UNSIGNED NOT NULL COMMENT '评分等级',
                           content TEXT NOT NULL COMMENT '评价内容',
                           images TEXT COMMENT '评价图片',
                           is_anonymous TINYINT UNSIGNED DEFAULT 0 COMMENT '是否匿名',
                           is_show TINYINT UNSIGNED DEFAULT 1 COMMENT '是否显示',
                           reply_content TEXT COMMENT '回复内容',
                           reply_time DATETIME COMMENT '回复时间',
                           reply_admin_id BIGINT UNSIGNED COMMENT '回复管理员ID',
                           helpful_count INT UNSIGNED DEFAULT 0 COMMENT '有用数',
                           unhelpful_count INT UNSIGNED DEFAULT 0 COMMENT '无用数',
                           created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                           updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                           PRIMARY KEY (id),
                           UNIQUE KEY uk_order_product (order_id, product_id),
                           INDEX idx_product_id (product_id),
                           INDEX idx_user_id (user_id),
                           INDEX idx_order_id (order_id),
                           INDEX idx_rating (rating),
                           INDEX idx_is_show (is_show),
                           INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品评价表';

-- 22. 系统配置表
CREATE TABLE tb_system_configs (
                                   id INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '配置ID',
                                   config_key VARCHAR(100) NOT NULL COMMENT '配置键',
                                   config_value TEXT COMMENT '配置值',
                                   config_type VARCHAR(20) DEFAULT 'string' COMMENT '配置类型',
                                   config_group VARCHAR(50) DEFAULT 'default' COMMENT '配置分组',
                                   description VARCHAR(500) COMMENT '配置描述',
                                   is_system TINYINT UNSIGNED DEFAULT 0 COMMENT '是否系统配置',
                                   sort_order INT UNSIGNED DEFAULT 0 COMMENT '排序顺序',
                                   created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                   updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                   PRIMARY KEY (id),
                                   UNIQUE KEY uk_config_key (config_key),
                                   INDEX idx_config_group (config_group)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统配置表';

-- 23. 系统日志表
CREATE TABLE tb_system_logs (
                                id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '日志ID',
                                user_type TINYINT UNSIGNED NOT NULL COMMENT '用户类型',
                                user_id BIGINT UNSIGNED NOT NULL COMMENT '用户ID',
                                user_name VARCHAR(50) COMMENT '用户名称',
                                operation_module VARCHAR(50) NOT NULL COMMENT '操作模块',
                                operation_type VARCHAR(50) NOT NULL COMMENT '操作类型',
                                operation_desc VARCHAR(200) COMMENT '操作描述',
                                request_method VARCHAR(10) COMMENT '请求方法',
                                request_url VARCHAR(500) COMMENT '请求URL',
                                request_params TEXT COMMENT '请求参数',
                                request_ip VARCHAR(45) COMMENT '请求IP',
                                user_agent VARCHAR(500) COMMENT '用户代理',
                                response_code INT COMMENT '响应码',
                                response_msg VARCHAR(500) COMMENT '响应消息',
                                execution_time INT COMMENT '执行时间',
                                created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                PRIMARY KEY (id),
                                INDEX idx_user_type (user_type),
                                INDEX idx_user_id (user_id),
                                INDEX idx_operation_module (operation_module),
                                INDEX idx_request_ip (request_ip),
                                INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统日志表';

-- 24. 任务工单表
CREATE TABLE tb_todo (
                         id BIGINT NOT NULL AUTO_INCREMENT COMMENT '工单ID',
                         title VARCHAR(200) NOT NULL COMMENT '工单标题',
                         content TEXT COMMENT '工单内容',
                         type ENUM('order','after_sale','user_issue','system','other') NOT NULL COMMENT '工单类型',
                         priority ENUM('low','normal','high','urgent') DEFAULT 'normal' COMMENT '优先级',
                         related_type VARCHAR(50) COMMENT '关联类型',
                         related_id BIGINT COMMENT '关联ID',
                         status ENUM('pending','processing','completed','cancelled') DEFAULT 'pending' COMMENT '工单状态',
                         assignee_id BIGINT UNSIGNED COMMENT '负责人ID',
                         created_by BIGINT UNSIGNED COMMENT '创建人ID',
                         deadline DATETIME COMMENT '截止时间',
                         completed_at DATETIME COMMENT '完成时间',
                         created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                         updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                         PRIMARY KEY (id),
                         INDEX idx_type (type),
                         INDEX idx_status (status),
                         INDEX idx_assignee_id (assignee_id),
                         INDEX idx_created_by (created_by)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='任务工单表';

-- 25. 用户表
CREATE TABLE tb_user (
                         id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户ID',
                         username VARCHAR(30) NOT NULL COMMENT '用户名',
                         phone VARCHAR(11) NOT NULL COMMENT '手机号',
                         email VARCHAR(100) COMMENT '邮箱',
                         password VARCHAR(255) NOT NULL COMMENT '密码',
                         avatar VARCHAR(500) COMMENT '头像',
                         user_no VARCHAR(32) NOT NULL COMMENT '用户编号',
                         slogan VARCHAR(200) COMMENT '个性签名',
                         gender TINYINT UNSIGNED DEFAULT 0 COMMENT '性别',
                         birthday DATE COMMENT '生日',
                         status TINYINT UNSIGNED DEFAULT 1 COMMENT '状态',
                         last_login_time DATETIME COMMENT '最后登录时间',
                         user_level TINYINT UNSIGNED DEFAULT 1 COMMENT '用户等级',
                         credit INT UNSIGNED DEFAULT 0 COMMENT '积分',
                         balance DECIMAL(10,2) DEFAULT 0.00 COMMENT '余额',
                         created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                         updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                         deleted_at DATETIME COMMENT '删除时间',
                         shop_name VARCHAR(20) COMMENT '店铺名称',
                         PRIMARY KEY (id),
                         UNIQUE KEY uk_username (username),
                         UNIQUE KEY uk_phone (phone),
                         UNIQUE KEY uk_email (email),
                         UNIQUE KEY uk_user_no (user_no),
                         INDEX idx_status (status),
                         INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 26. 用户行为记录表
CREATE TABLE tb_user_behavior_logs (
                                       id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '记录ID',
                                       user_id BIGINT UNSIGNED NOT NULL COMMENT '用户ID',
                                       behavior_type VARCHAR(50) NOT NULL COMMENT '行为类型',
                                       target_type VARCHAR(50) NOT NULL COMMENT '目标类型',
                                       target_id BIGINT UNSIGNED NOT NULL COMMENT '目标ID',
                                       target_info TEXT COMMENT '目标信息',
                                       session_id VARCHAR(64) COMMENT '会话ID',
                                       ip_address VARCHAR(45) COMMENT 'IP地址',
                                       user_agent VARCHAR(500) COMMENT '用户代理',
                                       referer VARCHAR(500) COMMENT '来源页面',
                                       device_type VARCHAR(20) COMMENT '设备类型',
                                       os VARCHAR(50) COMMENT '操作系统',
                                       browser VARCHAR(50) COMMENT '浏览器',
                                       created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                       PRIMARY KEY (id),
                                       INDEX idx_user_id (user_id),
                                       INDEX idx_behavior_type (behavior_type),
                                       INDEX idx_target_type (target_type),
                                       INDEX idx_target_id (target_id),
                                       INDEX idx_session_id (session_id),
                                       INDEX idx_device_type (device_type),
                                       INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户行为记录表';

-- 27. 用户优惠券表
CREATE TABLE tb_user_coupons (
                                 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '记录ID',
                                 user_id BIGINT UNSIGNED NOT NULL COMMENT '用户ID',
                                 coupon_id BIGINT UNSIGNED NOT NULL COMMENT '优惠券ID',
                                 coupon_no VARCHAR(100) NOT NULL COMMENT '优惠券号码',
                                 status TINYINT UNSIGNED DEFAULT 1 COMMENT '使用状态',
                                 used_time DATETIME COMMENT '使用时间',
                                 used_order_id BIGINT UNSIGNED COMMENT '使用订单ID',
                                 received_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '领取时间',
                                 expire_time DATETIME NOT NULL COMMENT '过期时间',
                                 PRIMARY KEY (id),
                                 UNIQUE KEY uk_coupon_no (coupon_no),
                                 INDEX idx_user_id (user_id),
                                 INDEX idx_coupon_id (coupon_id),
                                 INDEX idx_status (status),
                                 INDEX idx_expire_time (expire_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户优惠券表';

-- 创建外键约束（可选，根据实际需求启用）
/*
ALTER TABLE tb_addresses ADD CONSTRAINT fk_addresses_user_id FOREIGN KEY (user_id) REFERENCES tb_user(id);
ALTER TABLE tb_admin_users ADD CONSTRAINT fk_admin_users_role_id FOREIGN KEY (role_id) REFERENCES tb_admin_roles(id);
ALTER TABLE tb_after_sale ADD CONSTRAINT fk_after_sale_order_id FOREIGN KEY (order_id) REFERENCES tb_order(id);
ALTER TABLE tb_ai_conversations ADD CONSTRAINT fk_conversations_user_id FOREIGN KEY (user_id) REFERENCES tb_user(id);
ALTER TABLE tb_ai_messages ADD CONSTRAINT fk_messages_conversation_id FOREIGN KEY (conversation_id) REFERENCES tb_ai_conversations(id);
ALTER TABLE tb_cart ADD CONSTRAINT fk_cart_user_id FOREIGN KEY (user_id) REFERENCES tb_user(id);
ALTER TABLE tb_cart ADD CONSTRAINT fk_cart_product_id FOREIGN KEY (product_id) REFERENCES tb_fruit(id);
ALTER TABLE tb_credit_logs ADD CONSTRAINT fk_credit_logs_user_id FOREIGN KEY (user_id) REFERENCES tb_user(id);
ALTER TABLE tb_favorite ADD CONSTRAINT fk_favorite_user_id FOREIGN KEY (user_id) REFERENCES tb_user(id);
ALTER TABLE tb_favorite ADD CONSTRAINT fk_favorite_fruit_id FOREIGN KEY (fruit_id) REFERENCES tb_fruit(id);
ALTER TABLE tb_follow ADD CONSTRAINT fk_follow_customer_id FOREIGN KEY (customer_id) REFERENCES tb_user(id);
ALTER TABLE tb_follow ADD CONSTRAINT fk_follow_seller_id FOREIGN KEY (seller_id) REFERENCES tb_user(id);
ALTER TABLE tb_fruit ADD CONSTRAINT fk_fruit_seller_id FOREIGN KEY (seller_id) REFERENCES tb_user(id);
ALTER TABLE tb_order ADD CONSTRAINT fk_order_customer_id FOREIGN KEY (customer_id) REFERENCES tb_user(id);
ALTER TABLE tb_order ADD CONSTRAINT fk_order_seller_id FOREIGN KEY (seller_id) REFERENCES tb_user(id);
ALTER TABLE tb_order_items ADD CONSTRAINT fk_order_items_order_id FOREIGN KEY (order_id) REFERENCES tb_order(id);
ALTER TABLE tb_order_items ADD CONSTRAINT fk_order_items_product_id FOREIGN KEY (product_id) REFERENCES tb_fruit(id);
ALTER TABLE tb_order_status_logs ADD CONSTRAINT fk_status_logs_order_id FOREIGN KEY (order_id) REFERENCES tb_order(id);
ALTER TABLE tb_payment_records ADD CONSTRAINT fk_payment_order_id FOREIGN KEY (order_id) REFERENCES tb_order(id);
ALTER TABLE tb_payment_records ADD CONSTRAINT fk_payment_user_id FOREIGN KEY (user_id) REFERENCES tb_user(id);
ALTER TABLE tb_product_statistics ADD CONSTRAINT fk_statistics_product_id FOREIGN KEY (product_id) REFERENCES tb_fruit(id);
ALTER TABLE tb_review ADD CONSTRAINT fk_review_product_id FOREIGN KEY (product_id) REFERENCES tb_fruit(id);
ALTER TABLE tb_review ADD CONSTRAINT fk_review_user_id FOREIGN KEY (user_id) REFERENCES tb_user(id);
ALTER TABLE tb_review ADD CONSTRAINT fk_review_order_id FOREIGN KEY (order_id) REFERENCES tb_order(id);
ALTER TABLE tb_user_behavior_logs ADD CONSTRAINT fk_behavior_user_id FOREIGN KEY (user_id) REFERENCES tb_user(id);
ALTER TABLE tb_user_coupons ADD CONSTRAINT fk_user_coupons_user_id FOREIGN KEY (user_id) REFERENCES tb_user(id);
ALTER TABLE tb_user_coupons ADD CONSTRAINT fk_user_coupons_coupon_id FOREIGN KEY (coupon_id) REFERENCES tb_coupon(id);
ALTER TABLE tb_user_coupons ADD CONSTRAINT fk_user_coupons_order_id FOREIGN KEY (used_order_id) REFERENCES tb_order(id);
*/