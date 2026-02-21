-- =====================================================
-- 城市热门路线模块 - 数据库补丁
-- 创建时间: 2025-12-19
-- 说明: 用于存储从Dify获取的城市热门路线数据
-- =====================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for city_hot_routes
-- 城市热门路线表：存储每个城市的热门旅游路线
-- ----------------------------
DROP TABLE IF EXISTS `city_hot_routes`;
CREATE TABLE `city_hot_routes` (
    `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '城市名称',
    `province` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '省份名称',
    `trip_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '路线标题，如"北京4日经典文化游"',
    `total_days` int NOT NULL COMMENT '旅游总天数',
    `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '路线摘要/亮点描述',
    `highlights` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '路线亮点',
    `total_budget` decimal(10, 2) NULL DEFAULT NULL COMMENT '总预算',
    `budget_breakdown` json NULL COMMENT '预算明细（JSON格式：transportation, accommodation, tickets, food, other）',
    `days_data` json NOT NULL COMMENT '每日行程数据（JSON数组）',
    `cover_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '封面图片URL',
    `batch_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '批次ID（用于标识同一次更新的数据，格式：YYYYMMDD）',
    `is_current` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否为当前有效路线：1-是，0-否（历史数据）',
    `source` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'dify' COMMENT '数据来源：dify, manual等',
    `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`) USING BTREE,
    INDEX `idx_city` (`city` ASC) USING BTREE COMMENT '城市索引',
    INDEX `idx_province` (`province` ASC) USING BTREE COMMENT '省份索引',
    INDEX `idx_batch_id` (`batch_id` ASC) USING BTREE COMMENT '批次索引',
    INDEX `idx_is_current` (`is_current` ASC) USING BTREE COMMENT '当前有效索引',
    INDEX `idx_city_current` (`city` ASC, `is_current` ASC) USING BTREE COMMENT '城市+当前有效复合索引',
    INDEX `idx_created_at` (`created_at` ASC) USING BTREE COMMENT '创建时间索引'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '城市热门路线表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for city_hot_routes_config
-- 城市热门路线配置表：存储需要获取热门路线的城市列表
-- ----------------------------
DROP TABLE IF EXISTS `city_hot_routes_config`;
CREATE TABLE `city_hot_routes_config` (
    `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '城市名称',
    `province` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '省份名称',
    `priority` int NOT NULL DEFAULT 100 COMMENT '优先级（数字越小越优先）',
    `is_enabled` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否启用：1-启用，0-禁用',
    `last_fetch_time` datetime NULL DEFAULT NULL COMMENT '最后一次获取时间',
    `last_fetch_status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '最后一次获取状态：success, failed, pending',
    `fetch_count` int NOT NULL DEFAULT 0 COMMENT '累计获取次数',
    `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`) USING BTREE,
    UNIQUE INDEX `uk_city` (`city` ASC) USING BTREE COMMENT '城市唯一索引',
    INDEX `idx_is_enabled` (`is_enabled` ASC) USING BTREE,
    INDEX `idx_priority` (`priority` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '城市热门路线配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for city_hot_routes_fetch_log
-- 城市热门路线获取日志表：记录每次从Dify获取数据的日志
-- ----------------------------
DROP TABLE IF EXISTS `city_hot_routes_fetch_log`;
CREATE TABLE `city_hot_routes_fetch_log` (
    `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `batch_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '批次ID',
    `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '城市名称',
    `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '状态：success, failed, timeout',
    `routes_count` int NULL DEFAULT 0 COMMENT '获取到的路线数量',
    `error_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '错误信息（如果失败）',
    `request_time` datetime NOT NULL COMMENT '请求时间',
    `response_time` datetime NULL DEFAULT NULL COMMENT '响应时间',
    `duration_ms` bigint NULL DEFAULT NULL COMMENT '耗时（毫秒）',
    `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`) USING BTREE,
    INDEX `idx_batch_id` (`batch_id` ASC) USING BTREE,
    INDEX `idx_city` (`city` ASC) USING BTREE,
    INDEX `idx_status` (`status` ASC) USING BTREE,
    INDEX `idx_created_at` (`created_at` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '城市热门路线获取日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- 初始化热门城市配置数据
-- 包含全国主要旅游城市
-- ----------------------------
INSERT INTO `city_hot_routes_config` (`city`, `province`, `priority`, `is_enabled`) VALUES
-- 一线旅游城市（优先级最高）
('北京', '北京市', 1, 1),
('上海', '上海市', 2, 1),
('广州', '广东省', 3, 1),
('深圳', '广东省', 4, 1),
('杭州', '浙江省', 5, 1),
('成都', '四川省', 6, 1),
('重庆', '重庆市', 7, 1),
('西安', '陕西省', 8, 1),
('南京', '江苏省', 9, 1),
('苏州', '江苏省', 10, 1),

-- 热门旅游城市
('三亚', '海南省', 11, 1),
('厦门', '福建省', 12, 1),
('桂林', '广西壮族自治区', 13, 1),
('丽江', '云南省', 14, 1),
('大理', '云南省', 15, 1),
('昆明', '云南省', 16, 1),
('青岛', '山东省', 17, 1),
('武汉', '湖北省', 18, 1),
('长沙', '湖南省', 19, 1),
('天津', '天津市', 20, 1),

-- 特色旅游城市
('拉萨', '西藏自治区', 21, 1),
('哈尔滨', '黑龙江省', 22, 1),
('洛阳', '河南省', 23, 1),
('张家界', '湖南省', 24, 1),
('黄山', '安徽省', 25, 1),
('九寨沟', '四川省', 26, 1),
('香格里拉', '云南省', 27, 1),
('敦煌', '甘肃省', 28, 1),
('西宁', '青海省', 29, 1),
('乌鲁木齐', '新疆维吾尔自治区', 30, 1),

-- 其他省会及重要城市
('沈阳', '辽宁省', 31, 1),
('大连', '辽宁省', 32, 1),
('长春', '吉林省', 33, 1),
('济南', '山东省', 34, 1),
('郑州', '河南省', 35, 1),
('合肥', '安徽省', 36, 1),
('福州', '福建省', 37, 1),
('南昌', '江西省', 38, 1),
('南宁', '广西壮族自治区', 39, 1),
('海口', '海南省', 40, 1),
('贵阳', '贵州省', 41, 1),
('兰州', '甘肃省', 42, 1),
('银川', '宁夏回族自治区', 43, 1),
('呼和浩特', '内蒙古自治区', 44, 1),
('太原', '山西省', 45, 1),
('石家庄', '河北省', 46, 1),

-- 特色小城市
('珠海', '广东省', 50, 1),
('无锡', '江苏省', 51, 1),
('扬州', '江苏省', 52, 1),
('泉州', '福建省', 53, 1),
('宁波', '浙江省', 54, 1),
('温州', '浙江省', 55, 1),
('绍兴', '浙江省', 56, 1),
('乐山', '四川省', 57, 1),
('北海', '广西壮族自治区', 58, 1),
('威海', '山东省', 59, 1),
('烟台', '山东省', 60, 1);

SET FOREIGN_KEY_CHECKS = 1;

-- =====================================================
-- 补丁执行完成
-- =====================================================
