/*
 Navicat Premium Data Transfer

 Source Server         : 159
 Source Server Type    : MySQL
 Source Server Version : 80041 (8.0.41)
 Source Host           : localhost:3306
 Source Schema         : gd_mcp

 Target Server Type    : MySQL
 Target Server Version : 80041 (8.0.41)
 File Encoding         : 65001

 Date: 19/12/2025 10:32:51
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for accommodations
-- ----------------------------
DROP TABLE IF EXISTS `accommodations`;
CREATE TABLE `accommodations`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `advantages` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `created_at` datetime(6) NULL DEFAULT NULL,
  `is_selected` bit(1) NULL DEFAULT NULL,
  `location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `price_per_night` decimal(10, 2) NOT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `travel_plan_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK7fv4o6ir66cjbdk459adu48a9`(`travel_plan_id` ASC) USING BTREE,
  CONSTRAINT `FK7fv4o6ir66cjbdk459adu48a9` FOREIGN KEY (`travel_plan_id`) REFERENCES `travel_plans` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 72 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for activities
-- ----------------------------
DROP TABLE IF EXISTS `activities`;
CREATE TABLE `activities`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '活动ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '活动标题',
  `subtitle` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '活动副标题',
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '活动详细描述',
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '活动摘要',
  `category` enum('travel','outdoor','cultural','sports','social','educational','entertainment','business') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'travel' COMMENT '活动类别',
  `type` enum('free','paid','membership','invitation') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'free' COMMENT '活动类型',
  `level` enum('beginner','intermediate','advanced','expert') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'beginner' COMMENT '难度等级',
  `start_time` datetime NOT NULL COMMENT '活动开始时间',
  `end_time` datetime NOT NULL COMMENT '活动结束时间',
  `registration_start` datetime NULL DEFAULT NULL COMMENT '报名开始时间',
  `registration_end` datetime NULL DEFAULT NULL COMMENT '报名结束时间',
  `duration_hours` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '活动时长(小时)',
  `location_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '地点名称',
  `address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '详细地址',
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '城市',
  `province` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '省份',
  `country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'China' COMMENT '国家',
  `latitude` decimal(10, 8) NULL DEFAULT NULL COMMENT '纬度',
  `longitude` decimal(11, 8) NULL DEFAULT NULL COMMENT '经度',
  `max_participants` int NULL DEFAULT 0 COMMENT '最大参与人数(0为不限制)',
  `min_participants` int NULL DEFAULT 1 COMMENT '最小参与人数',
  `current_participants` int NULL DEFAULT 1 COMMENT '当前参与人数',
  `age_min` int NULL DEFAULT 0 COMMENT '最小年龄限制',
  `age_max` int NULL DEFAULT 100 COMMENT '最大年龄限制',
  `price` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '活动价格',
  `original_price` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '原价',
  `currency` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'CNY' COMMENT '货币单位',
  `payment_required` tinyint(1) NULL DEFAULT 0 COMMENT '是否需要付费',
  `refund_policy` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '退款政策',
  `cover_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '封面图片URL',
  `images` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图片URL列表(逗号分隔,最多10张)',
  `videos` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '视频URL列表(逗号分隔,最多5个)',
  `video_thumbnails` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '视频缩略图URL列表(逗号分隔,与videos对应)',
  `image_count` tinyint UNSIGNED NULL DEFAULT 0 COMMENT '图片数量',
  `video_count` tinyint UNSIGNED NULL DEFAULT 0 COMMENT '视频数量',
  `organizer_id` bigint NOT NULL COMMENT '组织者用户ID',
  `organizer_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '组织者名称',
  `contact_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '联系电话',
  `contact_email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '联系邮箱',
  `contact_wechat` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '微信号',
  `status` enum('draft','published','ongoing','completed','cancelled','postponed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'draft' COMMENT '活动状态',
  `audit_status` enum('pending','approved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'pending' COMMENT '审核状态',
  `audit_reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '审核原因',
  `audit_time` datetime NULL DEFAULT NULL COMMENT '审核时间',
  `is_public` tinyint(1) NULL DEFAULT 1 COMMENT '是否公开',
  `auto_approve` tinyint(1) NULL DEFAULT 1 COMMENT '是否自动通过报名',
  `allow_waitlist` tinyint(1) NULL DEFAULT 1 COMMENT '是否允许候补',
  `is_featured` tinyint(1) NULL DEFAULT 0 COMMENT '是否精选',
  `is_hot` tinyint(1) NULL DEFAULT 0 COMMENT '是否热门',
  `is_recommended` tinyint(1) NULL DEFAULT 0 COMMENT '是否推荐',
  `view_count` int NULL DEFAULT 0 COMMENT '浏览次数',
  `like_count` int NULL DEFAULT 0 COMMENT '点赞数',
  `share_count` int NULL DEFAULT 0 COMMENT '分享数',
  `comment_count` int NULL DEFAULT 0 COMMENT '评论数',
  `rating` decimal(3, 2) NULL DEFAULT 0.00 COMMENT '评分(0-5)',
  `rating_count` int NULL DEFAULT 0 COMMENT '评分人数',
  `tags` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '标签(逗号分隔)',
  `requirements` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '参与要求',
  `equipment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '装备要求',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '注意事项',
  `custom_fields` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '自定义字段(JSON)',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `published_time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  `deleted_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  `group_chat_id` bigint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_organizer`(`organizer_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_category`(`category` ASC) USING BTREE,
  INDEX `idx_start_time`(`start_time` ASC) USING BTREE,
  INDEX `idx_city`(`city` ASC) USING BTREE,
  INDEX `idx_published_time`(`published_time` ASC) USING BTREE,
  INDEX `idx_location`(`latitude` ASC, `longitude` ASC) USING BTREE,
  INDEX `idx_media_count`(`image_count` ASC, `video_count` ASC) USING BTREE,
  FULLTEXT INDEX `idx_search`(`title`, `description`, `tags`)
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '活动主表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for activity_participants
-- ----------------------------
DROP TABLE IF EXISTS `activity_participants`;
CREATE TABLE `activity_participants`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `activity_id` bigint NOT NULL COMMENT '活动ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `status` enum('pending','approved','rejected','cancelled','attended','absent') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'pending' COMMENT '参与状态',
  `registration_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '报名时间',
  `approval_time` datetime NULL DEFAULT NULL COMMENT '审核时间',
  `payment_status` enum('unpaid','paid','refunded','partial_refund') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'unpaid' COMMENT '付款状态',
  `payment_amount` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '支付金额',
  `payment_time` datetime NULL DEFAULT NULL COMMENT '支付时间',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '备注',
  `emergency_contact` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '紧急联系人',
  `emergency_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '紧急联系电话',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_activity_user`(`activity_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_registration_time`(`registration_time` ASC) USING BTREE,
  CONSTRAINT `fk_participants_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_participants_user` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '活动参与者表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for activity_report
-- ----------------------------
DROP TABLE IF EXISTS `activity_report`;
CREATE TABLE `activity_report`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '举报记录ID',
  `activity_id` bigint NOT NULL COMMENT '被举报活动ID',
  `reporter_id` bigint NOT NULL COMMENT '举报用户ID',
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '举报理由',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'pending' COMMENT 'pending/processed/ignored',
  `handler_id` bigint NULL DEFAULT NULL COMMENT '处理人ID',
  `handle_result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '处理结果',
  `handle_time` datetime NULL DEFAULT NULL COMMENT '处理时间',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '举报时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_activity_report_activity`(`activity_id` ASC) USING BTREE,
  INDEX `fk_activity_report_user`(`reporter_id` ASC) USING BTREE,
  CONSTRAINT `fk_activity_report_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_activity_report_user` FOREIGN KEY (`reporter_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '活动举报表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for administrator_info
-- ----------------------------
DROP TABLE IF EXISTS `administrator_info`;
CREATE TABLE `administrator_info`  (
  `adminid` bigint NOT NULL AUTO_INCREMENT COMMENT '管理员ID',
  `admin_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '管理员用户名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '手机号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '密码（BCrypt加密）',
  `creation_date` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `last_login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `active_token` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '当前活跃的token',
  `token_created_at` datetime NULL DEFAULT NULL COMMENT 'token创建时间',
  `token_expires_at` datetime NULL DEFAULT NULL COMMENT 'token过期时间',
  PRIMARY KEY (`adminid`) USING BTREE,
  UNIQUE INDEX `UK_admin_name`(`admin_name` ASC) USING BTREE,
  UNIQUE INDEX `UK_phone`(`phone` ASC) USING BTREE,
  INDEX `idx_active_token`(`active_token`(255) ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '管理员信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for attraction_favorite
-- ----------------------------
DROP TABLE IF EXISTS `attraction_favorite`;
CREATE TABLE `attraction_favorite`  (
  `index` int NOT NULL AUTO_INCREMENT COMMENT '收藏记录ID',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '景点名称',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '景点类型（park，museum，landmark）',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '景点具体的地址',
  `lng` double NULL DEFAULT NULL COMMENT '景点经度',
  `lat` double NULL DEFAULT NULL COMMENT '景点纬度',
  `user_id` bigint NOT NULL COMMENT '用户ID（外键，关联user_info表主键）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '收藏时间，默认当前时间',
  `total_attraction` int NULL DEFAULT NULL COMMENT '收藏景点总数',
  `is_valid` int NULL DEFAULT NULL COMMENT '收藏有效性：1=有效，0=已取消（软删除）',
  `rating` float NULL DEFAULT NULL COMMENT '景点评分',
  `distance` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '景点离用户的距离',
  `attraction_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `favorite_time` datetime(6) NULL DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `visit_status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`index`) USING BTREE,
  UNIQUE INDEX `uk_user_attraction`(`user_id` ASC, `name` ASC, `lat` ASC, `lng` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_attraction_name`(`name` ASC) USING BTREE,
  INDEX `idx_favorite_time`(`create_time` ASC) USING BTREE,
  INDEX `idx_user_favorite_time`(`user_id` ASC, `create_time` ASC) USING BTREE,
  INDEX `idx_user_visit_status`(`user_id` ASC) USING BTREE,
  CONSTRAINT `attraction-id` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`UserID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '景点收藏表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for attractions
-- ----------------------------
DROP TABLE IF EXISTS `attractions`;
CREATE TABLE `attractions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NULL DEFAULT NULL,
  `latitude` decimal(10, 6) NULL DEFAULT NULL,
  `longitude` decimal(10, 6) NULL DEFAULT NULL,
  `must_see_spots` json NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `opening_hours` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ticket_price_adult` decimal(10, 2) NULL DEFAULT NULL,
  `ticket_price_elderly` decimal(10, 2) NULL DEFAULT NULL,
  `ticket_price_student` decimal(10, 2) NULL DEFAULT NULL,
  `tips` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `updated_at` datetime(6) NULL DEFAULT NULL,
  `photo_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 202 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for chat_history
-- ----------------------------
DROP TABLE IF EXISTS `chat_history`;
CREATE TABLE `chat_history`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `session_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `role` enum('user','assistant') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 324 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for chat_history_copy1
-- ----------------------------
DROP TABLE IF EXISTS `chat_history_copy1`;
CREATE TABLE `chat_history_copy1`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `session_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `role` enum('user','assistant') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `ID`(`user_id` ASC) USING BTREE,
  CONSTRAINT `chat_history_copy1_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`UserID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 219 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for chat_images
-- ----------------------------
DROP TABLE IF EXISTS `chat_images`;
CREATE TABLE `chat_images`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uploader_id` bigint NOT NULL COMMENT '上传者用户ID',
  `image_type` enum('chat_background','group_avatar','user_avatar','chat_message','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'other' COMMENT '图片类型：chat_background-聊天背景, group_avatar-群头像, user_avatar-用户头像, chat_message-聊天消息图片, other-其他',
  `original_filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '原始文件名',
  `stored_filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '存储的文件名（UUID重命名后）',
  `file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件存储路径',
  `file_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件访问URL',
  `file_size` bigint NOT NULL COMMENT '文件大小（字节）',
  `file_extension` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件扩展名（如：jpg, png）',
  `mime_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'MIME类型（如：image/jpeg）',
  `image_width` int NULL DEFAULT NULL COMMENT '图片宽度（像素）',
  `image_height` int NULL DEFAULT NULL COMMENT '图片高度（像素）',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除：0-否，1-是（软删除）',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '上传时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_uploader_id`(`uploader_id` ASC) USING BTREE,
  INDEX `idx_image_type`(`image_type` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_stored_filename`(`stored_filename` ASC) USING BTREE,
  CONSTRAINT `fk_chat_image_uploader` FOREIGN KEY (`uploader_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '聊天图片存储表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for chat_settings
-- ----------------------------
DROP TABLE IF EXISTS `chat_settings`;
CREATE TABLE `chat_settings`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `auto_download_media` bit(1) NULL DEFAULT NULL,
  `background_image` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `created_at` datetime(6) NOT NULL,
  `font_size` int NULL DEFAULT NULL,
  `is_muted` bit(1) NOT NULL,
  `is_pinned` bit(1) NOT NULL,
  `last_read_time` datetime(6) NULL DEFAULT NULL,
  `show_online_status` bit(1) NULL DEFAULT NULL,
  `target_id` bigint NOT NULL,
  `target_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `updated_at` datetime(6) NULL DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for conversation_context
-- ----------------------------
DROP TABLE IF EXISTS `conversation_context`;
CREATE TABLE `conversation_context`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '上下文ID',
  `session_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '会话标识符',
  `context_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '上下文键名',
  `context_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '上下文值',
  `context_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'text' COMMENT '上下文类型：text、json、file、image等',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `expires_at` datetime NULL DEFAULT NULL COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_session_context`(`session_id` ASC, `context_key` ASC) USING BTREE,
  INDEX `idx_session_id`(`session_id` ASC) USING BTREE,
  INDEX `idx_context_key`(`context_key` ASC) USING BTREE,
  INDEX `idx_expires_at`(`expires_at` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '对话上下文表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for conversation_message
-- ----------------------------
DROP TABLE IF EXISTS `conversation_message`;
CREATE TABLE `conversation_message`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '消息ID',
  `session_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '会话标识符',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `message_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '消息类型：user(用户消息)、assistant(智能体消息)、system(系统消息)',
  `message_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '消息内容',
  `message_role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '消息角色：user、assistant、system',
  `sequence_number` int NOT NULL COMMENT '消息序号（在会话中的顺序）',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '消息创建时间',
  `response_time` datetime NULL DEFAULT NULL COMMENT '响应时间（智能体消息的生成时间）',
  `token_count` int NULL DEFAULT NULL COMMENT 'Token数量',
  `model_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '使用的模型名称',
  `temperature` decimal(3, 2) NULL DEFAULT NULL COMMENT '模型温度参数',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'normal' COMMENT '消息状态：normal(正常)、edited(已编辑)、deleted(已删除)、failed(失败)',
  `is_regenerated` tinyint(1) NULL DEFAULT 0 COMMENT '是否为重新生成的消息',
  `parent_message_id` bigint NULL DEFAULT NULL COMMENT '父消息ID（用于消息编辑和重新生成）',
  `user_rating` tinyint NULL DEFAULT NULL COMMENT '用户评分（1-5分）',
  `user_feedback` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '用户反馈内容',
  `context_data` json NULL COMMENT '上下文数据（JSON格式）',
  `attachments` json NULL COMMENT '附件信息（图片、文件等）',
  `metadata` json NULL COMMENT '其他元数据',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_session_id`(`session_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_session_sequence`(`session_id` ASC, `sequence_number` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_message_type`(`message_type` ASC) USING BTREE,
  INDEX `idx_parent_message`(`parent_message_id` ASC) USING BTREE,
  CONSTRAINT `conversation_message_ibfk_1` FOREIGN KEY (`parent_message_id`) REFERENCES `conversation_message` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '对话消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for conversation_session
-- ----------------------------
DROP TABLE IF EXISTS `conversation_session`;
CREATE TABLE `conversation_session`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '会话ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `session_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '会话标识符（UUID）',
  `session_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '会话标题（可由首条消息生成）',
  `session_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'chat' COMMENT '会话类型：chat(普通聊天)、task(任务对话)、support(客服)等',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'active' COMMENT '会话状态：active(活跃)、archived(已归档)、deleted(已删除)',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '会话创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后更新时间',
  `last_message_time` datetime NULL DEFAULT NULL COMMENT '最后一条消息时间',
  `message_count` int NULL DEFAULT 0 COMMENT '消息总数',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_session`(`user_id` ASC, `session_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_session_id`(`session_id` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_last_message_time`(`last_message_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '对话会话表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for conversation_settings
-- ----------------------------
DROP TABLE IF EXISTS `conversation_settings`;
CREATE TABLE `conversation_settings`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `conversation_id` bigint NOT NULL COMMENT '会话ID',
  `user_id` bigint NOT NULL COMMENT 'UserID',
  `is_pinned` tinyint(1) NULL DEFAULT 0 COMMENT '是否置顶（0-否, 1-是）',
  `is_muted` tinyint(1) NULL DEFAULT 0 COMMENT '是否免打扰（0-否, 1-是）',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除会话/软删除（0-否, 1-是）',
  `deleted_at` timestamp NULL DEFAULT NULL COMMENT '删除时间',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_conversation_user`(`conversation_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_conversation_id`(`conversation_id` ASC) USING BTREE,
  CONSTRAINT `fk_settings_conversation` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_settings_user` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '会话用户设置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for conversation_statistics
-- ----------------------------
DROP TABLE IF EXISTS `conversation_statistics`;
CREATE TABLE `conversation_statistics`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '统计ID',
  `session_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '会话标识符',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `date` date NOT NULL COMMENT '统计日期',
  `total_messages` int NULL DEFAULT 0 COMMENT '总消息数',
  `user_messages` int NULL DEFAULT 0 COMMENT '用户消息数',
  `assistant_messages` int NULL DEFAULT 0 COMMENT '智能体消息数',
  `total_tokens` int NULL DEFAULT 0 COMMENT '总Token数',
  `avg_response_time` decimal(10, 2) NULL DEFAULT NULL COMMENT '平均响应时间（秒）',
  `session_duration` int NULL DEFAULT NULL COMMENT '会话持续时间（秒）',
  `avg_rating` decimal(3, 2) NULL DEFAULT NULL COMMENT '平均用户评分',
  `feedback_count` int NULL DEFAULT 0 COMMENT '反馈数量',
  `regeneration_count` int NULL DEFAULT 0 COMMENT '重新生成次数',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_session_date`(`session_id` ASC, `date` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_date`(`date` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '对话统计表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for conversations
-- ----------------------------
DROP TABLE IF EXISTS `conversations`;
CREATE TABLE `conversations`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '会话ID',
  `type` enum('private','group') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'private' COMMENT '会话类型：private-私聊, group-群聊',
  `user1_id` bigint NOT NULL COMMENT '参与者1的UserID（私聊时使用，较小的ID）',
  `user2_id` bigint NOT NULL COMMENT '参与者2的UserID（私聊时使用，较大的ID）',
  `last_message_id` bigint NULL DEFAULT NULL COMMENT '最后一条消息ID',
  `last_message_time` timestamp NULL DEFAULT NULL COMMENT '最后一条消息时间（用于聊天列表排序）',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `conversation_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `group_id` bigint NULL DEFAULT NULL,
  `participant_1_id` bigint NULL DEFAULT NULL,
  `participant_2_id` bigint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_private_conversation`(`user1_id` ASC, `user2_id` ASC) USING BTREE,
  INDEX `idx_user1`(`user1_id` ASC) USING BTREE,
  INDEX `idx_user2`(`user2_id` ASC) USING BTREE,
  INDEX `idx_last_message_time`(`last_message_time` ASC) USING BTREE,
  CONSTRAINT `fk_conversations_user1` FOREIGN KEY (`user1_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_conversations_user2` FOREIGN KEY (`user2_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '会话表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for daily_itineraries
-- ----------------------------
DROP TABLE IF EXISTS `daily_itineraries`;
CREATE TABLE `daily_itineraries`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime(6) NULL DEFAULT NULL,
  `date` date NULL DEFAULT NULL,
  `day_number` int NOT NULL,
  `updated_at` datetime(6) NULL DEFAULT NULL,
  `travel_plan_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FKe1fdro1sfx3icmo43tphvx8g7`(`travel_plan_id` ASC) USING BTREE,
  CONSTRAINT `FKe1fdro1sfx3icmo43tphvx8g7` FOREIGN KEY (`travel_plan_id`) REFERENCES `travel_plans` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 81 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for group_announcements
-- ----------------------------
DROP TABLE IF EXISTS `group_announcements`;
CREATE TABLE `group_announcements`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `group_id` bigint NOT NULL COMMENT '群聊ID',
  `publisher_id` bigint NOT NULL COMMENT '发布者ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '公告标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '公告内容',
  `is_pinned` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否置顶',
  `announcement_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active' COMMENT '公告状态：active/deleted',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_group_id`(`group_id` ASC) USING BTREE,
  INDEX `idx_is_pinned`(`is_pinned` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `fk_announcement_publisher`(`publisher_id` ASC) USING BTREE,
  CONSTRAINT `fk_announcement_group` FOREIGN KEY (`group_id`) REFERENCES `group_chats` (`group_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_announcement_publisher` FOREIGN KEY (`publisher_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '群公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for group_chats
-- ----------------------------
DROP TABLE IF EXISTS `group_chats`;
CREATE TABLE `group_chats`  (
  `group_id` bigint NOT NULL AUTO_INCREMENT COMMENT '群聊ID',
  `group_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '群名称',
  `group_avatar` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '群头像URL',
  `group_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '群描述/群公告',
  `creator_id` bigint NOT NULL COMMENT '群创建者ID（群主）',
  `max_members` int NOT NULL DEFAULT 200 COMMENT '最大成员数',
  `current_members` int NOT NULL DEFAULT 0 COMMENT '当前成员数',
  `group_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal' COMMENT '群类型：normal/announcement/private',
  `join_approval` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否需要加群审批',
  `allow_member_invite` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否允许成员邀请',
  `mute_all` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否全员禁言',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active' COMMENT '群状态：active/disbanded/frozen',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`group_id`) USING BTREE,
  INDEX `idx_creator_id`(`creator_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_group_name`(`group_name` ASC) USING BTREE,
  CONSTRAINT `fk_group_creator` FOREIGN KEY (`creator_id`) REFERENCES `user_info` (`UserID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '群聊基础信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for group_join_requests
-- ----------------------------
DROP TABLE IF EXISTS `group_join_requests`;
CREATE TABLE `group_join_requests`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `group_id` bigint NOT NULL COMMENT '群聊ID',
  `applicant_id` bigint NOT NULL COMMENT '申请人ID',
  `inviter_id` bigint NULL DEFAULT NULL COMMENT '邀请人ID（如果是邀请入群）',
  `request_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'apply' COMMENT '请求类型：apply/invite',
  `request_message` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '申请/邀请消息',
  `request_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending' COMMENT '请求状态：pending/approved/rejected/expired',
  `handler_id` bigint NULL DEFAULT NULL COMMENT '处理人ID（群主或管理员）',
  `reject_reason` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '拒绝理由',
  `handled_time` datetime NULL DEFAULT NULL COMMENT '处理时间',
  `expire_time` datetime NULL DEFAULT NULL COMMENT '过期时间（默认7天后过期）',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_group_id`(`group_id` ASC) USING BTREE,
  INDEX `idx_applicant_id`(`applicant_id` ASC) USING BTREE,
  INDEX `idx_request_status`(`request_status` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  CONSTRAINT `fk_join_request_applicant` FOREIGN KEY (`applicant_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_join_request_group` FOREIGN KEY (`group_id`) REFERENCES `group_chats` (`group_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '入群申请表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for group_members
-- ----------------------------
DROP TABLE IF EXISTS `group_members`;
CREATE TABLE `group_members`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `group_id` bigint NOT NULL COMMENT '群聊ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `member_role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'member' COMMENT '成员角色：owner/admin/member',
  `group_nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '群内昵称',
  `is_muted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否被禁言',
  `mute_until` datetime NULL DEFAULT NULL COMMENT '禁言到期时间',
  `join_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '加群时间',
  `last_read_time` datetime NULL DEFAULT NULL COMMENT '最后阅读时间（用于未读消息统计）',
  `unread_count` int NOT NULL DEFAULT 0 COMMENT '未读消息数',
  `is_pinned` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否置顶该群聊：0-否，1-是',
  `is_disturb_free` tinyint(1) NOT NULL DEFAULT 0 COMMENT '消息免打扰：0-关闭，1-开启',
  `chat_background` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '群聊背景图片URL（用户自定义）',
  `clear_history_time` datetime NULL DEFAULT NULL COMMENT '清空聊天记录的时间点（只显示该时间之后的消息）',
  `member_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active' COMMENT '成员状态：active/left/kicked/banned',
  `inviter_id` bigint NULL DEFAULT NULL COMMENT '邀请人ID',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_group_user`(`group_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_member_role`(`member_role` ASC) USING BTREE,
  INDEX `idx_member_status`(`member_status` ASC) USING BTREE,
  INDEX `idx_join_time`(`join_time` ASC) USING BTREE,
  INDEX `idx_is_pinned`(`user_id` ASC) USING BTREE COMMENT '用户置顶群聊索引',
  CONSTRAINT `fk_group_member_group` FOREIGN KEY (`group_id`) REFERENCES `group_chats` (`group_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_group_member_user` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '群成员关系表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for group_messages
-- ----------------------------
DROP TABLE IF EXISTS `group_messages`;
CREATE TABLE `group_messages`  (
  `message_id` bigint NOT NULL AUTO_INCREMENT COMMENT '消息ID',
  `group_id` bigint NOT NULL COMMENT '群聊ID',
  `sender_id` bigint NOT NULL COMMENT '发送者用户ID',
  `message_type` enum('text','image','voice','video','file','location','link','system') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'text' COMMENT '消息类型：text-文本, image-图片, voice-语音, video-视频, file-文件, location-位置, link-链接, system-系统消息',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '消息内容（文本消息或消息描述）',
  `media_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '媒体文件URL（图片/视频/音频/文件）',
  `media_thumbnail` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '媒体缩略图URL',
  `media_duration` int NULL DEFAULT NULL COMMENT '音频/视频时长（秒）',
  `media_size` bigint NULL DEFAULT NULL COMMENT '文件大小（字节）',
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '文件名',
  `location_lat` decimal(10, 8) NULL DEFAULT NULL COMMENT '位置纬度',
  `location_lng` decimal(11, 8) NULL DEFAULT NULL COMMENT '位置经度',
  `location_address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '位置地址描述',
  `link_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '链接URL',
  `link_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '链接标题',
  `link_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '链接描述',
  `reply_to_message_id` bigint NULL DEFAULT NULL COMMENT '回复的消息ID（引用回复功能）',
  `is_recalled` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已撤回：0-否，1-是',
  `recalled_time` datetime NULL DEFAULT NULL COMMENT '撤回时间',
  `is_pinned` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否置顶：0-否，1-是',
  `sent_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发送时间',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `extra_data` json NULL COMMENT '扩展数据（JSON格式，用于存储特殊消息的额外信息）',
  PRIMARY KEY (`message_id`) USING BTREE,
  INDEX `idx_group_id`(`group_id` ASC) USING BTREE,
  INDEX `idx_sender_id`(`sender_id` ASC) USING BTREE,
  INDEX `idx_sent_time`(`sent_time` ASC) USING BTREE,
  INDEX `idx_message_type`(`message_type` ASC) USING BTREE,
  INDEX `idx_is_recalled`(`is_recalled` ASC) USING BTREE,
  INDEX `idx_reply_to`(`reply_to_message_id` ASC) USING BTREE,
  INDEX `idx_group_time`(`group_id` ASC, `sent_time` ASC) USING BTREE COMMENT '群聊消息时间复合索引，用于分页查询',
  FULLTEXT INDEX `ft_content`(`content`) WITH PARSER `ngram`,
  CONSTRAINT `fk_group_message_group` FOREIGN KEY (`group_id`) REFERENCES `group_chats` (`group_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_group_message_reply` FOREIGN KEY (`reply_to_message_id`) REFERENCES `group_messages` (`message_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_group_message_sender` FOREIGN KEY (`sender_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '群聊消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for group_reports
-- ----------------------------
DROP TABLE IF EXISTS `group_reports`;
CREATE TABLE `group_reports`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `group_id` bigint NOT NULL COMMENT '被举报的群聊ID',
  `reporter_id` bigint NOT NULL COMMENT '举报人ID',
  `report_type` enum('spam','fraud','pornography','violence','politics','harassment','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'other' COMMENT '举报类型：spam-垃圾广告, fraud-欺诈, pornography-色情, violence-暴力, politics-政治敏感, harassment-骚扰, other-其他',
  `report_reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '举报详细原因',
  `evidence_urls` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '证据截图URL列表（JSON数组格式，存储为TEXT）',
  `report_status` enum('pending','processing','resolved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'pending' COMMENT '处理状态：pending-待处理, processing-处理中, resolved-已解决, rejected-已驳回',
  `handler_id` bigint NULL DEFAULT NULL COMMENT '处理人ID（管理员）',
  `handle_result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '处理结果说明',
  `handled_time` datetime NULL DEFAULT NULL COMMENT '处理时间',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '举报时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_group_id`(`group_id` ASC) USING BTREE,
  INDEX `idx_reporter_id`(`reporter_id` ASC) USING BTREE,
  INDEX `idx_report_status`(`report_status` ASC) USING BTREE,
  INDEX `idx_report_type`(`report_type` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  CONSTRAINT `fk_group_report_group` FOREIGN KEY (`group_id`) REFERENCES `group_chats` (`group_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_group_report_reporter` FOREIGN KEY (`reporter_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '群聊举报表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for itinerary_activities
-- ----------------------------
DROP TABLE IF EXISTS `itinerary_activities`;
CREATE TABLE `itinerary_activities`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activity_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `activity_time` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cost` decimal(10, 2) NULL DEFAULT NULL,
  `created_at` datetime(6) NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `is_customized` bit(1) NULL DEFAULT NULL,
  `location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `sort_order` int NULL DEFAULT NULL,
  `transportation` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `updated_at` datetime(6) NULL DEFAULT NULL,
  `daily_itinerary_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FKfqt5byovwfnbuog8v4auj7ggl`(`daily_itinerary_id` ASC) USING BTREE,
  CONSTRAINT `FKfqt5byovwfnbuog8v4auj7ggl` FOREIGN KEY (`daily_itinerary_id`) REFERENCES `daily_itineraries` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 204 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for messages
-- ----------------------------
DROP TABLE IF EXISTS `messages`;
CREATE TABLE `messages`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '消息ID',
  `conversation_id` bigint NOT NULL COMMENT '所属会话ID',
  `sender_id` bigint NOT NULL COMMENT '发送者UserID',
  `receiver_id` bigint NOT NULL COMMENT '接收者UserID',
  `message_type` enum('text','image','video','audio','file','location','link','system') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'text' COMMENT '消息类型：text-文本, image-图片, video-视频, audio-音频, file-文件, location-位置, link-链接, system-系统消息',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '消息内容（文本消息的内容）',
  `media_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '媒体文件URL（图片/视频/音频/文件）',
  `media_thumbnail` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '媒体缩略图URL',
  `media_duration` int NULL DEFAULT NULL COMMENT '音频/视频时长（秒）',
  `media_size` bigint NULL DEFAULT NULL COMMENT '文件大小（字节）',
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '文件名',
  `location_lat` decimal(10, 8) NULL DEFAULT NULL COMMENT '位置纬度',
  `location_lng` decimal(11, 8) NULL DEFAULT NULL COMMENT '位置经度',
  `location_address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '位置地址',
  `link_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '链接URL',
  `link_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '链接标题',
  `link_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '链接描述',
  `reply_to_message_id` bigint NULL DEFAULT NULL COMMENT '回复的消息ID（引用回复功能）',
  `is_recalled` tinyint(1) NULL DEFAULT 0 COMMENT '是否已撤回（0-否, 1-是）',
  `recalled_at` timestamp NULL DEFAULT NULL COMMENT '撤回时间',
  `sent_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发送时间',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `file_size` bigint NULL DEFAULT NULL,
  `file_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `updated_at` datetime(6) NULL DEFAULT NULL,
  `extra` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `travel_plan_id` bigint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_conversation_id`(`conversation_id` ASC) USING BTREE,
  INDEX `idx_sender_id`(`sender_id` ASC) USING BTREE,
  INDEX `idx_receiver_id`(`receiver_id` ASC) USING BTREE,
  INDEX `idx_sent_at`(`sent_at` ASC) USING BTREE,
  INDEX `idx_reply_to`(`reply_to_message_id` ASC) USING BTREE,
  CONSTRAINT `fk_messages_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_messages_reply` FOREIGN KEY (`reply_to_message_id`) REFERENCES `messages` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_messages_sender` FOREIGN KEY (`sender_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for popular_travel_plan
-- ----------------------------
DROP TABLE IF EXISTS `popular_travel_plan`;
CREATE TABLE `popular_travel_plan`  (
  `plan_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `trip_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `total_days` int NOT NULL,
  `days_data` json NOT NULL,
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `is_favorited` tinyint(1) NULL DEFAULT 0,
  PRIMARY KEY (`plan_id`) USING BTREE,
  INDEX `UserID`(`user_id` ASC) USING BTREE,
  CONSTRAINT `popular_travel_plan_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`UserID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for province_info
-- ----------------------------
DROP TABLE IF EXISTS `province_info`;
CREATE TABLE `province_info`  (
  `province_id` bigint NOT NULL AUTO_INCREMENT COMMENT '省份ID',
  `province_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '省份名称',
  `province_photo_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '省份照片URL',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`province_id`) USING BTREE,
  UNIQUE INDEX `uk_province_name`(`province_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 29 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '省份信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for route_favorite
-- ----------------------------
DROP TABLE IF EXISTS `route_favorite`;
CREATE TABLE `route_favorite`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '收藏记录唯一标识',
  `user_id` int NOT NULL COMMENT '收藏用户ID（外键，关联用户表主键）',
  `route_id` int NOT NULL COMMENT '被收藏路线ID（外键，关联trip_schemes表的id）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '收藏时间，默认当前时间',
  `is_valid` tinyint NOT NULL DEFAULT 1 COMMENT '收藏有效性：1=有效，0=已取消（软删除）',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_user_route_unique`(`user_id` ASC, `route_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_route_id`(`route_id` ASC) USING BTREE,
  CONSTRAINT `route_favorite_ibfk_1` FOREIGN KEY (`route_id`) REFERENCES `trip_schemes` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '路线收藏关联表，关联用户与旅游方案' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for route_history
-- ----------------------------
DROP TABLE IF EXISTS `route_history`;
CREATE TABLE `route_history`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `departure` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '出发地',
  `destination` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '目的地',
  `departure_lat` double NULL DEFAULT NULL COMMENT '出发地纬度',
  `departure_lng` double NULL DEFAULT NULL COMMENT '出发地经度',
  `destination_lat` double NULL DEFAULT NULL COMMENT '目的地纬度',
  `destination_lng` double NULL DEFAULT NULL COMMENT '目的地经度',
  `distance` double NULL DEFAULT NULL COMMENT '距离（单位：千米）',
  `duration` int NULL DEFAULT NULL COMMENT '预计时长（单位：分钟）',
  `route_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '路线类型：driving(驾车)、walking(步行)、transit(公交)、cycling(骑行)',
  `search_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '查询时间',
  `is_favorite` tinyint(1) NULL DEFAULT 0 COMMENT '是否收藏',
  `notes` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注信息',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_search_time`(`search_time` ASC) USING BTREE,
  INDEX `idx_user_favorite`(`user_id` ASC, `is_favorite` ASC) USING BTREE,
  INDEX `idx_user_search_time`(`user_id` ASC, `search_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '路线历史记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_plan_images
-- ----------------------------
DROP TABLE IF EXISTS `travel_plan_images`;
CREATE TABLE `travel_plan_images`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `travel_plan_id` bigint NOT NULL COMMENT '关联的旅行计划ID',
  `image_data` longblob NOT NULL COMMENT '图片二进制数据',
  `content_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'MIME类型，如 image/jpeg',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片描述',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '上传时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_travel_plan_id`(`travel_plan_id` ASC) USING BTREE,
  CONSTRAINT `fk_travel_plan_images_plan` FOREIGN KEY (`travel_plan_id`) REFERENCES `travel_plans` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_plans
-- ----------------------------
DROP TABLE IF EXISTS `travel_plans`;
CREATE TABLE `travel_plans`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NULL DEFAULT NULL,
  `date` datetime(6) NULL DEFAULT NULL,
  `destination` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `special_requirements` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `status` enum('draft','active','completed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'draft' COMMENT '旅行计划状态：draft-草稿，active-进行中，completed-已完成',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `total_budget` decimal(10, 2) NULL DEFAULT NULL,
  `total_tips` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `travel_days` int NOT NULL,
  `updated_at` datetime(6) NULL DEFAULT NULL,
  `user_id` bigint NOT NULL,
  `end_date` date NULL DEFAULT NULL,
  `start_date` date NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 27 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_post
-- ----------------------------
DROP TABLE IF EXISTS `travel_post`;
CREATE TABLE `travel_post`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '帖子ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子标题',
  `summary` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '帖子摘要',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子完整内容',
  `content_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'richtext' COMMENT '内容类型：richtext/markdown/plain',
  `post_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'travel_note' COMMENT '帖子类型：travel_note/guide/experience',
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '帖子分类：domestic/international/city/nature等',
  `cover_image` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '封面图片（Base64或URL）',
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '图片集合（JSON格式）',
  `videos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '视频集合（JSON格式）',
  `audios` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '音频集合（JSON格式）',
  `attachments` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '其他附件信息（JSON格式）',
  `media_count` int NULL DEFAULT 0 COMMENT '媒体文件总数',
  `image_count` int NULL DEFAULT 0 COMMENT '图片数量',
  `video_count` int NULL DEFAULT 0 COMMENT '视频数量',
  `audio_count` int NULL DEFAULT 0 COMMENT '音频数量',
  `total_media_size` bigint NULL DEFAULT 0 COMMENT '媒体文件总大小（字节）',
  `destination_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '目的地名称',
  `destination_city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '目的地城市',
  `destination_province` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '目的地省份',
  `destination_country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'China' COMMENT '目的地国家',
  `locations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '具体位置信息（JSON格式）',
  `travel_start_date` date NULL DEFAULT NULL COMMENT '旅行开始日期',
  `travel_end_date` date NULL DEFAULT NULL COMMENT '旅行结束日期',
  `travel_days` int NULL DEFAULT 0 COMMENT '旅行天数',
  `travel_budget` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '旅行预算',
  `actual_cost` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '实际花费',
  `travel_season` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '旅行季节：spring/summer/autumn/winter',
  `travel_style` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '旅行方式：solo/couple/family/friends/group',
  `companion_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '同行人类型',
  `tags` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '标签（逗号分隔）',
  `keywords` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '关键词（逗号分隔）',
  `rating` decimal(3, 2) NULL DEFAULT 0.00 COMMENT '评分（0-5）',
  `like_count` int NULL DEFAULT 0 COMMENT '点赞数',
  `comment_count` int NULL DEFAULT 0 COMMENT '评论数',
  `favorite_count` int NULL DEFAULT 0 COMMENT '收藏数',
  `share_count` int NULL DEFAULT 0 COMMENT '分享数',
  `view_count` int NULL DEFAULT 0 COMMENT '浏览量',
  `rating_count` int NULL DEFAULT 0 COMMENT '评分人数',
  `publisher_id` bigint NOT NULL COMMENT '发布者用户ID',
  `is_original` tinyint(1) NULL DEFAULT 1 COMMENT '是否原创',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'draft' COMMENT '帖子状态：draft/published/deleted',
  `audit_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'pending' COMMENT '审核状态：pending/approved/rejected',
  `audit_reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '审核原因',
  `audit_time` datetime NULL DEFAULT NULL COMMENT '审核时间',
  `is_featured` tinyint(1) NULL DEFAULT 0 COMMENT '是否精选',
  `is_top` tinyint(1) NULL DEFAULT 0 COMMENT '是否置顶',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `published_time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  `deleted_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_publisher`(`publisher_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_post_type`(`post_type` ASC) USING BTREE,
  INDEX `idx_destination_city`(`destination_city` ASC) USING BTREE,
  INDEX `idx_published_time`(`published_time` ASC) USING BTREE,
  INDEX `idx_audit_status`(`audit_status` ASC) USING BTREE,
  INDEX `idx_media_count`(`media_count` ASC) USING BTREE,
  FULLTEXT INDEX `idx_fulltext_search`(`title`, `content`, `summary`, `tags`, `keywords`)
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '旅游帖子主表（增强多媒体支持）' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_post_favorite
-- ----------------------------
DROP TABLE IF EXISTS `travel_post_favorite`;
CREATE TABLE `travel_post_favorite`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '收藏记录ID',
  `user_id` bigint NOT NULL COMMENT '收藏用户ID（关联user_info表的UserID）',
  `post_id` bigint NOT NULL COMMENT '帖子ID（关联travel_post表的id）',
  `publisher_id` bigint NOT NULL COMMENT '帖子发布者ID',
  `post_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子标题',
  `post_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '帖子类型：travel_note(游记)、strategy(攻略)、photo_share(照片分享)、video_share(视频分享)、qa(问答)',
  `cover_image` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `destination_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '目的地名称',
  `destination_city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '目的地城市',
  `destination_province` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '目的地省份',
  `destination_country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'China' COMMENT '目的地国家',
  `travel_days` int NULL DEFAULT NULL COMMENT '旅行天数',
  `travel_budget` decimal(10, 2) NULL DEFAULT NULL COMMENT '旅行预算',
  `travel_season` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '旅行季节',
  `travel_style` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '旅行风格',
  `favorite_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '收藏时间',
  `favorite_category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'general' COMMENT '收藏分类：general(通用)、inspiration(灵感)、planning(规划参考)、experience(经验分享)',
  `favorite_tags` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '个人标签（用逗号分隔）：如\"美食,摄影,亲子,省钱\"',
  `user_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '用户备注（收藏理由、个人想法等）',
  `priority_level` tinyint NULL DEFAULT 3 COMMENT '优先级（1-5，5最高）',
  `read_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'unread' COMMENT '阅读状态：unread(未读)、read(已读)、reading(阅读中)',
  `is_archived` tinyint(1) NULL DEFAULT 0 COMMENT '是否已归档',
  `reminder_enabled` tinyint(1) NULL DEFAULT 0 COMMENT '是否启用提醒',
  `reminder_date` datetime NULL DEFAULT NULL COMMENT '提醒时间',
  `reminder_message` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '提醒消息',
  `is_shared` tinyint(1) NULL DEFAULT 0 COMMENT '是否已分享给其他人',
  `share_count` int NULL DEFAULT 0 COMMENT '个人分享次数',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'active' COMMENT '收藏状态：active(活跃)、archived(已归档)、deleted(已删除)',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否已删除（软删除）',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_post`(`user_id` ASC, `post_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_post_id`(`post_id` ASC) USING BTREE,
  INDEX `idx_publisher_id`(`publisher_id` ASC) USING BTREE,
  INDEX `idx_favorite_time`(`favorite_time` ASC) USING BTREE,
  INDEX `idx_post_type`(`post_type` ASC) USING BTREE,
  INDEX `idx_destination_city`(`destination_city` ASC) USING BTREE,
  INDEX `idx_destination_province`(`destination_province` ASC) USING BTREE,
  INDEX `idx_favorite_category`(`favorite_category` ASC) USING BTREE,
  INDEX `idx_read_status`(`read_status` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE,
  INDEX `idx_is_archived`(`is_archived` ASC) USING BTREE,
  INDEX `idx_priority_level`(`priority_level` ASC) USING BTREE,
  INDEX `idx_reminder_date`(`reminder_date` ASC) USING BTREE,
  INDEX `idx_user_favorite_time`(`user_id` ASC, `favorite_time` ASC) USING BTREE,
  INDEX `idx_user_post_type`(`user_id` ASC, `post_type` ASC) USING BTREE,
  INDEX `idx_user_category`(`user_id` ASC, `favorite_category` ASC) USING BTREE,
  INDEX `idx_user_status`(`user_id` ASC, `status` ASC) USING BTREE,
  INDEX `idx_user_read_status`(`user_id` ASC, `read_status` ASC) USING BTREE,
  INDEX `idx_user_destination`(`user_id` ASC, `destination_city` ASC) USING BTREE,
  INDEX `idx_user_archived`(`user_id` ASC, `is_archived` ASC) USING BTREE,
  INDEX `idx_post_publisher`(`post_id` ASC, `publisher_id` ASC) USING BTREE,
  INDEX `idx_destination_type`(`destination_city` ASC, `post_type` ASC) USING BTREE,
  INDEX `idx_user_priority_time`(`user_id` ASC, `priority_level` ASC, `favorite_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '旅游帖子收藏表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_post_media
-- ----------------------------
DROP TABLE IF EXISTS `travel_post_media`;
CREATE TABLE `travel_post_media`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '媒体文件ID',
  `post_id` bigint NOT NULL COMMENT '关联的帖子ID',
  `media_type` enum('image','video','audio','document','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '媒体类型',
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件名',
  `original_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '原始文件名',
  `file_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件URL',
  `thumbnail_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '缩略图URL',
  `file_size` bigint NULL DEFAULT 0 COMMENT '文件大小（字节）',
  `file_format` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '文件格式（jpg/mp4/mp3等）',
  `mime_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'MIME类型',
  `width` int NULL DEFAULT 0 COMMENT '宽度（图片/视频）',
  `height` int NULL DEFAULT 0 COMMENT '高度（图片/视频）',
  `duration` int NULL DEFAULT 0 COMMENT '时长（视频/音频，秒）',
  `quality` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '质量：low/medium/high/ultra',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '媒体描述',
  `sort_order` int NULL DEFAULT 0 COMMENT '排序顺序',
  `upload_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '上传时间',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_post_id`(`post_id` ASC) USING BTREE,
  INDEX `idx_media_type`(`media_type` ASC) USING BTREE,
  INDEX `idx_sort_order`(`sort_order` ASC) USING BTREE,
  CONSTRAINT `fk_media_post` FOREIGN KEY (`post_id`) REFERENCES `travel_post` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '旅游帖子媒体文件表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for trip_schemes
-- ----------------------------
DROP TABLE IF EXISTS `trip_schemes`;
CREATE TABLE `trip_schemes`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键，自动递增',
  `trip_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '旅游方案标题，如“北京4日经典文化游”',
  `total_days` int NOT NULL COMMENT '旅游总天数，如4或3',
  `route_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '路线内容，存储每日行程、景点等JSON结构化数据',
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '旅游方案总结，描述行程特点和适合人群',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '旅游方案表，存储路线核心信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_background_image
-- ----------------------------
DROP TABLE IF EXISTS `user_background_image`;
CREATE TABLE `user_background_image`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '背景图片记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `background_image` longblob NOT NULL COMMENT '背景图片数据',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_id`(`user_id` ASC) USING BTREE COMMENT '每个用户只能有一张背景图',
  CONSTRAINT `fk_user_background_image_user_id` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户背景图片表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_center
-- ----------------------------
DROP TABLE IF EXISTS `user_center`;
CREATE TABLE `user_center`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '个人中心记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID（外键，关联user_info表的UserID）',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '昵称',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `gender` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '性别：male/female/other/secret',
  `birthday` date NULL DEFAULT NULL COMMENT '生日',
  `bio` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '个人简介/签名',
  `location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '所在地（省市区）',
  `hometown` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '家乡',
  `occupation` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '职业',
  `interests` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '兴趣爱好（逗号分隔）',
  `travel_style` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '旅行风格：solo/couple/family/friends/group',
  `favorite_destinations` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '喜爱的目的地（逗号分隔）',
  `post_count` int NULL DEFAULT 0 COMMENT '发布的帖子总数',
  `published_post_count` int NULL DEFAULT 0 COMMENT '已发布的帖子数',
  `draft_post_count` int NULL DEFAULT 0 COMMENT '草稿帖子数',
  `attraction_favorite_count` int NULL DEFAULT 0 COMMENT '收藏的景点数',
  `route_favorite_count` int NULL DEFAULT 0 COMMENT '收藏的路线数',
  `post_favorite_count` int NULL DEFAULT 0 COMMENT '收藏的帖子数',
  `route_history_count` int NULL DEFAULT 0 COMMENT '路线历史记录数',
  `total_likes_received` int NULL DEFAULT 0 COMMENT '收到的总点赞数',
  `total_comments_received` int NULL DEFAULT 0 COMMENT '收到的总评论数',
  `total_views_received` int NULL DEFAULT 0 COMMENT '帖子获得的总浏览量',
  `total_followers` int NULL DEFAULT 0 COMMENT '粉丝数（如果后续有关注功能）',
  `total_following` int NULL DEFAULT 0 COMMENT '关注数（如果后续有关注功能）',
  `level` int NULL DEFAULT 1 COMMENT '用户等级（1-10）',
  `experience_points` int NULL DEFAULT 0 COMMENT '经验值',
  `badges` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '获得的徽章（JSON格式）',
  `achievements` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '成就列表（JSON格式）',
  `preferred_travel_season` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '偏好的旅行季节：spring/summer/autumn/winter/all',
  `preferred_travel_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '偏好的旅行类型（逗号分隔）：culture/nature/adventure/food/photography等',
  `preferred_budget_range` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '偏好预算范围：budget/moderate/luxury',
  `notification_preferences` json NULL COMMENT '通知偏好设置（JSON格式）',
  `privacy_settings` json NULL COMMENT '隐私设置（JSON格式）',
  `show_real_name` tinyint(1) NULL DEFAULT 0 COMMENT '是否显示真实姓名',
  `show_birthday` tinyint(1) NULL DEFAULT 0 COMMENT '是否显示生日',
  `show_location` tinyint(1) NULL DEFAULT 1 COMMENT '是否显示所在地',
  `show_email` tinyint(1) NULL DEFAULT 0 COMMENT '是否显示邮箱',
  `show_phone` tinyint(1) NULL DEFAULT 0 COMMENT '是否显示手机号',
  `show_statistics` tinyint(1) NULL DEFAULT 1 COMMENT '是否显示统计数据',
  `show_favorites` tinyint(1) NULL DEFAULT 1 COMMENT '是否显示收藏内容',
  `show_posts` tinyint(1) NULL DEFAULT 1 COMMENT '是否显示发布的帖子',
  `cover_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '个人中心封面图片URL',
  `theme_color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '主题颜色',
  `background_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '背景图片URL',
  `wechat` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '微信号',
  `qq` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'QQ号',
  `weibo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '微博账号',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `website` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '个人网站',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `last_statistics_update` datetime NULL DEFAULT NULL COMMENT '统计数据最后更新时间',
  `last_active_time` datetime NULL DEFAULT NULL COMMENT '最后活跃时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_nickname`(`nickname` ASC) USING BTREE,
  INDEX `idx_location`(`location` ASC) USING BTREE,
  INDEX `idx_level`(`level` ASC) USING BTREE,
  INDEX `idx_experience_points`(`experience_points` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_last_active_time`(`last_active_time` ASC) USING BTREE,
  CONSTRAINT `user_center_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户个人中心表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_feedback
-- ----------------------------
DROP TABLE IF EXISTS `user_feedback`;
CREATE TABLE `user_feedback`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '反馈ID',
  `feedback_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '建议' COMMENT '反馈类型：建议/问题/体验/其他',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '反馈标题',
  `detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '详细描述',
  `score` tinyint NULL DEFAULT NULL COMMENT '用户评分：1-5星',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '联系邮箱',
  `module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '所属模块',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户ID（如果已登录）',
  `user_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '提交者IP地址',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending' COMMENT '处理状态：pending(待处理)/processing(处理中)/resolved(已解决)/closed(已关闭)',
  `priority` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'normal' COMMENT '优先级：low(低)/normal(普通)/high(高)/urgent(紧急)',
  `handler_id` bigint NULL DEFAULT NULL COMMENT '处理人员ID',
  `handler_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '处理备注',
  `resolved_time` datetime NULL DEFAULT NULL COMMENT '解决时间',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已删除（软删除）',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_feedback_type`(`feedback_type` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_module`(`module` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_priority`(`priority` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE,
  INDEX `idx_status_created`(`status` ASC, `created_time` DESC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户反馈表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_friendships
-- ----------------------------
DROP TABLE IF EXISTS `user_friendships`;
CREATE TABLE `user_friendships`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户A的UserID',
  `friend_id` bigint NOT NULL COMMENT '好友B的UserID',
  `status` enum('pending','accepted','rejected','blocked','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'pending' COMMENT '关系状态：pending-待确认, accepted-已接受, rejected-已拒绝, blocked-已拉黑, deleted-已删除',
  `remark_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注名',
  `source` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '添加来源（search-搜索添加, qrcode-扫码添加, recommend-推荐等）',
  `request_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '好友申请附言',
  `request_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '申请时间',
  `accept_time` timestamp NULL DEFAULT NULL COMMENT '接受时间',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `accepted_at` datetime(6) NULL DEFAULT NULL,
  `reject_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `request_source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_friend`(`user_id` ASC, `friend_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_friend_id`(`friend_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  CONSTRAINT `fk_friendships_friend` FOREIGN KEY (`friend_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_friendships_user` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '好友关系表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_info
-- ----------------------------
DROP TABLE IF EXISTS `user_info`;
CREATE TABLE `user_info`  (
  `UserID` bigint NOT NULL AUTO_INCREMENT,
  `UserProfilePic` longblob NULL,
  `Password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `LastLoginDate` timestamp NULL DEFAULT NULL,
  `creation_date` datetime(6) NULL DEFAULT NULL,
  `last_login_date` datetime(6) NULL DEFAULT NULL,
  `active_token` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '当前活跃的token',
  `token_created_at` datetime NULL DEFAULT NULL COMMENT 'token创建时间',
  `token_expires_at` datetime NULL DEFAULT NULL COMMENT 'token过期时间',
  `user_profile_pic` longblob NULL,
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `gender` enum('male','female','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '性别：male-男性, female-女性, other-其他',
  `bio` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '用户简介',
  `allow_stranger_view_dynamic` tinyint(1) NULL DEFAULT 1,
  `total_travel` int NULL DEFAULT NULL,
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `id_card_number` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `real_name_verified` tinyint(1) NULL DEFAULT NULL,
  `real_name_verified_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`UserID`) USING BTREE,
  INDEX `idx_number`(`Number` ASC) USING BTREE,
  INDEX `idx_active_token`(`active_token`(255) ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_notification
-- ----------------------------
DROP TABLE IF EXISTS `user_notification`;
CREATE TABLE `user_notification`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '通知ID',
  `receiver_id` bigint NOT NULL COMMENT '接收者用户ID（收到通知的用户）',
  `sender_id` bigint NOT NULL COMMENT '触发者用户ID（产生此通知的用户）',
  `sender_username` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '触发者用户名',
  `sender_avatar` longblob NULL COMMENT '触发者头像',
  `notification_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '通知类型：COMMENT(评论)、FAVORITE(收藏)、VIEW(浏览)',
  `post_id` bigint NOT NULL COMMENT '关联的帖子ID',
  `post_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '帖子标题',
  `post_cover_image` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `comment_id` bigint NULL DEFAULT NULL COMMENT '评论ID（仅评论通知有值）',
  `comment_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '评论内容（仅评论通知有值）',
  `is_read` tinyint(1) NULL DEFAULT 0 COMMENT '是否已读：0-未读，1-已读',
  `read_time` datetime NULL DEFAULT NULL COMMENT '阅读时间',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'active' COMMENT '通知状态：active(活跃)、deleted(已删除)',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否已删除（软删除）',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  `activity_id` bigint NULL DEFAULT NULL,
  `activity_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_receiver_id`(`receiver_id` ASC) USING BTREE,
  INDEX `idx_sender_id`(`sender_id` ASC) USING BTREE,
  INDEX `idx_notification_type`(`notification_type` ASC) USING BTREE,
  INDEX `idx_post_id`(`post_id` ASC) USING BTREE,
  INDEX `idx_is_read`(`is_read` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_receiver_read`(`receiver_id` ASC, `is_read` ASC) USING BTREE,
  INDEX `idx_receiver_type`(`receiver_id` ASC, `notification_type` ASC) USING BTREE,
  INDEX `idx_receiver_time`(`receiver_id` ASC, `created_time` ASC) USING BTREE,
  CONSTRAINT `user_notification_ibfk_1` FOREIGN KEY (`receiver_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_notification_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_notification_ibfk_3` FOREIGN KEY (`post_id`) REFERENCES `travel_post` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户通知表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_permissions
-- ----------------------------
DROP TABLE IF EXISTS `user_permissions`;
CREATE TABLE `user_permissions`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `permission_owner` bigint NOT NULL COMMENT '权限设置者的UserID（谁设置的权限）',
  `target_user` bigint NOT NULL COMMENT '被设置权限的用户UserID（对谁设置权限）',
  `permission_level` enum('chat_only','full_access') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'chat_only' COMMENT '权限级别：chat_only-仅聊天权限, full_access-完整权限',
  `can_view_profile` tinyint(1) NULL DEFAULT 0 COMMENT '是否可以查看详细资料（0-否, 1-是）',
  `can_view_moments` tinyint(1) NULL DEFAULT 0 COMMENT '是否可以查看朋友圈/动态（0-否, 1-是）',
  `can_view_status` tinyint(1) NULL DEFAULT 1 COMMENT '是否可以查看在线状态（0-否, 1-是）',
  `can_send_files` tinyint(1) NULL DEFAULT 1 COMMENT '是否可以发送文件（0-否, 1-是）',
  `can_voice_call` tinyint(1) NULL DEFAULT 0 COMMENT '是否可以语音通话（0-否, 1-是）',
  `can_video_call` tinyint(1) NULL DEFAULT 0 COMMENT '是否可以视频通话（0-否, 1-是）',
  `auto_accept_files` tinyint(1) NULL DEFAULT 0 COMMENT '是否自动接收文件（0-否, 1-是）',
  `message_verification` tinyint(1) NULL DEFAULT 0 COMMENT '是否需要消息验证（0-否, 1-是）',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_owner_target`(`permission_owner` ASC, `target_user` ASC) USING BTREE,
  INDEX `idx_permission_owner`(`permission_owner` ASC) USING BTREE,
  INDEX `idx_target_user`(`target_user` ASC) USING BTREE,
  INDEX `idx_permission_level`(`permission_level` ASC) USING BTREE,
  CONSTRAINT `fk_permissions_owner` FOREIGN KEY (`permission_owner`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_permissions_target` FOREIGN KEY (`target_user`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `chk_not_self_permission` CHECK (`permission_owner` <> `target_user`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户权限管理表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_post_comment
-- ----------------------------
DROP TABLE IF EXISTS `user_post_comment`;
CREATE TABLE `user_post_comment`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `post_id` bigint NOT NULL COMMENT '帖子ID（关联travel_post表）',
  `user_id` bigint NOT NULL COMMENT '评论用户ID',
  `parent_comment_id` bigint NULL DEFAULT NULL COMMENT '父评论ID（用于回复）',
  `comment_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `comment_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '评论图片（JSON格式）',
  `is_author_reply` tinyint(1) NULL DEFAULT 0 COMMENT '是否为作者回复',
  `like_count` int NULL DEFAULT 0 COMMENT '点赞数',
  `reply_count` int NULL DEFAULT 0 COMMENT '回复数',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'normal' COMMENT '评论状态：normal/hidden/deleted',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_post`(`post_id` ASC) USING BTREE,
  INDEX `idx_user`(`user_id` ASC) USING BTREE,
  INDEX `idx_parent`(`parent_comment_id` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  CONSTRAINT `user_post_comment_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `travel_post` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_post_comment_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_post_comment_ibfk_3` FOREIGN KEY (`parent_comment_id`) REFERENCES `user_post_comment` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '帖子评论表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_post_comment_report
-- ----------------------------
DROP TABLE IF EXISTS `user_post_comment_report`;
CREATE TABLE `user_post_comment_report`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '评论举报记录ID',
  `comment_id` bigint NOT NULL COMMENT '被举报评论ID（关联 user_post_comment 表）',
  `post_id` bigint NOT NULL COMMENT '被举报评论所属帖子ID（关联 travel_post 表）',
  `reporter_id` bigint NOT NULL COMMENT '举报用户ID（关联 user_info 表主键 UserID）',
  `reported_user_id` bigint NOT NULL COMMENT '被举报评论作者用户ID（关联 user_info 表主键 UserID）',
  `report_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '举报类型：spam(垃圾信息)、inappropriate(不当内容)、harassment(骚扰)等',
  `report_reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '举报理由',
  `report_evidence` json NULL COMMENT '举报证据（截图、评论快照等，JSON格式）',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'pending' COMMENT '处理状态：pending(待处理)、processing(处理中)、resolved(已解决)、rejected(已驳回)',
  `handler_id` bigint NULL DEFAULT NULL COMMENT '处理管理员ID（关联 administrator_info.adminid）',
  `handle_result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '处理结果说明',
  `handle_time` datetime NULL DEFAULT NULL COMMENT '处理时间',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '举报时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_comment_id`(`comment_id` ASC) USING BTREE,
  INDEX `idx_post_id`(`post_id` ASC) USING BTREE,
  INDEX `idx_reporter_id`(`reporter_id` ASC) USING BTREE,
  INDEX `idx_reported_user_id`(`reported_user_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `user_post_comment_report_ibfk_5`(`handler_id` ASC) USING BTREE,
  CONSTRAINT `user_post_comment_report_ibfk_1` FOREIGN KEY (`comment_id`) REFERENCES `user_post_comment` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_post_comment_report_ibfk_2` FOREIGN KEY (`post_id`) REFERENCES `travel_post` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_post_comment_report_ibfk_3` FOREIGN KEY (`reporter_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_post_comment_report_ibfk_4` FOREIGN KEY (`reported_user_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_post_comment_report_ibfk_5` FOREIGN KEY (`handler_id`) REFERENCES `administrator_info` (`adminid`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '帖子评论举报表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_post_draft
-- ----------------------------
DROP TABLE IF EXISTS `user_post_draft`;
CREATE TABLE `user_post_draft`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '草稿ID',
  `publisher_id` bigint NOT NULL COMMENT '发布者用户ID',
  `draft_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '草稿标题',
  `draft_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '草稿内容',
  `draft_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '完整草稿数据（JSON格式）',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `auto_save_time` datetime NULL DEFAULT NULL COMMENT '自动保存时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_publisher`(`publisher_id` ASC) USING BTREE,
  INDEX `idx_updated_time`(`updated_time` ASC) USING BTREE,
  CONSTRAINT `user_post_draft_ibfk_1` FOREIGN KEY (`publisher_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 110 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户帖子草稿表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_post_like
-- ----------------------------
DROP TABLE IF EXISTS `user_post_like`;
CREATE TABLE `user_post_like`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '点赞ID',
  `post_id` bigint NOT NULL COMMENT '帖子ID（关联travel_post表）',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `like_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'like' COMMENT '点赞类型：like/love/wow等',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '点赞时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_post_user`(`post_id` ASC, `user_id` ASC) USING BTREE,
  INDEX `idx_user`(`user_id` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  CONSTRAINT `user_post_like_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `travel_post` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_post_like_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '帖子点赞表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_post_report
-- ----------------------------
DROP TABLE IF EXISTS `user_post_report`;
CREATE TABLE `user_post_report`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '举报记录ID',
  `post_id` bigint NOT NULL COMMENT '被举报帖子ID',
  `reporter_id` bigint NOT NULL COMMENT '举报用户ID',
  `report_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '举报类型：spam(垃圾信息)、inappropriate(不当内容)、copyright(版权问题)、fake(虚假信息)等',
  `report_reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '举报理由',
  `report_evidence` json NULL COMMENT '举报证据（截图等）',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'pending' COMMENT '处理状态：pending(待处理)、processing(处理中)、resolved(已解决)、rejected(已驳回)',
  `handler_id` bigint NULL DEFAULT NULL COMMENT '处理人员ID',
  `handle_result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '处理结果',
  `handle_time` datetime NULL DEFAULT NULL COMMENT '处理时间',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '举报时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_post_id`(`post_id` ASC) USING BTREE,
  INDEX `idx_reporter_id`(`reporter_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '帖子举报表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_post_share
-- ----------------------------
DROP TABLE IF EXISTS `user_post_share`;
CREATE TABLE `user_post_share`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分享记录ID',
  `post_id` bigint NOT NULL COMMENT '帖子ID',
  `user_id` bigint NOT NULL COMMENT '分享用户ID',
  `share_platform` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '分享平台：wechat(微信)、weibo(微博)、qq、link(链接)等',
  `share_content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '分享时的文案',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '分享时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_post_id`(`post_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_platform`(`share_platform` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '帖子分享记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_post_view
-- ----------------------------
DROP TABLE IF EXISTS `user_post_view`;
CREATE TABLE `user_post_view`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '浏览记录ID',
  `post_id` bigint NOT NULL COMMENT '帖子ID',
  `user_id` bigint NULL DEFAULT NULL COMMENT '浏览用户ID（未登录用户为NULL）',
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'IP地址',
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '用户代理信息',
  `view_duration` int NULL DEFAULT NULL COMMENT '浏览时长（秒）',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '浏览时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_post_id`(`post_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  INDEX `idx_ip_address`(`ip_address` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '帖子浏览记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_report
-- ----------------------------
DROP TABLE IF EXISTS `user_report`;
CREATE TABLE `user_report`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '举报记录ID',
  `reported_user_id` bigint NOT NULL COMMENT '被举报用户ID（user_info.UserID）',
  `reporter_id` bigint NOT NULL COMMENT '举报人用户ID（user_info.UserID）',
  `report_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '举报类型：spam(垃圾信息)、abuse(辱骂)、fraud(欺诈)、porn(涉黄)、harassment(骚扰)、other(其他)等',
  `report_reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '详细举报理由',
  `report_evidence` json NULL COMMENT '举报证据（截图、链接等，JSON数组）',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'pending' COMMENT '处理状态：pending(待处理)、processing(处理中)、resolved(已解决)、rejected(已驳回)',
  `handler_id` bigint NULL DEFAULT NULL COMMENT '处理人员ID（管理员）',
  `handle_result` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '处理结果说明',
  `handle_time` datetime NULL DEFAULT NULL COMMENT '处理时间',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '举报时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '记录更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_reported_user_id`(`reported_user_id` ASC) USING BTREE,
  INDEX `idx_reporter_id`(`reporter_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_created_time`(`created_time` ASC) USING BTREE,
  CONSTRAINT `fk_user_report_reported_user` FOREIGN KEY (`reported_user_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_user_report_reporter` FOREIGN KEY (`reporter_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户举报表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_travel_post
-- ----------------------------
DROP TABLE IF EXISTS `user_travel_post`;
CREATE TABLE `user_travel_post`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `travel_post_id` bigint NOT NULL COMMENT '关联的travel_post表ID',
  `publisher_id` bigint NOT NULL COMMENT '发布者用户ID',
  `publisher_nickname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '发布者昵称',
  `publisher_avatar_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '发布者头像URL',
  `user_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'active' COMMENT '用户对此帖子的状态：active/hidden/deleted/draft/published',
  `is_original` tinyint(1) NULL DEFAULT 1 COMMENT '是否原创',
  `user_notes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '用户对此帖子的私人备注',
  `user_tags` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户自定义标签',
  `is_pinned` tinyint(1) NULL DEFAULT 0 COMMENT '用户是否置顶此帖子',
  `user_category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户自定义分类',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `user_published_time` datetime NULL DEFAULT NULL COMMENT '用户发布时间',
  `user_deleted_time` datetime NULL DEFAULT NULL COMMENT '用户删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_travel_post_publisher`(`travel_post_id` ASC, `publisher_id` ASC) USING BTREE,
  INDEX `idx_publisher_status`(`publisher_id` ASC, `user_status` ASC) USING BTREE,
  INDEX `idx_published_time`(`user_published_time` ASC) USING BTREE,
  CONSTRAINT `user_travel_post_ibfk_1` FOREIGN KEY (`travel_post_id`) REFERENCES `travel_post` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `user_travel_post_ibfk_2` FOREIGN KEY (`publisher_id`) REFERENCES `user_info` (`UserID`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户帖子关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_travel_post_backup
-- ----------------------------
DROP TABLE IF EXISTS `user_travel_post_backup`;
CREATE TABLE `user_travel_post_backup`  (
  `id` bigint NOT NULL DEFAULT 0 COMMENT '帖子ID',
  `publisher_id` bigint NOT NULL COMMENT '发布者用户ID（关联user_info表的UserID）',
  `publisher_nickname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '发布者昵称（冗余存储）',
  `publisher_avatar_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '发布者头像URL（冗余存储）',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子标题',
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '帖子摘要/简介',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子完整内容（富文本/Markdown）',
  `content_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'richtext' COMMENT '内容类型：richtext(富文本)、markdown、plain_text',
  `post_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'travel_note' COMMENT '帖子类型：travel_note(游记)、strategy(攻略)、photo_share(照片分享)、video_share(视频分享)、qa(问答)',
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '帖子分类：domestic(国内)、international(国际)、city_walk(城市漫步)、adventure(探险)等',
  `cover_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '封面图片URL',
  `images` json NULL COMMENT '图片集合（JSON数组）',
  `videos` json NULL COMMENT '视频集合（JSON数组）',
  `attachments` json NULL COMMENT '附件信息（PDF、文档等）',
  `destination_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '目的地名称',
  `destination_city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '目的地城市',
  `destination_province` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '目的地省份',
  `destination_country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'China' COMMENT '目的地国家',
  `locations` json NULL COMMENT '具体位置信息（景点坐标等）',
  `travel_start_date` date NULL DEFAULT NULL COMMENT '旅行开始日期',
  `travel_end_date` date NULL DEFAULT NULL COMMENT '旅行结束日期',
  `travel_days` int NULL DEFAULT NULL COMMENT '旅行天数',
  `travel_budget` decimal(10, 2) NULL DEFAULT NULL COMMENT '旅行预算',
  `actual_cost` decimal(10, 2) NULL DEFAULT NULL COMMENT '实际花费',
  `travel_season` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '旅行季节：spring(春季)、summer(夏季)、autumn(秋季)、winter(冬季)',
  `travel_style` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '旅行风格：backpack(背包客)、luxury(豪华游)、family(家庭游)、couple(情侣游)、solo(独自旅行)',
  `companion_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '同行人类型：solo(独自)、couple(情侣)、family(家庭)、friends(朋友)、group(团队)',
  `tags` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '标签（用逗号分隔）',
  `keywords` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '关键词（用于搜索）',
  `view_count` int NULL DEFAULT 0 COMMENT '浏览量',
  `like_count` int NULL DEFAULT 0 COMMENT '点赞数',
  `comment_count` int NULL DEFAULT 0 COMMENT '评论数',
  `share_count` int NULL DEFAULT 0 COMMENT '分享数',
  `favorite_count` int NULL DEFAULT 0 COMMENT '收藏数',
  `rating` decimal(3, 1) NULL DEFAULT 0.0 COMMENT '评分（1.0-5.0）',
  `rating_count` int NULL DEFAULT 0 COMMENT '评分人数',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'draft' COMMENT '帖子状态：draft(草稿)、published(已发布)、hidden(隐藏)、deleted(已删除)',
  `is_featured` tinyint(1) NULL DEFAULT 0 COMMENT '是否精选',
  `is_top` tinyint(1) NULL DEFAULT 0 COMMENT '是否置顶',
  `is_original` tinyint(1) NULL DEFAULT 1 COMMENT '是否原创',
  `is_public` tinyint(1) NULL DEFAULT 1 COMMENT '是否公开',
  `audit_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'pending' COMMENT '审核状态：pending(待审核)、approved(已通过)、rejected(已拒绝)',
  `audit_time` datetime NULL DEFAULT NULL COMMENT '审核时间',
  `audit_reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '审核意见',
  `auditor_id` bigint NULL DEFAULT NULL COMMENT '审核员ID',
  `seo_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'SEO标题',
  `seo_description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'SEO描述',
  `seo_keywords` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'SEO关键词',
  `allow_comments` tinyint(1) NULL DEFAULT 1 COMMENT '是否允许评论',
  `allow_shares` tinyint(1) NULL DEFAULT 1 COMMENT '是否允许分享',
  `copyright_info` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '版权信息',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `published_time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  `deleted_time` datetime NULL DEFAULT NULL COMMENT '删除时间'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- View structure for v_user_center_detail
-- ----------------------------
DROP VIEW IF EXISTS `v_user_center_detail`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_user_center_detail` AS select `uc`.`id` AS `id`,`uc`.`user_id` AS `user_id`,`ui`.`username` AS `username`,`ui`.`Number` AS `phone`,`ui`.`user_profile_pic` AS `avatar`,`uc`.`nickname` AS `nickname`,`uc`.`real_name` AS `real_name`,`uc`.`gender` AS `gender`,`uc`.`birthday` AS `birthday`,`uc`.`bio` AS `bio`,`uc`.`location` AS `location`,`uc`.`hometown` AS `hometown`,`uc`.`occupation` AS `occupation`,`uc`.`interests` AS `interests`,`uc`.`travel_style` AS `travel_style`,`uc`.`favorite_destinations` AS `favorite_destinations`,`uc`.`post_count` AS `post_count`,`uc`.`published_post_count` AS `published_post_count`,`uc`.`draft_post_count` AS `draft_post_count`,`uc`.`attraction_favorite_count` AS `attraction_favorite_count`,`uc`.`route_favorite_count` AS `route_favorite_count`,`uc`.`post_favorite_count` AS `post_favorite_count`,`uc`.`route_history_count` AS `route_history_count`,`uc`.`total_likes_received` AS `total_likes_received`,`uc`.`total_comments_received` AS `total_comments_received`,`uc`.`total_views_received` AS `total_views_received`,`uc`.`level` AS `level`,`uc`.`experience_points` AS `experience_points`,`uc`.`cover_image` AS `cover_image`,`uc`.`created_time` AS `created_time`,`uc`.`updated_time` AS `updated_time`,`uc`.`last_active_time` AS `last_active_time`,`ui`.`LastLoginDate` AS `last_login_time` from (`user_center` `uc` left join `user_info` `ui` on((`uc`.`user_id` = `ui`.`UserID`)));

-- ----------------------------
-- Procedure structure for update_user_center_statistics
-- ----------------------------
DROP PROCEDURE IF EXISTS `update_user_center_statistics`;
delimiter ;;
CREATE PROCEDURE `update_user_center_statistics`(IN p_user_id BIGINT)
BEGIN
  UPDATE `user_center` SET
    -- 帖子统计
    `post_count` = (
      SELECT COUNT(*) FROM `travel_post` 
      WHERE `publisher_id` = p_user_id AND `status` != 'deleted'
    ),
    `published_post_count` = (
      SELECT COUNT(*) FROM `travel_post` 
      WHERE `publisher_id` = p_user_id AND `status` = 'published'
    ),
    `draft_post_count` = (
      SELECT COUNT(*) FROM `travel_post` 
      WHERE `publisher_id` = p_user_id AND `status` = 'draft'
    ),
    -- 收藏统计
    `attraction_favorite_count` = (
      SELECT COUNT(*) FROM `attraction_favorite` 
      WHERE `user_id` = p_user_id AND (`is_valid` = 1 OR `is_valid` IS NULL)
    ),
    `route_favorite_count` = (
      SELECT COUNT(*) FROM `route_favorite` 
      WHERE `user_id` = p_user_id AND `is_valid` = 1
    ),
    `post_favorite_count` = (
      SELECT COUNT(*) FROM `travel_post_favorite` 
      WHERE `user_id` = p_user_id AND `status` = 'active' AND `is_deleted` = 0
    ),
    -- 路线历史统计
    `route_history_count` = (
      SELECT COUNT(*) FROM `route_history` 
      WHERE `user_id` = p_user_id
    ),
    -- 收到的互动统计
    `total_likes_received` = (
      SELECT COALESCE(SUM(`like_count`), 0) FROM `travel_post` 
      WHERE `publisher_id` = p_user_id AND `status` = 'published'
    ),
    `total_comments_received` = (
      SELECT COALESCE(SUM(`comment_count`), 0) FROM `travel_post` 
      WHERE `publisher_id` = p_user_id AND `status` = 'published'
    ),
    `total_views_received` = (
      SELECT COALESCE(SUM(`view_count`), 0) FROM `travel_post` 
      WHERE `publisher_id` = p_user_id AND `status` = 'published'
    ),
    -- 更新时间
    `last_statistics_update` = NOW()
  WHERE `user_id` = p_user_id;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table activity_participants
-- ----------------------------
DROP TRIGGER IF EXISTS `tr_update_participant_count_insert`;
delimiter ;;
CREATE TRIGGER `tr_update_participant_count_insert` AFTER INSERT ON `activity_participants` FOR EACH ROW BEGIN
    UPDATE `activities` SET 
        `current_participants` = (
            SELECT COUNT(*) FROM `activity_participants` 
            WHERE `activity_id` = NEW.`activity_id` AND `status` IN ('approved', 'attended')
        )
    WHERE `id` = NEW.`activity_id`;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table activity_participants
-- ----------------------------
DROP TRIGGER IF EXISTS `tr_update_participant_count_update`;
delimiter ;;
CREATE TRIGGER `tr_update_participant_count_update` AFTER UPDATE ON `activity_participants` FOR EACH ROW BEGIN
    UPDATE `activities` SET 
        `current_participants` = (
            SELECT COUNT(*) FROM `activity_participants` 
            WHERE `activity_id` = NEW.`activity_id` AND `status` IN ('approved', 'attended')
        )
    WHERE `id` = NEW.`activity_id`;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table activity_participants
-- ----------------------------
DROP TRIGGER IF EXISTS `tr_update_participant_count_delete`;
delimiter ;;
CREATE TRIGGER `tr_update_participant_count_delete` AFTER DELETE ON `activity_participants` FOR EACH ROW BEGIN
    UPDATE `activities` SET 
        `current_participants` = (
            SELECT COUNT(*) FROM `activity_participants` 
            WHERE `activity_id` = OLD.`activity_id` AND `status` IN ('approved', 'attended')
        )
    WHERE `id` = OLD.`activity_id`;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table attraction_favorite
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_update_user_center_on_attraction_favorite`;
delimiter ;;
CREATE TRIGGER `trg_update_user_center_on_attraction_favorite` AFTER INSERT ON `attraction_favorite` FOR EACH ROW BEGIN
  UPDATE `user_center` 
  SET `attraction_favorite_count` = `attraction_favorite_count` + 1,
      `last_statistics_update` = NOW()
  WHERE `user_id` = NEW.`user_id`;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table group_members
-- ----------------------------
DROP TRIGGER IF EXISTS `tr_group_member_insert`;
delimiter ;;
CREATE TRIGGER `tr_group_member_insert` AFTER INSERT ON `group_members` FOR EACH ROW BEGIN
    IF NEW.member_status = 'active' THEN
        UPDATE `group_chats` 
        SET `current_members` = (
            SELECT COUNT(*) FROM `group_members` 
            WHERE `group_id` = NEW.`group_id` AND `member_status` = 'active'
        )
        WHERE `group_id` = NEW.`group_id`;
    END IF;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table group_members
-- ----------------------------
DROP TRIGGER IF EXISTS `tr_group_member_update`;
delimiter ;;
CREATE TRIGGER `tr_group_member_update` AFTER UPDATE ON `group_members` FOR EACH ROW BEGIN
    UPDATE `group_chats` 
    SET `current_members` = (
        SELECT COUNT(*) FROM `group_members` 
        WHERE `group_id` = NEW.`group_id` AND `member_status` = 'active'
    )
    WHERE `group_id` = NEW.`group_id`;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table group_members
-- ----------------------------
DROP TRIGGER IF EXISTS `tr_group_member_delete`;
delimiter ;;
CREATE TRIGGER `tr_group_member_delete` AFTER DELETE ON `group_members` FOR EACH ROW BEGIN
    UPDATE `group_chats` 
    SET `current_members` = (
        SELECT COUNT(*) FROM `group_members` 
        WHERE `group_id` = OLD.`group_id` AND `member_status` = 'active'
    )
    WHERE `group_id` = OLD.`group_id`;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table route_favorite
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_update_user_center_on_route_favorite`;
delimiter ;;
CREATE TRIGGER `trg_update_user_center_on_route_favorite` AFTER INSERT ON `route_favorite` FOR EACH ROW BEGIN
  UPDATE `user_center` 
  SET `route_favorite_count` = `route_favorite_count` + 1,
      `last_statistics_update` = NOW()
  WHERE `user_id` = NEW.`user_id`;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table travel_post
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_update_user_center_on_post_insert`;
delimiter ;;
CREATE TRIGGER `trg_update_user_center_on_post_insert` AFTER INSERT ON `travel_post` FOR EACH ROW BEGIN
  CALL `update_user_center_statistics`(NEW.`publisher_id`);
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table travel_post
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_update_user_center_on_post_update`;
delimiter ;;
CREATE TRIGGER `trg_update_user_center_on_post_update` AFTER UPDATE ON `travel_post` FOR EACH ROW BEGIN
  IF OLD.`publisher_id` != NEW.`publisher_id` OR 
     OLD.`status` != NEW.`status` OR 
     OLD.`like_count` != NEW.`like_count` OR 
     OLD.`comment_count` != NEW.`comment_count` OR 
     OLD.`view_count` != NEW.`view_count` THEN
    CALL `update_user_center_statistics`(NEW.`publisher_id`);
    IF OLD.`publisher_id` != NEW.`publisher_id` THEN
      CALL `update_user_center_statistics`(OLD.`publisher_id`);
    END IF;
  END IF;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table travel_post
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_update_user_center_on_post_delete`;
delimiter ;;
CREATE TRIGGER `trg_update_user_center_on_post_delete` AFTER DELETE ON `travel_post` FOR EACH ROW BEGIN
  CALL `update_user_center_statistics`(OLD.`publisher_id`);
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table travel_post_favorite
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_update_user_center_on_post_favorite`;
delimiter ;;
CREATE TRIGGER `trg_update_user_center_on_post_favorite` AFTER INSERT ON `travel_post_favorite` FOR EACH ROW BEGIN
  UPDATE `user_center` 
  SET `post_favorite_count` = `post_favorite_count` + 1,
      `last_statistics_update` = NOW()
  WHERE `user_id` = NEW.`user_id`;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table travel_post_media
-- ----------------------------
DROP TRIGGER IF EXISTS `tr_update_media_stats_on_insert`;
delimiter ;;
CREATE TRIGGER `tr_update_media_stats_on_insert` AFTER INSERT ON `travel_post_media` FOR EACH ROW BEGIN
    UPDATE `travel_post` SET 
        `media_count` = (SELECT COUNT(*) FROM `travel_post_media` WHERE `post_id` = NEW.`post_id`),
        `image_count` = (SELECT COUNT(*) FROM `travel_post_media` WHERE `post_id` = NEW.`post_id` AND `media_type` = 'image'),
        `video_count` = (SELECT COUNT(*) FROM `travel_post_media` WHERE `post_id` = NEW.`post_id` AND `media_type` = 'video'),
        `audio_count` = (SELECT COUNT(*) FROM `travel_post_media` WHERE `post_id` = NEW.`post_id` AND `media_type` = 'audio'),
        `total_media_size` = (SELECT COALESCE(SUM(`file_size`), 0) FROM `travel_post_media` WHERE `post_id` = NEW.`post_id`)
    WHERE `id` = NEW.`post_id`;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table travel_post_media
-- ----------------------------
DROP TRIGGER IF EXISTS `tr_update_media_stats_on_delete`;
delimiter ;;
CREATE TRIGGER `tr_update_media_stats_on_delete` AFTER DELETE ON `travel_post_media` FOR EACH ROW BEGIN
    UPDATE `travel_post` SET 
        `media_count` = (SELECT COUNT(*) FROM `travel_post_media` WHERE `post_id` = OLD.`post_id`),
        `image_count` = (SELECT COUNT(*) FROM `travel_post_media` WHERE `post_id` = OLD.`post_id` AND `media_type` = 'image'),
        `video_count` = (SELECT COUNT(*) FROM `travel_post_media` WHERE `post_id` = OLD.`post_id` AND `media_type` = 'video'),
        `audio_count` = (SELECT COUNT(*) FROM `travel_post_media` WHERE `post_id` = OLD.`post_id` AND `media_type` = 'audio'),
        `total_media_size` = (SELECT COALESCE(SUM(`file_size`), 0) FROM `travel_post_media` WHERE `post_id` = OLD.`post_id`)
    WHERE `id` = OLD.`post_id`;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table user_permissions
-- ----------------------------
DROP TRIGGER IF EXISTS `tr_insert_permission_details`;
delimiter ;;
CREATE TRIGGER `tr_insert_permission_details` BEFORE INSERT ON `user_permissions` FOR EACH ROW BEGIN
    -- 如果设置为仅聊天权限，则关闭大部分权限
    IF NEW.permission_level = 'chat_only' THEN
        SET NEW.can_view_profile = 0;
        SET NEW.can_view_moments = 0;
        SET NEW.can_voice_call = 0;
        SET NEW.can_video_call = 0;
        SET NEW.auto_accept_files = 0;
    END IF;
    
    -- 如果设置为完整权限，则开启大部分权限
    IF NEW.permission_level = 'full_access' THEN
        SET NEW.can_view_profile = 1;
        SET NEW.can_view_moments = 1;
        SET NEW.can_voice_call = 1;
        SET NEW.can_video_call = 1;
        SET NEW.auto_accept_files = 1;
    END IF;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table user_permissions
-- ----------------------------
DROP TRIGGER IF EXISTS `tr_update_permission_details`;
delimiter ;;
CREATE TRIGGER `tr_update_permission_details` BEFORE UPDATE ON `user_permissions` FOR EACH ROW BEGIN
    -- 如果设置为仅聊天权限，则关闭大部分权限
    IF NEW.permission_level = 'chat_only' THEN
        SET NEW.can_view_profile = 0;
        SET NEW.can_view_moments = 0;
        SET NEW.can_voice_call = 0;
        SET NEW.can_video_call = 0;
        SET NEW.auto_accept_files = 0;
    END IF;
    
    -- 如果设置为完整权限，则开启大部分权限
    IF NEW.permission_level = 'full_access' THEN
        SET NEW.can_view_profile = 1;
        SET NEW.can_view_moments = 1;
        SET NEW.can_voice_call = 1;
        SET NEW.can_video_call = 1;
        SET NEW.auto_accept_files = 1;
    END IF;
END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
