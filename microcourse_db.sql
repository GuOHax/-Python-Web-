/*
 Navicat Premium Dump SQL

 Source Server         : Guo
 Source Server Type    : MySQL
 Source Server Version : 80045 (8.0.45)
 Source Host           : localhost:3306
 Source Schema         : microcourse_db

 Target Server Type    : MySQL
 Target Server Version : 80045 (8.0.45)
 File Encoding         : 65001

 Date: 15/06/2026 03:17:43
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for accounts_emailverificationcode
-- ----------------------------
DROP TABLE IF EXISTS `accounts_emailverificationcode`;
CREATE TABLE `accounts_emailverificationcode`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `purpose` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_used` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `accounts_em_email_37fcb3_idx`(`email` ASC, `purpose` ASC, `created_at` DESC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of accounts_emailverificationcode
-- ----------------------------

-- ----------------------------
-- Table structure for accounts_user
-- ----------------------------
DROP TABLE IF EXISTS `accounts_user`;
CREATE TABLE `accounts_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `password` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) NULL DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `role` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `bio` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of accounts_user
-- ----------------------------
INSERT INTO `accounts_user` VALUES (1, 'pbkdf2_sha256$600000$Dhhzx8cSqAtfwzCJWV6Cpx$Ct8Sdx3vYOEyGLIoGEOdxSiDk4h1M49jc9d3dxBQm3s=', '2026-05-15 11:15:12.866909', 1, 'admin', '系统管理员', '', 'admin@example.com', 1, '2026-04-05 10:20:19.012434', 'admin', '', '', '', 1, '2026-04-05 10:20:19.269477', '2026-04-05 10:20:19.269477');
INSERT INTO `accounts_user` VALUES (2, 'pbkdf2_sha256$600000$IkVhmX5XRwz9JFU3kaybxV$BHxUTJgaV/V7otRJ2RUuszL7j3h2hsEU/Og5QmzbE44=', '2026-05-15 14:06:05.191149', 0, 'teacher1', '张老师', '', 'teacher1@example.com', 0, '2026-04-05 10:20:19.736763', 'teacher', '', '资深编程教师，从事教育工作10年。', '', 1, '2026-04-05 10:20:19.997712', '2026-04-05 10:20:19.997712');
INSERT INTO `accounts_user` VALUES (3, 'pbkdf2_sha256$600000$TdydpNgSKyN18ADHAe5NQu$420aRc0nARQW2VTDLN39Po7mPXAhJ5Z73qTD/ZitOEU=', '2026-05-14 03:44:04.059203', 0, 'student1', '李同学', '', 'student1@example.com', 0, '2026-04-05 10:20:20.025711', 'student', '', '', '', 1, '2026-04-05 10:20:20.282017', '2026-04-05 10:20:20.282017');
INSERT INTO `accounts_user` VALUES (4, 'pbkdf2_sha256$600000$jxSANtxQbaplY6kZ63bBhc$0yFgGOKDKcSpMsGXAkdAq7ilNjtHv6XXApAa5ItIEfU=', NULL, 0, 'teacher2', '李老师', '', 'teacher2@example.com', 0, '2026-04-05 11:20:14.512456', 'teacher', '', '全栈开发工程师，前端技术专家，8年Web开发经验。', '', 1, '2026-04-05 11:20:14.973561', '2026-04-05 11:20:14.973561');
INSERT INTO `accounts_user` VALUES (5, 'pbkdf2_sha256$600000$u5ATfxCV0uJSb6Irith8qX$DeqmWXpRsmvMVJ9SmsF5tek5ee/f/H8oIQSagbPanFU=', NULL, 0, 'teacher3', '王老师', '', 'teacher3@example.com', 0, '2026-04-05 11:20:15.166445', 'teacher', '', '数据库架构师，MySQL/Redis深入研究者。', '', 1, '2026-04-05 11:20:15.418033', '2026-04-05 11:20:15.418033');
INSERT INTO `accounts_user` VALUES (6, 'pbkdf2_sha256$600000$AFEpAdF5HiHmcF5fZEwsBn$H6/BQ/TsCyLRSS82BH5yvg9z5NoP1QG3Kmsr9Tze0cc=', NULL, 0, 'student2', '王芳', '', 'student2@example.com', 0, '2026-04-05 11:24:55.406129', 'student', '', '', '', 1, '2026-04-05 11:24:55.666331', '2026-04-05 11:24:55.666331');
INSERT INTO `accounts_user` VALUES (7, 'pbkdf2_sha256$600000$WmlRrpzSTo6ejMPp9VvDmA$z4qPNRaj0dpbEpyqmq2fNdv2Q4u6mEIy8ky4N6gfJas=', NULL, 0, 'student3', '张伟', '', 'student3@example.com', 0, '2026-04-05 11:24:55.695660', 'student', '', '', '', 1, '2026-04-05 11:24:55.951420', '2026-04-05 11:24:55.951420');
INSERT INTO `accounts_user` VALUES (8, 'pbkdf2_sha256$600000$mMfATY4nSIyZQoSqlnuNqz$pQsSbJnSx8nFoPgSeQ+zLbuzEUSVYGQO3ut5dXr3k8A=', NULL, 0, 'student4', '陈静', '', 'student4@example.com', 0, '2026-04-05 11:24:55.978987', 'student', '', '', '', 1, '2026-04-05 11:24:56.253641', '2026-04-05 11:24:56.253641');
INSERT INTO `accounts_user` VALUES (9, 'pbkdf2_sha256$600000$2bUmcu9EBDdrbdXdyTXwxo$LYAx4Be3QuoBicl0XAssJpH4O/ef5WWwUCXsNOzmlsM=', NULL, 0, 'student5', '刘洋', '', 'student5@example.com', 0, '2026-04-05 11:24:56.277421', 'student', '', '', '', 1, '2026-04-05 11:24:56.535410', '2026-04-05 11:24:56.535410');
INSERT INTO `accounts_user` VALUES (10, 'pbkdf2_sha256$600000$AcrQLlK6AThftU6mdOrLBh$yXQwq+Dn6C7QbqNwO2tFFc6Ccs2IYGfoQi+Qm0TM5KY=', NULL, 0, 'student6', '赵雪', '', 'student6@example.com', 0, '2026-04-05 11:24:56.562301', 'student', '', '', '', 1, '2026-04-05 11:24:56.823430', '2026-04-05 11:24:56.823430');
INSERT INTO `accounts_user` VALUES (11, 'pbkdf2_sha256$600000$Llsyc9HwyQzMAZXcWKkxZS$AzwTEOssaVrBM15L7U1WJ11ozXF2Hh5J7gJEOh05uac=', NULL, 0, 'student7', '孙强', '', 'student7@example.com', 0, '2026-04-05 11:24:56.851202', 'student', '', '', '', 1, '2026-04-05 11:24:57.106736', '2026-04-05 11:24:57.106736');
INSERT INTO `accounts_user` VALUES (12, 'pbkdf2_sha256$600000$C1G7hKNd3evN1MgiU3vDuy$5KXfWpoXUWF2Utp2XeZgZ9okXRfvShE5qhCOM0rmFWo=', NULL, 0, 'student8', '周婷', '', 'student8@example.com', 0, '2026-04-05 11:24:57.131402', 'student', '', '', '', 1, '2026-04-05 11:24:57.390980', '2026-04-05 11:24:57.390980');

-- ----------------------------
-- Table structure for accounts_user_groups
-- ----------------------------
DROP TABLE IF EXISTS `accounts_user_groups`;
CREATE TABLE `accounts_user_groups`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `accounts_user_groups_user_id_group_id_59c0b32f_uniq`(`user_id` ASC, `group_id` ASC) USING BTREE,
  INDEX `accounts_user_groups_group_id_bd11a704_fk_auth_group_id`(`group_id` ASC) USING BTREE,
  CONSTRAINT `accounts_user_groups_group_id_bd11a704_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `accounts_user_groups_user_id_52b62117_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of accounts_user_groups
-- ----------------------------

-- ----------------------------
-- Table structure for accounts_user_user_permissions
-- ----------------------------
DROP TABLE IF EXISTS `accounts_user_user_permissions`;
CREATE TABLE `accounts_user_user_permissions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `accounts_user_user_permi_user_id_permission_id_2ab516c2_uniq`(`user_id` ASC, `permission_id` ASC) USING BTREE,
  INDEX `accounts_user_user_p_permission_id_113bb443_fk_auth_perm`(`permission_id` ASC) USING BTREE,
  CONSTRAINT `accounts_user_user_p_permission_id_113bb443_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `accounts_user_user_p_user_id_e4f0a161_fk_accounts_` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of accounts_user_user_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for auth_group
-- ----------------------------
DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE `auth_group`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auth_group
-- ----------------------------

-- ----------------------------
-- Table structure for auth_group_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE `auth_group_permissions`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_group_permissions_group_id_permission_id_0cd325b0_uniq`(`group_id` ASC, `permission_id` ASC) USING BTREE,
  INDEX `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm`(`permission_id` ASC) USING BTREE,
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auth_group_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for auth_permission
-- ----------------------------
DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE `auth_permission`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `auth_permission_content_type_id_codename_01ab375a_uniq`(`content_type_id` ASC, `codename` ASC) USING BTREE,
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 73 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of auth_permission
-- ----------------------------
INSERT INTO `auth_permission` VALUES (1, 'Can add log entry', 1, 'add_logentry');
INSERT INTO `auth_permission` VALUES (2, 'Can change log entry', 1, 'change_logentry');
INSERT INTO `auth_permission` VALUES (3, 'Can delete log entry', 1, 'delete_logentry');
INSERT INTO `auth_permission` VALUES (4, 'Can view log entry', 1, 'view_logentry');
INSERT INTO `auth_permission` VALUES (5, 'Can add permission', 2, 'add_permission');
INSERT INTO `auth_permission` VALUES (6, 'Can change permission', 2, 'change_permission');
INSERT INTO `auth_permission` VALUES (7, 'Can delete permission', 2, 'delete_permission');
INSERT INTO `auth_permission` VALUES (8, 'Can view permission', 2, 'view_permission');
INSERT INTO `auth_permission` VALUES (9, 'Can add group', 3, 'add_group');
INSERT INTO `auth_permission` VALUES (10, 'Can change group', 3, 'change_group');
INSERT INTO `auth_permission` VALUES (11, 'Can delete group', 3, 'delete_group');
INSERT INTO `auth_permission` VALUES (12, 'Can view group', 3, 'view_group');
INSERT INTO `auth_permission` VALUES (13, 'Can add content type', 4, 'add_contenttype');
INSERT INTO `auth_permission` VALUES (14, 'Can change content type', 4, 'change_contenttype');
INSERT INTO `auth_permission` VALUES (15, 'Can delete content type', 4, 'delete_contenttype');
INSERT INTO `auth_permission` VALUES (16, 'Can view content type', 4, 'view_contenttype');
INSERT INTO `auth_permission` VALUES (17, 'Can add session', 5, 'add_session');
INSERT INTO `auth_permission` VALUES (18, 'Can change session', 5, 'change_session');
INSERT INTO `auth_permission` VALUES (19, 'Can delete session', 5, 'delete_session');
INSERT INTO `auth_permission` VALUES (20, 'Can view session', 5, 'view_session');
INSERT INTO `auth_permission` VALUES (21, 'Can add 用户', 6, 'add_user');
INSERT INTO `auth_permission` VALUES (22, 'Can change 用户', 6, 'change_user');
INSERT INTO `auth_permission` VALUES (23, 'Can delete 用户', 6, 'delete_user');
INSERT INTO `auth_permission` VALUES (24, 'Can view 用户', 6, 'view_user');
INSERT INTO `auth_permission` VALUES (25, 'Can add 邮箱验证码', 7, 'add_emailverificationcode');
INSERT INTO `auth_permission` VALUES (26, 'Can change 邮箱验证码', 7, 'change_emailverificationcode');
INSERT INTO `auth_permission` VALUES (27, 'Can delete 邮箱验证码', 7, 'delete_emailverificationcode');
INSERT INTO `auth_permission` VALUES (28, 'Can view 邮箱验证码', 7, 'view_emailverificationcode');
INSERT INTO `auth_permission` VALUES (29, 'Can add 分类', 8, 'add_category');
INSERT INTO `auth_permission` VALUES (30, 'Can change 分类', 8, 'change_category');
INSERT INTO `auth_permission` VALUES (31, 'Can delete 分类', 8, 'delete_category');
INSERT INTO `auth_permission` VALUES (32, 'Can view 分类', 8, 'view_category');
INSERT INTO `auth_permission` VALUES (33, 'Can add 微课', 9, 'add_microcourse');
INSERT INTO `auth_permission` VALUES (34, 'Can change 微课', 9, 'change_microcourse');
INSERT INTO `auth_permission` VALUES (35, 'Can delete 微课', 9, 'delete_microcourse');
INSERT INTO `auth_permission` VALUES (36, 'Can view 微课', 9, 'view_microcourse');
INSERT INTO `auth_permission` VALUES (37, 'Can add 评论', 10, 'add_coursecomment');
INSERT INTO `auth_permission` VALUES (38, 'Can change 评论', 10, 'change_coursecomment');
INSERT INTO `auth_permission` VALUES (39, 'Can delete 评论', 10, 'delete_coursecomment');
INSERT INTO `auth_permission` VALUES (40, 'Can view 评论', 10, 'view_coursecomment');
INSERT INTO `auth_permission` VALUES (41, 'Can add 学习记录', 11, 'add_studyrecord');
INSERT INTO `auth_permission` VALUES (42, 'Can change 学习记录', 11, 'change_studyrecord');
INSERT INTO `auth_permission` VALUES (43, 'Can delete 学习记录', 11, 'delete_studyrecord');
INSERT INTO `auth_permission` VALUES (44, 'Can view 学习记录', 11, 'view_studyrecord');
INSERT INTO `auth_permission` VALUES (45, 'Can add 测验', 12, 'add_exam');
INSERT INTO `auth_permission` VALUES (46, 'Can change 测验', 12, 'change_exam');
INSERT INTO `auth_permission` VALUES (47, 'Can delete 测验', 12, 'delete_exam');
INSERT INTO `auth_permission` VALUES (48, 'Can view 测验', 12, 'view_exam');
INSERT INTO `auth_permission` VALUES (49, 'Can add 答卷', 13, 'add_examrecord');
INSERT INTO `auth_permission` VALUES (50, 'Can change 答卷', 13, 'change_examrecord');
INSERT INTO `auth_permission` VALUES (51, 'Can delete 答卷', 13, 'delete_examrecord');
INSERT INTO `auth_permission` VALUES (52, 'Can view 答卷', 13, 'view_examrecord');
INSERT INTO `auth_permission` VALUES (53, 'Can add 题目', 14, 'add_question');
INSERT INTO `auth_permission` VALUES (54, 'Can change 题目', 14, 'change_question');
INSERT INTO `auth_permission` VALUES (55, 'Can delete 题目', 14, 'delete_question');
INSERT INTO `auth_permission` VALUES (56, 'Can view 题目', 14, 'view_question');
INSERT INTO `auth_permission` VALUES (57, 'Can add 选项', 15, 'add_questionoption');
INSERT INTO `auth_permission` VALUES (58, 'Can change 选项', 15, 'change_questionoption');
INSERT INTO `auth_permission` VALUES (59, 'Can delete 选项', 15, 'delete_questionoption');
INSERT INTO `auth_permission` VALUES (60, 'Can view 选项', 15, 'view_questionoption');
INSERT INTO `auth_permission` VALUES (61, 'Can add exam question', 16, 'add_examquestion');
INSERT INTO `auth_permission` VALUES (62, 'Can change exam question', 16, 'change_examquestion');
INSERT INTO `auth_permission` VALUES (63, 'Can delete exam question', 16, 'delete_examquestion');
INSERT INTO `auth_permission` VALUES (64, 'Can view exam question', 16, 'view_examquestion');
INSERT INTO `auth_permission` VALUES (65, 'Can add 学生答案', 17, 'add_studentanswer');
INSERT INTO `auth_permission` VALUES (66, 'Can change 学生答案', 17, 'change_studentanswer');
INSERT INTO `auth_permission` VALUES (67, 'Can delete 学生答案', 17, 'delete_studentanswer');
INSERT INTO `auth_permission` VALUES (68, 'Can view 学生答案', 17, 'view_studentanswer');
INSERT INTO `auth_permission` VALUES (69, 'Can add 题库', 18, 'add_questionbank');
INSERT INTO `auth_permission` VALUES (70, 'Can change 题库', 18, 'change_questionbank');
INSERT INTO `auth_permission` VALUES (71, 'Can delete 题库', 18, 'delete_questionbank');
INSERT INTO `auth_permission` VALUES (72, 'Can view 题库', 18, 'view_questionbank');

-- ----------------------------
-- Table structure for courses_category
-- ----------------------------
DROP TABLE IF EXISTS `courses_category`;
CREATE TABLE `courses_category`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of courses_category
-- ----------------------------
INSERT INTO `courses_category` VALUES (1, 'Python编程', '', 'bi-code-slash', 1, '2026-04-05 10:20:20.311040');
INSERT INTO `courses_category` VALUES (2, 'Web开发', '', 'bi-globe', 2, '2026-04-05 10:20:20.347695');
INSERT INTO `courses_category` VALUES (3, '数据库', '', 'bi-database', 3, '2026-04-05 10:20:20.371912');
INSERT INTO `courses_category` VALUES (4, '算法与数据结构', '', 'bi-diagram-3', 4, '2026-04-05 10:20:20.408231');
INSERT INTO `courses_category` VALUES (5, '数学基础', '', 'bi-calculator', 5, '2026-04-05 10:20:20.444722');
INSERT INTO `courses_category` VALUES (6, '英语学习', '', 'bi-translate', 6, '2026-04-05 10:20:20.468304');
INSERT INTO `courses_category` VALUES (7, '职业发展', '', 'bi-briefcase', 7, '2026-04-05 10:20:20.492121');
INSERT INTO `courses_category` VALUES (8, '其他', '', 'bi-collection', 8, '2026-04-05 10:20:20.516903');
INSERT INTO `courses_category` VALUES (9, '编程开发', '软件开发、编程语言相关课程', 'bi-code-slash', 1, '2026-04-29 18:03:30.360908');
INSERT INTO `courses_category` VALUES (10, 'Python', 'Python语言基础、Web开发、数据分析', 'bi-filetype-py', 2, '2026-04-29 18:03:30.439393');
INSERT INTO `courses_category` VALUES (11, 'Web前端', 'HTML、CSS、JavaScript等前端技术', 'bi-filetype-html', 3, '2026-04-29 18:03:30.477858');
INSERT INTO `courses_category` VALUES (12, '数据分析', '数据分析、可视化、机器学习', 'bi-bar-chart', 6, '2026-04-29 18:03:30.513825');
INSERT INTO `courses_category` VALUES (13, '计算机基础', '操作系统、计算机网络、编译原理', 'bi-globe', 7, '2026-04-29 18:03:30.550875');
INSERT INTO `courses_category` VALUES (14, '云计算与DevOps', 'Docker、Kubernetes、CI/CD', 'bi-cloud', 8, '2026-04-29 18:03:30.583774');

-- ----------------------------
-- Table structure for courses_coursecomment
-- ----------------------------
DROP TABLE IF EXISTS `courses_coursecomment`;
CREATE TABLE `courses_coursecomment`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` int NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `course_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `courses_coursecommen_course_id_30471d45_fk_courses_m`(`course_id` ASC) USING BTREE,
  INDEX `courses_coursecomment_user_id_12d297fb_fk_accounts_user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `courses_coursecommen_course_id_30471d45_fk_courses_m` FOREIGN KEY (`course_id`) REFERENCES `courses_microcourse` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `courses_coursecomment_user_id_12d297fb_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 219 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of courses_coursecomment
-- ----------------------------
INSERT INTO `courses_coursecomment` VALUES (1, '非常棒的课程！讲解逻辑清晰，代码演示完整，对我的学习帮助很大。', 4, '2026-04-05 11:23:54.255711', 28, 3);
INSERT INTO `courses_coursecomment` VALUES (2, '学完了基本的知识点，但感觉深度还可以再挖掘一下。', 3, '2026-04-05 11:23:54.280704', 27, 3);
INSERT INTO `courses_coursecomment` VALUES (3, '学完了基本的知识点，但感觉深度还可以再挖掘一下。', 3, '2026-04-05 11:23:54.304767', 26, 3);
INSERT INTO `courses_coursecomment` VALUES (4, '这门课还行吧，内容和预期差不多。', 2, '2026-04-05 11:23:54.340862', 25, 3);
INSERT INTO `courses_coursecomment` VALUES (5, '内容丰富，不过节奏稍微有点快，需要多看几遍。', 3, '2026-04-05 11:23:54.377014', 24, 3);
INSERT INTO `courses_coursecomment` VALUES (6, '这门课讲解得非常清晰，老师对知识点的把握非常到位，强烈推荐！', 5, '2026-04-05 11:23:54.414356', 23, 3);
INSERT INTO `courses_coursecomment` VALUES (7, '内容充实、干货满满，老师经验很丰富，值得反复观看学习！', 5, '2026-04-05 11:23:54.450723', 22, 3);
INSERT INTO `courses_coursecomment` VALUES (8, '学完了基本的知识点，但感觉深度还可以再挖掘一下。', 3, '2026-04-05 11:23:54.485004', 21, 3);
INSERT INTO `courses_coursecomment` VALUES (9, '老师讲得很细致，案例丰富，让我对这门技术有了全新的认识。', 5, '2026-04-05 11:23:54.508797', 20, 3);
INSERT INTO `courses_coursecomment` VALUES (10, '老师讲得不错，例子也比较典型，实用性很强。', 4, '2026-04-05 11:23:54.534139', 19, 3);
INSERT INTO `courses_coursecomment` VALUES (11, '课程还可以，内容比较基础，想深入的话需要额外学习。', 3, '2026-04-05 11:23:54.559972', 18, 3);
INSERT INTO `courses_coursecomment` VALUES (12, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 4, '2026-04-05 11:23:54.580244', 17, 3);
INSERT INTO `courses_coursecomment` VALUES (13, '挺好的课程，理论与实践结合，学完之后能上手实践。', 4, '2026-04-05 11:23:54.606448', 16, 3);
INSERT INTO `courses_coursecomment` VALUES (14, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 4, '2026-04-05 11:23:54.630216', 15, 3);
INSERT INTO `courses_coursecomment` VALUES (15, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 4, '2026-04-05 11:23:54.656430', 14, 3);
INSERT INTO `courses_coursecomment` VALUES (16, '内容丰富，不过节奏稍微有点快，需要多看几遍。', 4, '2026-04-05 11:23:54.680458', 13, 3);
INSERT INTO `courses_coursecomment` VALUES (17, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 3, '2026-04-05 11:23:54.702525', 12, 3);
INSERT INTO `courses_coursecomment` VALUES (18, '课程还可以，内容比较基础，想深入的话需要额外学习。', 3, '2026-04-05 11:23:54.728675', 11, 3);
INSERT INTO `courses_coursecomment` VALUES (19, '老师讲解耐心细致，案例丰富，很适合入门学习。', 4, '2026-04-05 11:23:54.765150', 10, 3);
INSERT INTO `courses_coursecomment` VALUES (20, '内容偏基础，但对于入门来说已经足够了。', 3, '2026-04-05 11:23:54.801292', 9, 3);
INSERT INTO `courses_coursecomment` VALUES (21, '这门课讲解得非常清晰，老师对知识点的把握非常到位，强烈推荐！', 4, '2026-04-05 11:23:54.846808', 8, 3);
INSERT INTO `courses_coursecomment` VALUES (22, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 3, '2026-04-05 11:23:54.922477', 7, 3);
INSERT INTO `courses_coursecomment` VALUES (23, '讲解还可以，但有些内容更新一下会更好。', 2, '2026-04-05 11:23:55.019023', 6, 3);
INSERT INTO `courses_coursecomment` VALUES (24, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:23:55.088136', 5, 3);
INSERT INTO `courses_coursecomment` VALUES (25, '内容丰富，不过节奏稍微有点快，需要多看几遍。', 4, '2026-04-05 11:23:55.175468', 4, 3);
INSERT INTO `courses_coursecomment` VALUES (26, '讲得还不错，不过感觉有些地方可以更详细一些。', 3, '2026-04-05 11:23:55.196794', 3, 3);
INSERT INTO `courses_coursecomment` VALUES (27, '比较中规中矩，适合初学者打基础用。', 3, '2026-04-05 11:23:55.224585', 2, 3);
INSERT INTO `courses_coursecomment` VALUES (28, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 4, '2026-04-05 11:23:55.246790', 1, 3);
INSERT INTO `courses_coursecomment` VALUES (29, '课程还可以，内容比较基础，想深入的话需要额外学习。', 3, '2026-04-05 11:25:50.209977', 28, 11);
INSERT INTO `courses_coursecomment` VALUES (30, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:25:50.398844', 28, 8);
INSERT INTO `courses_coursecomment` VALUES (31, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:25:50.491826', 28, 6);
INSERT INTO `courses_coursecomment` VALUES (32, '讲得还不错，不过感觉有些地方可以更详细一些。', 3, '2026-04-05 11:25:50.556032', 28, 9);
INSERT INTO `courses_coursecomment` VALUES (33, '课程质量不错，讲得很清楚，学到了不少新知识。', 4, '2026-04-05 11:25:50.580713', 28, 10);
INSERT INTO `courses_coursecomment` VALUES (34, '这门课讲解得非常清晰，老师对知识点的把握非常到位，强烈推荐！', 5, '2026-04-05 11:25:50.604694', 27, 12);
INSERT INTO `courses_coursecomment` VALUES (35, '课程质量不错，讲得很清楚，学到了不少新知识。', 4, '2026-04-05 11:25:50.639346', 27, 9);
INSERT INTO `courses_coursecomment` VALUES (36, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 3, '2026-04-05 11:25:50.676652', 26, 11);
INSERT INTO `courses_coursecomment` VALUES (37, '内容充实、干货满满，老师经验很丰富，值得反复观看学习！', 5, '2026-04-05 11:25:50.778179', 26, 7);
INSERT INTO `courses_coursecomment` VALUES (38, '老师讲得不错，例子也比较典型，实用性很强。', 3, '2026-04-05 11:25:50.832175', 26, 6);
INSERT INTO `courses_coursecomment` VALUES (39, '讲解还可以，但有些内容更新一下会更好。', 3, '2026-04-05 11:25:50.855969', 26, 12);
INSERT INTO `courses_coursecomment` VALUES (40, '系统学习了这门课程后，感觉自己的技能提升了一大截，老师的讲解非常专业。', 5, '2026-04-05 11:25:50.891788', 26, 8);
INSERT INTO `courses_coursecomment` VALUES (41, '老师讲得很细致，案例丰富，让我对这门技术有了全新的认识。', 5, '2026-04-05 11:25:50.917074', 26, 9);
INSERT INTO `courses_coursecomment` VALUES (42, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 4, '2026-04-05 11:25:50.939382', 25, 7);
INSERT INTO `courses_coursecomment` VALUES (43, '课程内容非常实用，从基础到进阶循序渐进，学完之后收获很大。', 4, '2026-04-05 11:25:50.965506', 25, 9);
INSERT INTO `courses_coursecomment` VALUES (44, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 4, '2026-04-05 11:25:50.989311', 25, 11);
INSERT INTO `courses_coursecomment` VALUES (45, '学完了基本的知识点，但感觉深度还可以再挖掘一下。', 3, '2026-04-05 11:25:51.011507', 25, 6);
INSERT INTO `courses_coursecomment` VALUES (46, '课程质量不错，讲得很清楚，学到了不少新知识。', 3, '2026-04-05 11:25:51.037790', 25, 10);
INSERT INTO `courses_coursecomment` VALUES (47, '讲解还可以，但有些内容更新一下会更好。', 2, '2026-04-05 11:25:51.072682', 25, 8);
INSERT INTO `courses_coursecomment` VALUES (48, '课程内容非常实用，从基础到进阶循序渐进，学完之后收获很大。', 5, '2026-04-05 11:25:51.098367', 25, 12);
INSERT INTO `courses_coursecomment` VALUES (49, '这门课真的太好用了！老师讲得深入浅出，适合各个水平的学员。', 5, '2026-04-05 11:25:51.122859', 24, 8);
INSERT INTO `courses_coursecomment` VALUES (50, '这门课真的太好用了！老师讲得深入浅出，适合各个水平的学员。', 4, '2026-04-05 11:25:51.156002', 24, 12);
INSERT INTO `courses_coursecomment` VALUES (51, '老师讲解耐心细致，案例丰富，很适合入门学习。', 4, '2026-04-05 11:25:51.183780', 24, 11);
INSERT INTO `courses_coursecomment` VALUES (52, '这门课还行吧，内容和预期差不多。', 2, '2026-04-05 11:25:51.217053', 24, 7);
INSERT INTO `courses_coursecomment` VALUES (53, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 4, '2026-04-05 11:25:51.243293', 24, 6);
INSERT INTO `courses_coursecomment` VALUES (54, '老师讲得不错，例子也比较典型，实用性很强。', 4, '2026-04-05 11:25:51.267063', 24, 9);
INSERT INTO `courses_coursecomment` VALUES (55, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 4, '2026-04-05 11:25:51.291781', 24, 10);
INSERT INTO `courses_coursecomment` VALUES (56, '讲得还不错，不过感觉有些地方可以更详细一些。', 3, '2026-04-05 11:25:51.328176', 23, 6);
INSERT INTO `courses_coursecomment` VALUES (57, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 4, '2026-04-05 11:25:51.350428', 23, 10);
INSERT INTO `courses_coursecomment` VALUES (58, '老师讲解耐心细致，案例丰富，很适合入门学习。', 4, '2026-04-05 11:25:51.376605', 23, 8);
INSERT INTO `courses_coursecomment` VALUES (59, '非常棒的课程！讲解逻辑清晰，代码演示完整，对我的学习帮助很大。', 4, '2026-04-05 11:25:51.411497', 23, 9);
INSERT INTO `courses_coursecomment` VALUES (60, '这门课讲解得非常清晰，老师对知识点的把握非常到位，强烈推荐！', 5, '2026-04-05 11:25:51.450123', 22, 6);
INSERT INTO `courses_coursecomment` VALUES (61, '老师讲解耐心细致，案例丰富，很适合入门学习。', 4, '2026-04-05 11:25:51.472624', 22, 9);
INSERT INTO `courses_coursecomment` VALUES (62, '挺好的课程，理论与实践结合，学完之后能上手实践。', 3, '2026-04-05 11:25:51.494832', 22, 10);
INSERT INTO `courses_coursecomment` VALUES (63, '感觉还行，有些章节讲得很清楚，有些就一笔带过了。', 3, '2026-04-05 11:25:51.521058', 22, 8);
INSERT INTO `courses_coursecomment` VALUES (64, '非常棒的课程！讲解逻辑清晰，代码演示完整，对我的学习帮助很大。', 5, '2026-04-05 11:25:51.555965', 21, 10);
INSERT INTO `courses_coursecomment` VALUES (65, '老师讲得不错，例子也比较典型，实用性很强。', 4, '2026-04-05 11:25:51.582176', 21, 6);
INSERT INTO `courses_coursecomment` VALUES (66, '讲得还不错，不过感觉有些地方可以更详细一些。', 3, '2026-04-05 11:25:51.606622', 21, 7);
INSERT INTO `courses_coursecomment` VALUES (67, '内容还可以，但希望老师能多讲一些实战案例。', 3, '2026-04-05 11:25:51.630775', 21, 12);
INSERT INTO `courses_coursecomment` VALUES (68, '内容偏基础，但对于入门来说已经足够了。', 3, '2026-04-05 11:25:51.667075', 21, 8);
INSERT INTO `courses_coursecomment` VALUES (69, '内容偏基础，但对于入门来说已经足够了。', 3, '2026-04-05 11:25:51.689299', 21, 9);
INSERT INTO `courses_coursecomment` VALUES (70, '这门课讲解得非常清晰，老师对知识点的把握非常到位，强烈推荐！', 4, '2026-04-05 11:25:51.715753', 20, 7);
INSERT INTO `courses_coursecomment` VALUES (71, '内容充实、干货满满，老师经验很丰富，值得反复观看学习！', 4, '2026-04-05 11:25:51.750476', 20, 10);
INSERT INTO `courses_coursecomment` VALUES (72, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:25:51.772641', 20, 8);
INSERT INTO `courses_coursecomment` VALUES (73, '课程还可以，内容比较基础，想深入的话需要额外学习。', 3, '2026-04-05 11:25:51.800472', 19, 7);
INSERT INTO `courses_coursecomment` VALUES (74, '总体来说对学习有帮助，期待老师出更多进阶课程。', 2, '2026-04-05 11:25:51.833738', 19, 11);
INSERT INTO `courses_coursecomment` VALUES (75, '整体还可以，就是节奏有点快，需要暂停消化。', 3, '2026-04-05 11:25:51.872615', 19, 10);
INSERT INTO `courses_coursecomment` VALUES (76, '这门课真的太好用了！老师讲得深入浅出，适合各个水平的学员。', 5, '2026-04-05 11:25:51.894823', 19, 9);
INSERT INTO `courses_coursecomment` VALUES (77, '内容充实、干货满满，老师经验很丰富，值得反复观看学习！', 5, '2026-04-05 11:25:51.921058', 19, 8);
INSERT INTO `courses_coursecomment` VALUES (78, '内容丰富，不过节奏稍微有点快，需要多看几遍。', 4, '2026-04-05 11:25:51.944839', 19, 6);
INSERT INTO `courses_coursecomment` VALUES (79, '系统学习了这门课程后，感觉自己的技能提升了一大截，老师的讲解非常专业。', 5, '2026-04-05 11:25:51.978226', 18, 11);
INSERT INTO `courses_coursecomment` VALUES (80, '老师讲得不错，例子也比较典型，实用性很强。', 3, '2026-04-05 11:25:52.005945', 18, 10);
INSERT INTO `courses_coursecomment` VALUES (81, '内容丰富，不过节奏稍微有点快，需要多看几遍。', 4, '2026-04-05 11:25:52.028161', 18, 7);
INSERT INTO `courses_coursecomment` VALUES (82, '内容充实、干货满满，老师经验很丰富，值得反复观看学习！', 5, '2026-04-05 11:25:52.066781', 17, 11);
INSERT INTO `courses_coursecomment` VALUES (83, '这门课还行吧，内容和预期差不多。', 3, '2026-04-05 11:25:52.089331', 17, 10);
INSERT INTO `courses_coursecomment` VALUES (84, '老师讲得不错，例子也比较典型，实用性很强。', 4, '2026-04-05 11:25:52.114685', 17, 6);
INSERT INTO `courses_coursecomment` VALUES (85, '课程还可以，内容比较基础，想深入的话需要额外学习。', 3, '2026-04-05 11:25:52.138744', 16, 8);
INSERT INTO `courses_coursecomment` VALUES (86, '系统学习了这门课程后，感觉自己的技能提升了一大截，老师的讲解非常专业。', 5, '2026-04-05 11:25:52.161527', 16, 12);
INSERT INTO `courses_coursecomment` VALUES (87, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 4, '2026-04-05 11:25:52.200138', 15, 9);
INSERT INTO `courses_coursecomment` VALUES (88, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:25:52.222582', 15, 7);
INSERT INTO `courses_coursecomment` VALUES (89, '老师讲得不错，例子也比较典型，实用性很强。', 4, '2026-04-05 11:25:52.244848', 15, 10);
INSERT INTO `courses_coursecomment` VALUES (90, '课程内容非常实用，从基础到进阶循序渐进，学完之后收获很大。', 4, '2026-04-05 11:25:52.271487', 14, 8);
INSERT INTO `courses_coursecomment` VALUES (91, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:25:52.305874', 14, 10);
INSERT INTO `courses_coursecomment` VALUES (92, '内容偏基础，但对于入门来说已经足够了。', 3, '2026-04-05 11:25:52.339244', 14, 6);
INSERT INTO `courses_coursecomment` VALUES (93, '课程质量不错，讲得很清楚，学到了不少新知识。', 4, '2026-04-05 11:25:55.083667', 14, 11);
INSERT INTO `courses_coursecomment` VALUES (94, '挺好的课程，理论与实践结合，学完之后能上手实践。', 4, '2026-04-05 11:25:57.392925', 14, 7);
INSERT INTO `courses_coursecomment` VALUES (95, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:26:06.199862', 13, 11);
INSERT INTO `courses_coursecomment` VALUES (96, '整体还可以，就是节奏有点快，需要暂停消化。', 3, '2026-04-05 11:26:09.488693', 13, 9);
INSERT INTO `courses_coursecomment` VALUES (97, '这门课讲解得非常清晰，老师对知识点的把握非常到位，强烈推荐！', 5, '2026-04-05 11:26:11.163311', 13, 8);
INSERT INTO `courses_coursecomment` VALUES (98, '挺好的课程，理论与实践结合，学完之后能上手实践。', 3, '2026-04-05 11:26:14.059258', 13, 10);
INSERT INTO `courses_coursecomment` VALUES (99, '内容偏基础，但对于入门来说已经足够了。', 3, '2026-04-05 11:26:16.742543', 12, 8);
INSERT INTO `courses_coursecomment` VALUES (100, '这门课还行吧，内容和预期差不多。', 2, '2026-04-05 11:26:20.253578', 12, 11);
INSERT INTO `courses_coursecomment` VALUES (101, '这门课真的太好用了！老师讲得深入浅出，适合各个水平的学员。', 4, '2026-04-05 11:26:22.097541', 12, 9);
INSERT INTO `courses_coursecomment` VALUES (102, '学完了基本的知识点，但感觉深度还可以再挖掘一下。', 3, '2026-04-05 11:26:23.136035', 12, 12);
INSERT INTO `courses_coursecomment` VALUES (103, '课程还可以，内容比较基础，想深入的话需要额外学习。', 3, '2026-04-05 11:26:24.168874', 12, 7);
INSERT INTO `courses_coursecomment` VALUES (104, '课程设置合理，就是希望有更多实战项目。', 2, '2026-04-05 11:26:24.263949', 12, 6);
INSERT INTO `courses_coursecomment` VALUES (105, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:26:24.303511', 11, 10);
INSERT INTO `courses_coursecomment` VALUES (106, '课程还可以，内容比较基础，想深入的话需要额外学习。', 3, '2026-04-05 11:26:24.360615', 11, 7);
INSERT INTO `courses_coursecomment` VALUES (107, '感觉还行，有些章节讲得很清楚，有些就一笔带过了。', 3, '2026-04-05 11:26:24.421724', 11, 11);
INSERT INTO `courses_coursecomment` VALUES (108, '系统学习了这门课程后，感觉自己的技能提升了一大截，老师的讲解非常专业。', 4, '2026-04-05 11:26:24.482840', 11, 8);
INSERT INTO `courses_coursecomment` VALUES (109, '课程内容非常实用，从基础到进阶循序渐进，学完之后收获很大。', 4, '2026-04-05 11:26:24.520160', 11, 12);
INSERT INTO `courses_coursecomment` VALUES (110, '非常棒的课程！讲解逻辑清晰，代码演示完整，对我的学习帮助很大。', 4, '2026-04-05 11:26:24.592388', 11, 9);
INSERT INTO `courses_coursecomment` VALUES (111, '老师讲得很细致，案例丰富，让我对这门技术有了全新的认识。', 5, '2026-04-05 11:26:24.642391', 11, 6);
INSERT INTO `courses_coursecomment` VALUES (112, '挺好的课程，理论与实践结合，学完之后能上手实践。', 3, '2026-04-05 11:26:24.688381', 10, 11);
INSERT INTO `courses_coursecomment` VALUES (113, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:26:24.735269', 10, 12);
INSERT INTO `courses_coursecomment` VALUES (114, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 4, '2026-04-05 11:26:27.360590', 10, 7);
INSERT INTO `courses_coursecomment` VALUES (115, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 4, '2026-04-05 11:26:31.832654', 9, 8);
INSERT INTO `courses_coursecomment` VALUES (116, '老师讲得不错，例子也比较典型，实用性很强。', 4, '2026-04-05 11:26:35.660431', 9, 12);
INSERT INTO `courses_coursecomment` VALUES (117, '老师讲解耐心细致，案例丰富，很适合入门学习。', 3, '2026-04-05 11:26:39.269870', 9, 7);
INSERT INTO `courses_coursecomment` VALUES (118, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 3, '2026-04-05 11:26:46.321292', 9, 10);
INSERT INTO `courses_coursecomment` VALUES (119, '课程质量不错，讲得很清楚，学到了不少新知识。', 4, '2026-04-05 11:26:48.587909', 8, 12);
INSERT INTO `courses_coursecomment` VALUES (120, '内容很充实，讲解也比较细致，适合想提升的同学。', 3, '2026-04-05 11:26:51.314078', 8, 6);
INSERT INTO `courses_coursecomment` VALUES (121, '非常棒的课程！讲解逻辑清晰，代码演示完整，对我的学习帮助很大。', 5, '2026-04-05 11:26:55.671151', 8, 11);
INSERT INTO `courses_coursecomment` VALUES (122, '这门课讲解得非常清晰，老师对知识点的把握非常到位，强烈推荐！', 5, '2026-04-05 11:26:56.987745', 8, 7);
INSERT INTO `courses_coursecomment` VALUES (123, '内容偏基础，但对于入门来说已经足够了。', 3, '2026-04-05 11:26:57.615506', 8, 9);
INSERT INTO `courses_coursecomment` VALUES (124, '这门课真的太好用了！老师讲得深入浅出，适合各个水平的学员。', 5, '2026-04-05 11:26:57.678372', 8, 8);
INSERT INTO `courses_coursecomment` VALUES (125, '感觉还行，有些章节讲得很清楚，有些就一笔带过了。', 3, '2026-04-05 11:26:58.897256', 7, 6);
INSERT INTO `courses_coursecomment` VALUES (126, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:26:58.954356', 7, 7);
INSERT INTO `courses_coursecomment` VALUES (127, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 4, '2026-04-05 11:26:59.932130', 7, 11);
INSERT INTO `courses_coursecomment` VALUES (128, '课程还可以，内容比较基础，想深入的话需要额外学习。', 3, '2026-04-05 11:26:59.993232', 7, 10);
INSERT INTO `courses_coursecomment` VALUES (129, '内容还可以，但希望老师能多讲一些实战案例。', 3, '2026-04-05 11:27:00.043232', 6, 12);
INSERT INTO `courses_coursecomment` VALUES (130, '挺好的课程，理论与实践结合，学完之后能上手实践。', 4, '2026-04-05 11:27:00.126561', 6, 8);
INSERT INTO `courses_coursecomment` VALUES (131, '内容还可以，但希望老师能多讲一些实战案例。', 3, '2026-04-05 11:27:00.175001', 6, 7);
INSERT INTO `courses_coursecomment` VALUES (132, '课程质量不错，讲得很清楚，学到了不少新知识。', 4, '2026-04-05 11:27:00.222614', 6, 6);
INSERT INTO `courses_coursecomment` VALUES (133, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 3, '2026-04-05 11:27:00.271013', 5, 8);
INSERT INTO `courses_coursecomment` VALUES (134, '总体来说对学习有帮助，期待老师出更多进阶课程。', 3, '2026-04-05 11:27:00.321046', 5, 10);
INSERT INTO `courses_coursecomment` VALUES (135, '这门课还行吧，内容和预期差不多。', 3, '2026-04-05 11:27:00.367953', 5, 12);
INSERT INTO `courses_coursecomment` VALUES (136, '比较中规中矩，适合初学者打基础用。', 3, '2026-04-05 11:27:00.419519', 4, 8);
INSERT INTO `courses_coursecomment` VALUES (137, '系统学习了这门课程后，感觉自己的技能提升了一大截，老师的讲解非常专业。', 5, '2026-04-05 11:27:00.468002', 4, 7);
INSERT INTO `courses_coursecomment` VALUES (138, '内容很充实，讲解也比较细致，适合想提升的同学。', 3, '2026-04-05 11:27:00.526542', 3, 11);
INSERT INTO `courses_coursecomment` VALUES (139, '课程设置合理，就是希望有更多实战项目。', 2, '2026-04-05 11:27:00.575045', 3, 10);
INSERT INTO `courses_coursecomment` VALUES (140, '课程设置合理，就是希望有更多实战项目。', 3, '2026-04-05 11:27:00.621100', 3, 9);
INSERT INTO `courses_coursecomment` VALUES (141, '这门课讲解得非常清晰，老师对知识点的把握非常到位，强烈推荐！', 5, '2026-04-05 11:27:00.659910', 28, 7);
INSERT INTO `courses_coursecomment` VALUES (142, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 4, '2026-04-05 11:27:00.671069', 3, 7);
INSERT INTO `courses_coursecomment` VALUES (143, '课程质量不错，讲得很清楚，学到了不少新知识。', 4, '2026-04-05 11:27:00.710788', 28, 12);
INSERT INTO `courses_coursecomment` VALUES (144, '课程内容非常实用，从基础到进阶循序渐进，学完之后收获很大。', 5, '2026-04-05 11:27:00.720796', 3, 6);
INSERT INTO `courses_coursecomment` VALUES (145, '老师讲得不错，例子也比较典型，实用性很强。', 4, '2026-04-05 11:27:00.767943', 27, 7);
INSERT INTO `courses_coursecomment` VALUES (146, '老师讲得很细致，案例丰富，让我对这门技术有了全新的认识。', 4, '2026-04-05 11:27:00.780547', 2, 7);
INSERT INTO `courses_coursecomment` VALUES (147, '这门课真的太好用了！老师讲得深入浅出，适合各个水平的学员。', 5, '2026-04-05 11:27:00.815440', 27, 8);
INSERT INTO `courses_coursecomment` VALUES (148, '课程质量不错，讲得很清楚，学到了不少新知识。', 4, '2026-04-05 11:27:00.826554', 2, 11);
INSERT INTO `courses_coursecomment` VALUES (149, '课程内容非常实用，从基础到进阶循序渐进，学完之后收获很大。', 5, '2026-04-05 11:27:00.865487', 27, 10);
INSERT INTO `courses_coursecomment` VALUES (150, '学完了基本的知识点，但感觉深度还可以再挖掘一下。', 3, '2026-04-05 11:27:00.876546', 2, 9);
INSERT INTO `courses_coursecomment` VALUES (151, '讲得还不错，不过感觉有些地方可以更详细一些。', 3, '2026-04-05 11:27:00.902773', 27, 11);
INSERT INTO `courses_coursecomment` VALUES (152, '内容偏基础，但对于入门来说已经足够了。', 3, '2026-04-05 11:27:00.937660', 1, 12);
INSERT INTO `courses_coursecomment` VALUES (153, '课程质量不错，讲得很清楚，学到了不少新知识。', 3, '2026-04-05 11:27:00.948769', 27, 6);
INSERT INTO `courses_coursecomment` VALUES (154, '课程内容非常实用，从基础到进阶循序渐进，学完之后收获很大。', 5, '2026-04-05 11:27:00.986099', 1, 11);
INSERT INTO `courses_coursecomment` VALUES (155, '课程还可以，内容比较基础，想深入的话需要额外学习。', 3, '2026-04-05 11:27:00.998766', 26, 10);
INSERT INTO `courses_coursecomment` VALUES (156, '课程内容非常实用，从基础到进阶循序渐进，学完之后收获很大。', 5, '2026-04-05 11:27:01.032101', 1, 10);
INSERT INTO `courses_coursecomment` VALUES (157, '学完了基本的知识点，但感觉深度还可以再挖掘一下。', 2, '2026-04-05 11:27:01.054316', 23, 12);
INSERT INTO `courses_coursecomment` VALUES (158, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:27:01.082101', 1, 6);
INSERT INTO `courses_coursecomment` VALUES (159, '比较中规中矩，适合初学者打基础用。', 3, '2026-04-05 11:27:01.121053', 23, 11);
INSERT INTO `courses_coursecomment` VALUES (160, '非常棒的课程！讲解逻辑清晰，代码演示完整，对我的学习帮助很大。', 4, '2026-04-05 11:27:01.132099', 1, 9);
INSERT INTO `courses_coursecomment` VALUES (161, '内容充实、干货满满，老师经验很丰富，值得反复观看学习！', 5, '2026-04-05 11:27:01.180541', 22, 12);
INSERT INTO `courses_coursecomment` VALUES (162, '课程设置合理，就是希望有更多实战项目。', 2, '2026-04-05 11:27:01.226568', 22, 7);
INSERT INTO `courses_coursecomment` VALUES (163, '内容还可以，但希望老师能多讲一些实战案例。', 3, '2026-04-05 11:27:01.252781', 22, 11);
INSERT INTO `courses_coursecomment` VALUES (164, '内容丰富，不过节奏稍微有点快，需要多看几遍。', 4, '2026-04-05 11:27:01.276550', 21, 11);
INSERT INTO `courses_coursecomment` VALUES (165, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 4, '2026-04-05 11:27:01.313913', 20, 12);
INSERT INTO `courses_coursecomment` VALUES (166, '这门课讲解得非常清晰，老师对知识点的把握非常到位，强烈推荐！', 5, '2026-04-05 11:27:01.344345', 18, 12);
INSERT INTO `courses_coursecomment` VALUES (167, '这门课讲解得非常清晰，老师对知识点的把握非常到位，强烈推荐！', 5, '2026-04-05 11:27:01.367939', 18, 8);
INSERT INTO `courses_coursecomment` VALUES (168, '内容充实、干货满满，老师经验很丰富，值得反复观看学习！', 5, '2026-04-05 11:27:01.394507', 18, 6);
INSERT INTO `courses_coursecomment` VALUES (169, '老师讲解耐心细致，案例丰富，很适合入门学习。', 4, '2026-04-05 11:27:01.427394', 18, 9);
INSERT INTO `courses_coursecomment` VALUES (170, '这门课讲解得非常清晰，老师对知识点的把握非常到位，强烈推荐！', 5, '2026-04-05 11:27:01.455225', 17, 9);
INSERT INTO `courses_coursecomment` VALUES (171, '讲解还可以，但有些内容更新一下会更好。', 3, '2026-04-05 11:27:01.477382', 17, 7);
INSERT INTO `courses_coursecomment` VALUES (172, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 3, '2026-04-05 11:27:01.516425', 17, 12);
INSERT INTO `courses_coursecomment` VALUES (173, '老师讲得很细致，案例丰富，让我对这门技术有了全新的认识。', 5, '2026-04-05 11:27:01.549599', 16, 6);
INSERT INTO `courses_coursecomment` VALUES (174, '整体还可以，就是节奏有点快，需要暂停消化。', 3, '2026-04-05 11:27:01.576671', 16, 10);
INSERT INTO `courses_coursecomment` VALUES (175, '这门课真的太好用了！老师讲得深入浅出，适合各个水平的学员。', 4, '2026-04-05 11:27:01.599579', 16, 9);
INSERT INTO `courses_coursecomment` VALUES (176, '总体来说对学习有帮助，期待老师出更多进阶课程。', 3, '2026-04-05 11:27:01.622157', 16, 11);
INSERT INTO `courses_coursecomment` VALUES (177, '比较中规中矩，适合初学者打基础用。', 3, '2026-04-05 11:27:01.649831', 15, 6);
INSERT INTO `courses_coursecomment` VALUES (178, '老师讲得不错，例子也比较典型，实用性很强。', 3, '2026-04-05 11:27:01.672294', 15, 11);
INSERT INTO `courses_coursecomment` VALUES (179, '内容偏基础，但对于入门来说已经足够了。', 3, '2026-04-05 11:27:01.698932', 14, 12);
INSERT INTO `courses_coursecomment` VALUES (180, '整体还可以，就是节奏有点快，需要暂停消化。', 3, '2026-04-05 11:27:01.733005', 14, 9);
INSERT INTO `courses_coursecomment` VALUES (181, '内容充实、干货满满，老师经验很丰富，值得反复观看学习！', 5, '2026-04-05 11:27:01.772093', 13, 6);
INSERT INTO `courses_coursecomment` VALUES (182, '课程质量不错，讲得很清楚，学到了不少新知识。', 4, '2026-04-05 11:27:01.800196', 13, 7);
INSERT INTO `courses_coursecomment` VALUES (183, '整体还可以，就是节奏有点快，需要暂停消化。', 3, '2026-04-05 11:27:02.010801', 13, 12);
INSERT INTO `courses_coursecomment` VALUES (184, '内容充实、干货满满，老师经验很丰富，值得反复观看学习！', 5, '2026-04-05 11:27:02.221988', 10, 8);
INSERT INTO `courses_coursecomment` VALUES (185, '挺好的课程，理论与实践结合，学完之后能上手实践。', 4, '2026-04-05 11:27:03.260697', 10, 9);
INSERT INTO `courses_coursecomment` VALUES (186, '讲得还不错，不过感觉有些地方可以更详细一些。', 3, '2026-04-05 11:27:03.282941', 9, 9);
INSERT INTO `courses_coursecomment` VALUES (187, '老师讲得不错，例子也比较典型，实用性很强。', 4, '2026-04-05 11:27:03.310672', 9, 6);
INSERT INTO `courses_coursecomment` VALUES (188, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 4, '2026-04-05 11:27:03.332925', 7, 8);
INSERT INTO `courses_coursecomment` VALUES (189, '课程内容非常实用，从基础到进阶循序渐进，学完之后收获很大。', 5, '2026-04-05 11:27:03.355133', 7, 9);
INSERT INTO `courses_coursecomment` VALUES (190, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 4, '2026-04-05 11:27:03.382901', 7, 12);
INSERT INTO `courses_coursecomment` VALUES (191, '比较中规中矩，适合初学者打基础用。', 3, '2026-04-05 11:27:03.405154', 6, 10);
INSERT INTO `courses_coursecomment` VALUES (192, '系统学习了这门课程后，感觉自己的技能提升了一大截，老师的讲解非常专业。', 5, '2026-04-05 11:27:03.431423', 5, 6);
INSERT INTO `courses_coursecomment` VALUES (193, '挺好的课程，理论与实践结合，学完之后能上手实践。', 4, '2026-04-05 11:27:03.455186', 5, 7);
INSERT INTO `courses_coursecomment` VALUES (194, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:27:03.489898', 4, 11);
INSERT INTO `courses_coursecomment` VALUES (195, '讲解还可以，但有些内容更新一下会更好。', 2, '2026-04-05 11:27:03.514733', 4, 10);
INSERT INTO `courses_coursecomment` VALUES (196, '整体还可以，就是节奏有点快，需要暂停消化。', 3, '2026-04-05 11:27:03.538513', 4, 12);
INSERT INTO `courses_coursecomment` VALUES (197, '老师讲解耐心细致，案例丰富，很适合入门学习。', 4, '2026-04-05 11:27:03.560722', 4, 6);
INSERT INTO `courses_coursecomment` VALUES (198, '挺好的课程，理论与实践结合，学完之后能上手实践。', 4, '2026-04-05 11:27:03.588626', 4, 9);
INSERT INTO `courses_coursecomment` VALUES (199, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 4, '2026-04-05 11:27:03.610978', 2, 6);
INSERT INTO `courses_coursecomment` VALUES (200, '学习了一段时间，感觉思路清晰了很多，感谢老师！', 4, '2026-04-05 11:27:03.632909', 2, 12);
INSERT INTO `courses_coursecomment` VALUES (201, '内容偏基础，但对于入门来说已经足够了。', 3, '2026-04-05 11:27:03.659950', 2, 10);
INSERT INTO `courses_coursecomment` VALUES (202, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 4, '2026-04-05 11:27:03.683111', 1, 8);
INSERT INTO `courses_coursecomment` VALUES (203, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 4, '2026-04-05 11:27:41.440851', 20, 6);
INSERT INTO `courses_coursecomment` VALUES (204, '这门课真的太好用了！老师讲得深入浅出，适合各个水平的学员。', 5, '2026-04-05 11:27:41.470176', 20, 11);
INSERT INTO `courses_coursecomment` VALUES (205, '内容丰富，不过节奏稍微有点快，需要多看几遍。', 4, '2026-04-05 11:27:41.509064', 19, 12);
INSERT INTO `courses_coursecomment` VALUES (206, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 3, '2026-04-05 11:27:41.542402', 17, 8);
INSERT INTO `courses_coursecomment` VALUES (207, '老师讲解耐心细致，案例丰富，很适合入门学习。', 4, '2026-04-05 11:27:41.579719', 16, 7);
INSERT INTO `courses_coursecomment` VALUES (208, '系统学习了这门课程后，感觉自己的技能提升了一大截，老师的讲解非常专业。', 5, '2026-04-05 11:27:41.609123', 15, 12);
INSERT INTO `courses_coursecomment` VALUES (209, '总体感觉挺好的，知识点覆盖全面，节奏适中。', 4, '2026-04-05 11:27:41.642381', 15, 8);
INSERT INTO `courses_coursecomment` VALUES (210, '这门课真的太好用了！老师讲得深入浅出，适合各个水平的学员。', 4, '2026-04-05 11:27:41.691280', 10, 10);
INSERT INTO `courses_coursecomment` VALUES (211, '这门课还行吧，内容和预期差不多。', 2, '2026-04-05 11:27:41.713046', 10, 6);
INSERT INTO `courses_coursecomment` VALUES (212, '系统学习了这门课程后，感觉自己的技能提升了一大截，老师的讲解非常专业。', 5, '2026-04-05 11:27:41.750402', 9, 11);
INSERT INTO `courses_coursecomment` VALUES (213, '感觉还行，有些章节讲得很清楚，有些就一笔带过了。', 3, '2026-04-05 11:27:41.803508', 6, 9);
INSERT INTO `courses_coursecomment` VALUES (214, '课程内容非常实用，从基础到进阶循序渐进，学完之后收获很大。', 5, '2026-04-05 11:27:41.842381', 5, 11);
INSERT INTO `courses_coursecomment` VALUES (215, '课程内容非常实用，从基础到进阶循序渐进，学完之后收获很大。', 5, '2026-04-05 11:27:41.867157', 5, 9);
INSERT INTO `courses_coursecomment` VALUES (216, '课程质量不错，讲得很清楚，学到了不少新知识。', 4, '2026-04-05 11:27:41.894807', 3, 8);
INSERT INTO `courses_coursecomment` VALUES (217, '内容很充实，讲解也比较细致，适合想提升的同学。', 4, '2026-04-05 11:27:41.926614', 2, 8);
INSERT INTO `courses_coursecomment` VALUES (218, '讲得还不错，不过感觉有些地方可以更详细一些。', 3, '2026-04-05 11:27:41.953522', 1, 7);

-- ----------------------------
-- Table structure for courses_microcourse
-- ----------------------------
DROP TABLE IF EXISTS `courses_microcourse`;
CREATE TABLE `courses_microcourse`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cover` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `video_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `video_file` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `video_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration` int NOT NULL,
  `status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tags` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `chapter` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `view_count` int UNSIGNED NOT NULL,
  `review_comment` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `reviewed_at` datetime(6) NULL DEFAULT NULL,
  `published_at` datetime(6) NULL DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `category_id` bigint NULL DEFAULT NULL,
  `reviewed_by_id` bigint NULL DEFAULT NULL,
  `teacher_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `courses_microcourse_category_id_7f98aca5_fk_courses_category_id`(`category_id` ASC) USING BTREE,
  INDEX `courses_microcourse_reviewed_by_id_a4c06e5f_fk_accounts_user_id`(`reviewed_by_id` ASC) USING BTREE,
  INDEX `courses_microcourse_teacher_id_1a3cda39_fk_accounts_user_id`(`teacher_id` ASC) USING BTREE,
  CONSTRAINT `courses_microcourse_category_id_7f98aca5_fk_courses_category_id` FOREIGN KEY (`category_id`) REFERENCES `courses_category` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `courses_microcourse_reviewed_by_id_a4c06e5f_fk_accounts_user_id` FOREIGN KEY (`reviewed_by_id`) REFERENCES `accounts_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `courses_microcourse_teacher_id_1a3cda39_fk_accounts_user_id` FOREIGN KEY (`teacher_id`) REFERENCES `accounts_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `courses_microcourse_chk_1` CHECK (`view_count` >= 0)
) ENGINE = InnoDB AUTO_INCREMENT = 40 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of courses_microcourse
-- ----------------------------
INSERT INTO `courses_microcourse` VALUES (1, 'Python基础入门 - 变量与数据类型', '本课程面向零基础学员，详细讲解Python中的变量定义、基本数据类型（整数、浮点数、字符串、布尔值）及其常用操作，通过大量实例帮助学员快速上手Python编程。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 1320, 'published', 'Python,入门,变量,数据类型', '第一章 Python基础', 1520, '', NULL, '2026-04-05 11:40:12.516177', '2026-04-05 11:20:15.455339', '2026-04-05 11:40:12.520176', 1, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (2, 'Python函数与模块化编程', '深入讲解Python函数的定义与调用、参数传递、返回值、作用域，以及如何使用模块组织代码，实现代码复用。适合有一定Python基础的学员进阶学习。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 1680, 'published', 'Python,函数,模块,进阶', '第二章 函数与模块', 980, '', NULL, '2026-04-05 11:40:12.553564', '2026-04-05 11:20:15.481555', '2026-04-05 11:40:12.553564', 1, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (3, 'Python面向对象编程基础', '系统讲解面向对象编程思想，包括类与对象的概念、属性与方法、继承与多态、封装等核心知识点，并通过实际项目案例加深理解。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2100, 'published', 'Python,OOP,面向对象,类', '第三章 面向对象', 760, '', NULL, '2026-04-05 11:40:12.578176', '2026-04-05 11:20:15.501338', '2026-04-05 11:40:12.578176', 1, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (4, 'Python异常处理与文件操作', '掌握Python中的try-except异常捕获机制，理解常见异常类型，学习文件的打开、读写、关闭操作，以及使用with语句自动管理资源。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 1560, 'published', 'Python,异常,文件,IO', '第四章 异常与文件', 540, '', NULL, '2026-04-05 11:40:12.610604', '2026-04-05 11:20:15.538671', '2026-04-05 11:40:12.614602', 1, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (5, 'Python数据处理与分析 - Pandas入门', '学习Python数据分析神器Pandas库，掌握Series和DataFrame数据结构、数据清洗、筛选、分组聚合等核心操作，为数据科学之路打下坚实基础。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2400, 'published', 'Python,Pandas,数据分析,数据科学', '第五章 数据分析', 621, '', NULL, '2026-04-05 11:40:12.650383', '2026-04-05 11:20:15.564945', '2026-04-05 11:40:12.650383', 1, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (6, 'HTML5与CSS3快速入门', '从零开始学习网页制作，掌握HTML5语义化标签、CSS3选择器、盒模型、Flexbox布局等核心知识，动手构建你的第一个网页。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 1860, 'published', 'HTML5,CSS3,网页,前端', '第一章 网页基础', 2340, '', NULL, '2026-04-05 11:40:12.674383', '2026-04-05 11:20:15.588673', '2026-04-05 11:40:12.674383', 2, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (7, 'JavaScript核心语法精讲', '全面讲解JavaScript的核心语法，包括变量作用域、闭包、原型链、异步编程（Promise/async/await）等重难点，帮助你真正理解JS的运行机制。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2400, 'published', 'JavaScript,JS,前端,异步', '第二章 JavaScript', 1890, '', NULL, '2026-04-05 11:40:12.698846', '2026-04-05 11:20:15.610879', '2026-04-05 11:40:12.699499', 2, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (8, 'Vue3响应式原理与组件化开发', '深入理解Vue3的响应式系统（Proxy + Effect），掌握组合式API（Composition API）的使用方法，学习组件化思想、Props传递、Emit事件和插槽机制。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 3000, 'published', 'Vue3,前端,组件,CompositionAPI', '第三章 Vue3框架', 1100, '', NULL, '2026-04-05 11:40:12.721714', '2026-04-05 11:20:15.662919', '2026-04-05 11:40:12.721714', 2, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (9, 'Django REST Framework前后端分离实战', '基于Django+DRF构建RESTful API，从项目初始化、序列化器、视图集、路由配置到JWT认证，手把手实现一个完整的用户认证与课程管理API。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 3600, 'published', 'Django,DRF,RESTful,API,JWT', '第四章 DRF实战', 890, '', NULL, '2026-04-05 11:40:12.745712', '2026-04-05 11:20:15.931546', '2026-04-05 11:40:12.745712', 2, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (10, 'MySQL数据库基础操作', '系统学习MySQL数据库的安装配置、基本SQL语句（增删改查）、数据库设计范式、索引优化，以及在Python中使用PyMySQL操作数据库。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2700, 'published', 'MySQL,数据库,SQL,入门', '第一章 MySQL基础', 1450, '', NULL, '2026-04-05 11:40:12.771045', '2026-04-05 11:20:15.979149', '2026-04-05 11:40:12.771717', 3, NULL, 5);
INSERT INTO `courses_microcourse` VALUES (11, 'Redis缓存与消息队列实战', '深入学习Redis的数据类型（String/Hash/List/Set/ZSet）、持久化机制、缓存策略，以及如何用Redis实现分布式锁、消息队列和延迟队列。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2400, 'published', 'Redis,缓存,消息队列,NoSQL', '第二章 Redis进阶', 780, '', NULL, '2026-04-05 11:40:12.805061', '2026-04-05 11:20:16.001325', '2026-04-05 11:40:12.807564', 3, NULL, 5);
INSERT INTO `courses_microcourse` VALUES (12, 'MongoDB非关系型数据库详解', '学习MongoDB的文档型数据模型、CRUD操作、聚合管道、索引管理，以及在Python中使用PyMongo进行开发，理解NoSQL与SQL的适用场景。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 1980, 'published', 'MongoDB,NoSQL,文档数据库,PyMongo', '第三章 NoSQL', 450, '', NULL, '2026-04-05 11:40:12.844171', '2026-04-05 11:20:16.023537', '2026-04-05 11:40:12.844171', 3, NULL, 5);
INSERT INTO `courses_microcourse` VALUES (13, '排序算法图解与实现', '动画图解冒泡、选择、插入、快速、归并、堆排序等经典排序算法的原理与实现，分析时间复杂度与空间复杂度，助你轻松应对算法面试。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2280, 'published', '算法,排序,数据结构,面试', '第一章 排序算法', 2100, '', NULL, '2026-04-05 11:40:12.864171', '2026-04-05 11:20:16.051322', '2026-04-05 11:40:12.868171', 4, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (14, '链表与树形结构详解', '深入讲解链表（单链表、双链表、循环链表）、二叉树、二叉搜索树等数据结构的原理与应用，并用Python代码逐一实现，强化编程思维。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2640, 'published', '链表,二叉树,数据结构,Python', '第二章 线性与树形结构', 1231, '', NULL, '2026-04-05 11:40:12.891796', '2026-04-05 11:20:16.084654', '2026-04-05 11:40:12.892797', 4, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (15, '图论基础与最短路径算法', '系统讲解图的数据结构（邻接表/邻接矩阵）、广度优先搜索BFS、深度优先搜索DFS，以及Dijkstra和Floyd-Warshall最短路径算法。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2100, 'published', '图论,BFS,DFS,Dijkstra,算法', '第三章 图论算法', 671, '', NULL, '2026-04-05 11:40:12.916442', '2026-04-05 11:20:16.109763', '2026-04-05 11:40:12.917443', 4, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (16, '动态规划入门与经典问题', '彻底理解动态规划的核心思想（重叠子问题、最优子结构、状态转移方程），通过斐波那契、背包问题、最长公共子序列等经典案例掌握DP。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2700, 'published', '动态规划,DP,算法,面试', '第四章 动态规划', 953, '', NULL, '2026-04-05 11:40:12.938396', '2026-04-05 11:20:16.135928', '2026-04-05 11:40:12.938396', 4, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (17, '高等数学 - 极限与导数', '清晰讲解极限的概念与运算法则、导数的定义与求导公式、链式法则、隐函数求导等，配合大量例题练习，帮助大学生夯实数学基础。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 3000, 'published', '高数,极限,导数,微积分', '第一章 极限与导数', 1670, '', NULL, '2026-04-05 11:40:12.964595', '2026-04-05 11:20:16.160111', '2026-04-05 11:40:12.966174', 5, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (18, '线性代数 - 矩阵运算与向量空间', '系统讲解矩阵的加法、乘法、转置、逆矩阵，以及向量空间的基、线性无关、特征值与特征向量的几何意义，配有Python NumPy代码演示。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2700, 'published', '线性代数,矩阵,向量,NumPy', '第二章 线性代数', 980, '', NULL, '2026-04-05 11:40:12.986172', '2026-04-05 11:20:16.195764', '2026-04-05 11:40:12.986172', 5, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (19, '概率论与数理统计基础', '讲解概率论基本概念（古典概型、条件概率、贝叶斯公式）、随机变量及其分布，以及期望、方差等统计量的计算方法，理论结合实际案例。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2400, 'published', '概率论,统计,随机变量,贝叶斯', '第三章 概率统计', 1100, '', NULL, '2026-04-05 11:40:13.010604', '2026-04-05 11:20:16.217983', '2026-04-05 11:40:13.010604', 5, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (20, '大学英语四级写作技巧', '针对CET-4写作考试，讲解议论文、说明文的写作框架与高分模板，分析常见话题的写作思路，提供丰富的句式积累和真题精讲。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 1560, 'published', '英语,四级,写作,CET4', '第一章 写作技巧', 2050, '', NULL, '2026-04-05 11:40:13.047940', '2026-04-05 11:20:16.244196', '2026-04-05 11:40:13.049500', 6, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (21, '英语口语提升 - 日常对话实战', '通过情景模拟学习日常生活中高频使用的英语表达，涵盖自我介绍、购物、点餐、问路、旅行等场景，帮助学习者克服开口说英语的心理障碍。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 1800, 'published', '英语,口语,日常对话,场景', '第二章 口语实战', 1780, '', NULL, '2026-04-05 11:40:13.070154', '2026-04-05 11:20:16.281534', '2026-04-05 11:40:13.074154', 6, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (22, '雅思阅读技巧与方法论', '系统讲解雅思阅读的各类题型（判断、填空、匹配、选择）及其对应的解题技巧，分析长难句分析方法，提高快速定位关键信息的能力。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2100, 'published', '雅思,阅读,雅思备考,技巧', '第三章 阅读技巧', 1320, '', NULL, '2026-04-05 11:40:13.096376', '2026-04-05 11:20:16.301318', '2026-04-05 11:40:13.096376', 6, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (23, '简历制作与面试技巧', '教你如何撰写一份让HR眼前一亮的程序员简历，掌握项目经历的描述方法、自我介绍模板，以及应对技术面试和HR面试的核心技巧。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 1800, 'published', '简历,面试,求职,职业规划', '第一章 求职准备', 3402, '', NULL, '2026-04-05 11:40:13.121713', '2026-04-05 11:20:16.325991', '2026-04-05 11:40:13.121713', 7, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (24, '程序员职业成长路径规划', '分析技术岗从初级到资深、从技术到管理的多条成长路线，讨论如何选择适合自己的方向、持续学习的方法论，以及技术影响力的建立。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 1980, 'published', '职业,成长,规划,程序员', '第二章 职业规划', 2100, '', NULL, '2026-04-05 11:40:13.143928', '2026-04-05 11:20:16.351319', '2026-04-05 11:40:13.143928', 7, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (25, '互联网行业认知与职场礼仪', '全面介绍互联网公司的组织架构、产品研发流程、团队协作模式，以及职场中的沟通技巧、会议礼仪和邮件规范，帮你从学生顺利过渡到职场人。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 1440, 'published', '职场,礼仪,互联网,新人', '第三章 职场指南', 1890, '', NULL, '2026-04-05 11:40:13.168588', '2026-04-05 11:20:16.388645', '2026-04-05 11:40:13.168588', 7, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (26, 'Git版本控制从入门到精通', '详细讲解Git的安装配置、基本操作（add/commit/push/pull）、分支管理（branch/merge/rebase）、冲突解决，以及GitHub协同开发工作流。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 1800, 'published', 'Git,版本控制,GitHub,协作', '第一章 Git基础', 2501, '', NULL, '2026-04-05 11:40:13.191721', '2026-04-05 11:20:16.410863', '2026-04-05 11:40:13.191721', 8, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (27, '计算机网络基础 - TCP/IP与HTTP协议', '从OSI七层模型到TCP/IP四层模型，深入讲解三次握手四次挥手、HTTP请求响应模型、TCP/UDP区别、DNS解析原理等核心网络知识。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2700, 'published', '计算机网络,TCP,HTTP,协议', '第二章 网络协议', 2200, '', NULL, '2026-04-05 11:40:13.215721', '2026-04-05 11:20:16.438645', '2026-04-05 11:40:13.219721', 8, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (28, '操作系统原理 - 进程与线程', '系统讲解操作系统的进程与线程概念、进程状态转换、调度算法、进程间通信（IPC）机制，以及死锁的产生条件与解决方法。', '', 'link', '', 'https://player.bilibili.com/player.html?bvid=BV1qW411N7RU', 2400, 'published', '操作系统,进程,线程,IPC', '第三章 操作系统', 1651, '', NULL, '2026-04-05 11:40:13.253478', '2026-04-05 11:20:16.473529', '2026-04-05 11:40:13.253478', 8, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (29, 'Python基础入门', '本课程为零基础学习者设计，系统讲解Python语言的基础知识。\n\n内容包括：\n- Python环境搭建与开发工具使用\n- 变量、数据类型与运算符\n- 条件判断与循环结构\n- 列表、元组、字典、集合四大数据结构\n- 字符串处理与常用内置函数\n\n通过大量实例和练习，帮助初学者快速掌握Python编程基础。', '', 'upload', '', '', 1800, 'published', 'Python,入门,编程', '第一章 编程基础', 0, '', NULL, '2026-03-30 18:03:30.700456', '2026-04-29 18:03:30.677446', '2026-04-29 18:03:30.700456', 10, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (30, 'Python函数与模块', '深入学习Python函数的定义与使用，掌握函数的参数传递、返回值、作用域等核心概念。\n\n内容包括：\n- 函数定义与调用\n- 参数类型：位置参数、关键字参数、默认参数、*args、**kwargs\n- 函数返回值与lambda表达式\n- 变量的作用域（局部、全局）\n- 模块的导入与使用\n- 常用标准库模块介绍', '', 'upload', '', '', 2100, 'published', 'Python,函数,模块', '第二章 函数编程', 0, '', NULL, '2026-04-09 18:03:30.749670', '2026-04-29 18:03:30.726651', '2026-04-29 18:03:30.749670', 10, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (31, 'Python面向对象编程', '从零理解面向对象编程思想，掌握Python类和对象的实现。\n\n内容包括：\n- 类与对象的概念\n- 类的定义与属性、方法\n- 构造方法 __init__ 与析构方法 __del__\n- 继承与多态\n- 特殊方法（__str__、__repr__、__len__等）\n- 访问控制与属性装饰器', '', 'upload', '', '', 2400, 'published', 'Python,面向对象,OOP', '第三章 面向对象', 1, '', NULL, '2026-04-14 18:03:30.809708', '2026-04-29 18:03:30.772537', '2026-04-29 18:03:30.809708', 10, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (32, 'HTML5与CSS3网页制作', '学习现代网页制作技术，掌握HTML5语义化标签和CSS3样式设计。\n\n内容包括：\n- HTML5文档结构与语义化标签\n- 文本、图像、链接、表格、表单元素\n- CSS3选择器与盒模型\n- Flexbox与Grid布局\n- 响应式设计与媒体查询\n- CSS动画与过渡效果', '', 'upload', '', '', 1500, 'published', 'HTML5,CSS3,前端', '第一章 Web基础', 0, '', NULL, '2026-04-04 18:03:30.857260', '2026-04-29 18:03:30.833369', '2026-04-29 18:03:30.858260', 11, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (33, 'JavaScript核心语法', '系统学习JavaScript语言的核心语法和重要特性。\n\n内容包括：\n- JavaScript变量与数据类型\n- 函数、作用域与闭包\n- 原型与原型链\n- 异步编程：回调、Promise、async/await\n- DOM操作与事件处理\n- ES6+新特性详解', '', 'upload', '', '', 2700, 'published', 'JavaScript,ES6,前端', '第二章 JavaScript', 0, '', NULL, '2026-04-19 18:03:30.918376', '2026-04-29 18:03:30.881513', '2026-04-29 18:03:30.918376', 11, NULL, 4);
INSERT INTO `courses_microcourse` VALUES (34, 'Django Web框架入门', '基于Django框架开发完整的Web应用，掌握MTV开发模式。\n\n内容包括：\n- Django项目与应用创建\n- URL路由配置与视图函数\n- Template模板引擎\n- Django ORM数据库操作\n- 表单处理与数据验证\n- 中间件与会话管理', '', 'upload', '', '', 3000, 'published', 'Django,Web,Python', '第四章 Web框架', 2, '', NULL, '2026-04-24 18:03:31.183286', '2026-04-29 18:03:30.992072', '2026-04-29 18:03:31.183286', 9, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (35, 'MySQL数据库基础', '学习MySQL数据库的安装、配置和SQL基础操作。\n\n内容包括：\n- MySQL安装与配置\n- 数据库与表的创建、修改、删除\n- DML：INSERT、UPDATE、DELETE\n- DQL：SELECT查询与条件过滤\n- 聚合函数与分组统计\n- 多表查询与连接（JOIN）\n- 索引的原理与使用', '', 'upload', '', '', 2000, 'published', 'MySQL,数据库,SQL', '第一章 数据库基础', 0, '', NULL, '2026-04-11 18:03:31.269514', '2026-04-29 18:03:31.246494', '2026-04-29 18:03:31.269514', 3, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (36, 'MySQL索引与查询优化', '深入理解MySQL索引机制，掌握SQL查询优化技巧。\n\n内容包括：\n- B+树索引原理\n- 主键索引、唯一索引、普通索引\n- 复合索引与最左前缀原则\n- EXPLAIN执行计划分析\n- SQL慢查询分析与优化\n- 常见优化技巧与最佳实践', '', 'upload', '', '', 1800, 'published', 'MySQL,索引,优化', '第二章 查询优化', 0, '', NULL, '2026-04-21 18:03:31.329897', '2026-04-29 18:03:31.295713', '2026-04-29 18:03:31.329897', 3, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (37, '排序算法详解', '系统学习各种排序算法的原理、实现和时间复杂度分析。\n\n内容包括：\n- 冒泡排序与选择排序\n- 插入排序与希尔排序\n- 归并排序与快速排序\n- 堆排序与计数排序\n- 各算法的时间复杂度对比分析\n- Python实现与性能测试', '', 'upload', '', '', 2200, 'published', '算法,排序,时间复杂度', '第一章 排序算法', 1, '', NULL, '2026-04-17 18:03:31.400654', '2026-04-29 18:03:31.356256', '2026-04-29 18:03:31.400654', 4, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (38, '链表与二叉树', '掌握链表和二叉树两种重要数据结构的实现与应用。\n\n内容包括：\n- 单链表、双向链表、循环链表\n- 链表节点的插入、删除、查找\n- 二叉树的概念与存储方式\n- 二叉树的遍历（前、中、后、层序）\n- 二叉搜索树（BST）的实现\n- 常见面试题型解析', '', 'upload', '', '', 2500, 'published', '数据结构,链表,二叉树', '第二章 树形结构', 1, '', NULL, '2026-04-23 18:03:31.467365', '2026-04-29 18:03:31.444129', '2026-04-29 18:03:31.467365', 4, NULL, 2);
INSERT INTO `courses_microcourse` VALUES (39, '叫你cs沙二如何一打四', '白车身位控制一打四实操', 'covers/cs2.png', 'upload', 'videos/Desktop_2025.02.07_-_02.41.31.01_-_Trim_FmRFF8X.mp4', '', 18, 'published', 'CS2,枪战', '叫你如何打cs', 2, '', '2026-05-14 03:25:03.330858', '2026-05-14 03:25:03.330858', '2026-05-14 03:24:42.443472', '2026-05-14 03:25:03.330858', 8, 1, 2);

-- ----------------------------
-- Table structure for courses_studyrecord
-- ----------------------------
DROP TABLE IF EXISTS `courses_studyrecord`;
CREATE TABLE `courses_studyrecord`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `watched` tinyint(1) NOT NULL,
  `watch_duration` int NOT NULL,
  `last_study_time` datetime(6) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `course_id` bigint NOT NULL,
  `student_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `courses_studyrecord_student_id_course_id_6ee2faf6_uniq`(`student_id` ASC, `course_id` ASC) USING BTREE,
  INDEX `courses_studyrecord_course_id_0f88a360_fk_courses_microcourse_id`(`course_id` ASC) USING BTREE,
  CONSTRAINT `courses_studyrecord_course_id_0f88a360_fk_courses_microcourse_id` FOREIGN KEY (`course_id`) REFERENCES `courses_microcourse` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `courses_studyrecord_student_id_5b7a08ba_fk_accounts_user_id` FOREIGN KEY (`student_id`) REFERENCES `accounts_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 140 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of courses_studyrecord
-- ----------------------------
INSERT INTO `courses_studyrecord` VALUES (1, 0, 780, '2026-04-05 11:23:54.120019', '2026-04-05 11:23:54.120019', 2, 3);
INSERT INTO `courses_studyrecord` VALUES (2, 0, 248, '2026-04-05 11:23:54.147043', '2026-04-05 11:23:54.147043', 20, 3);
INSERT INTO `courses_studyrecord` VALUES (3, 0, 775, '2026-04-05 11:23:54.171494', '2026-04-05 11:23:54.171494', 28, 3);
INSERT INTO `courses_studyrecord` VALUES (4, 0, 2185, '2026-04-05 11:23:54.207924', '2026-04-05 11:23:54.207924', 17, 3);
INSERT INTO `courses_studyrecord` VALUES (5, 0, 183, '2026-04-05 11:23:54.231017', '2026-04-05 11:23:54.231017', 1, 3);
INSERT INTO `courses_studyrecord` VALUES (6, 0, 1090, '2026-04-05 11:25:18.971470', '2026-04-05 11:25:18.971470', 6, 12);
INSERT INTO `courses_studyrecord` VALUES (7, 0, 242, '2026-04-05 11:25:19.021438', '2026-04-05 11:25:19.021438', 12, 12);
INSERT INTO `courses_studyrecord` VALUES (8, 0, 2081, '2026-04-05 11:25:19.045219', '2026-04-05 11:25:19.045219', 9, 12);
INSERT INTO `courses_studyrecord` VALUES (9, 0, 2082, '2026-04-05 11:25:19.079450', '2026-04-05 11:25:19.079450', 17, 12);
INSERT INTO `courses_studyrecord` VALUES (10, 0, 835, '2026-04-05 11:25:19.106331', '2026-04-05 11:25:19.106331', 1, 12);
INSERT INTO `courses_studyrecord` VALUES (11, 0, 1594, '2026-04-05 11:25:19.139660', '2026-04-05 11:25:19.139660', 15, 12);
INSERT INTO `courses_studyrecord` VALUES (12, 1, 1663, '2026-04-05 11:25:19.167456', '2026-04-05 11:25:19.167456', 26, 12);
INSERT INTO `courses_studyrecord` VALUES (13, 0, 1981, '2026-04-05 11:25:19.189661', '2026-04-05 11:25:19.189661', 9, 11);
INSERT INTO `courses_studyrecord` VALUES (14, 0, 1074, '2026-04-05 11:25:19.215889', '2026-04-05 11:25:19.215889', 20, 11);
INSERT INTO `courses_studyrecord` VALUES (15, 0, 2252, '2026-04-05 11:25:19.239678', '2026-04-05 11:25:19.239678', 10, 11);
INSERT INTO `courses_studyrecord` VALUES (16, 0, 1168, '2026-04-05 11:25:19.347679', '2026-04-05 11:25:19.347679', 24, 11);
INSERT INTO `courses_studyrecord` VALUES (17, 0, 226, '2026-04-05 11:25:19.445211', '2026-04-05 11:25:19.445211', 15, 11);
INSERT INTO `courses_studyrecord` VALUES (18, 0, 1139, '2026-04-05 11:25:19.467452', '2026-04-05 11:25:19.467452', 25, 11);
INSERT INTO `courses_studyrecord` VALUES (19, 0, 1349, '2026-04-05 11:25:19.493638', '2026-04-05 11:25:19.493638', 26, 10);
INSERT INTO `courses_studyrecord` VALUES (20, 0, 1786, '2026-04-05 11:25:19.528538', '2026-04-05 11:25:19.528538', 22, 10);
INSERT INTO `courses_studyrecord` VALUES (21, 0, 1687, '2026-04-05 11:25:19.554776', '2026-04-05 11:25:19.554776', 10, 10);
INSERT INTO `courses_studyrecord` VALUES (22, 0, 326, '2026-04-05 11:25:19.579475', '2026-04-05 11:25:19.579475', 24, 10);
INSERT INTO `courses_studyrecord` VALUES (23, 0, 1886, '2026-04-05 11:25:19.602589', '2026-04-05 11:25:19.602589', 11, 10);
INSERT INTO `courses_studyrecord` VALUES (24, 0, 582, '2026-04-05 11:25:19.623867', '2026-04-05 11:25:19.623867', 27, 10);
INSERT INTO `courses_studyrecord` VALUES (25, 0, 483, '2026-04-05 11:25:19.650783', '2026-04-05 11:25:19.650783', 11, 9);
INSERT INTO `courses_studyrecord` VALUES (26, 0, 1676, '2026-04-05 11:25:19.675423', '2026-04-05 11:25:19.675423', 18, 9);
INSERT INTO `courses_studyrecord` VALUES (27, 0, 1764, '2026-04-05 11:25:19.711880', '2026-04-05 11:25:19.711880', 9, 9);
INSERT INTO `courses_studyrecord` VALUES (28, 1, 2323, '2026-04-05 11:25:19.747676', '2026-04-05 11:25:19.747676', 28, 9);
INSERT INTO `courses_studyrecord` VALUES (29, 0, 1531, '2026-04-05 11:25:19.784111', '2026-04-05 11:25:19.784111', 10, 9);
INSERT INTO `courses_studyrecord` VALUES (30, 0, 206, '2026-04-05 11:25:19.806331', '2026-04-05 11:25:19.806331', 4, 9);
INSERT INTO `courses_studyrecord` VALUES (31, 0, 1460, '2026-04-05 11:25:19.844546', '2026-04-05 11:25:19.844546', 24, 9);
INSERT INTO `courses_studyrecord` VALUES (32, 0, 644, '2026-04-05 11:25:19.867426', '2026-04-05 11:25:19.867426', 26, 8);
INSERT INTO `courses_studyrecord` VALUES (33, 0, 871, '2026-04-05 11:25:19.889642', '2026-04-05 11:25:19.889642', 1, 8);
INSERT INTO `courses_studyrecord` VALUES (34, 0, 1165, '2026-04-05 11:25:19.917418', '2026-04-05 11:25:19.917418', 8, 8);
INSERT INTO `courses_studyrecord` VALUES (35, 0, 1266, '2026-04-05 11:25:19.950750', '2026-04-05 11:25:19.950750', 17, 8);
INSERT INTO `courses_studyrecord` VALUES (36, 0, 208, '2026-04-05 11:25:19.977881', '2026-04-05 11:25:19.977881', 2, 8);
INSERT INTO `courses_studyrecord` VALUES (37, 0, 719, '2026-04-05 11:25:20.000766', '2026-04-05 11:25:20.000766', 1, 7);
INSERT INTO `courses_studyrecord` VALUES (38, 0, 1384, '2026-04-05 11:25:20.022966', '2026-04-05 11:25:20.022966', 10, 7);
INSERT INTO `courses_studyrecord` VALUES (39, 0, 1338, '2026-04-05 11:25:20.047641', '2026-04-05 11:25:20.047641', 20, 7);
INSERT INTO `courses_studyrecord` VALUES (40, 0, 1364, '2026-04-05 11:25:20.072967', '2026-04-05 11:25:20.072967', 4, 7);
INSERT INTO `courses_studyrecord` VALUES (41, 0, 1406, '2026-04-05 11:25:20.099340', '2026-04-05 11:25:20.099340', 11, 7);
INSERT INTO `courses_studyrecord` VALUES (42, 0, 1178, '2026-04-05 11:25:20.123460', '2026-04-05 11:25:20.123460', 25, 7);
INSERT INTO `courses_studyrecord` VALUES (43, 0, 2034, '2026-04-05 11:25:20.145219', '2026-04-05 11:25:20.145219', 8, 7);
INSERT INTO `courses_studyrecord` VALUES (44, 0, 933, '2026-04-05 11:25:20.167416', '2026-04-05 11:25:20.167416', 23, 7);
INSERT INTO `courses_studyrecord` VALUES (45, 0, 577, '2026-04-05 11:25:20.194143', '2026-04-05 11:25:20.194143', 3, 7);
INSERT INTO `courses_studyrecord` VALUES (46, 1, 2540, '2026-04-05 11:25:20.217412', '2026-04-05 11:25:20.217412', 16, 6);
INSERT INTO `courses_studyrecord` VALUES (47, 0, 284, '2026-04-05 11:25:20.243626', '2026-04-05 11:25:20.243626', 25, 6);
INSERT INTO `courses_studyrecord` VALUES (48, 0, 267, '2026-04-05 11:25:20.315848', '2026-04-05 11:25:20.315848', 13, 6);
INSERT INTO `courses_studyrecord` VALUES (49, 0, 1215, '2026-04-05 11:25:22.099163', '2026-04-05 11:25:22.099163', 14, 6);
INSERT INTO `courses_studyrecord` VALUES (50, 0, 1580, '2026-04-05 11:25:24.962709', '2026-04-05 11:25:24.962709', 15, 6);
INSERT INTO `courses_studyrecord` VALUES (51, 0, 1992, '2026-04-05 11:25:26.318156', '2026-04-05 11:25:26.318156', 27, 6);
INSERT INTO `courses_studyrecord` VALUES (52, 0, 1764, '2026-04-05 11:25:30.340739', '2026-04-05 11:25:30.340739', 22, 6);
INSERT INTO `courses_studyrecord` VALUES (53, 0, 1643, '2026-04-05 11:25:33.178573', '2026-04-05 11:25:33.178573', 19, 3);
INSERT INTO `courses_studyrecord` VALUES (54, 0, 1990, '2026-04-05 11:25:35.606240', '2026-04-05 11:25:35.606240', 11, 3);
INSERT INTO `courses_studyrecord` VALUES (55, 0, 1490, '2026-04-05 11:25:42.550556', '2026-04-05 11:25:42.550556', 26, 3);
INSERT INTO `courses_studyrecord` VALUES (56, 1, 2663, '2026-04-05 11:25:42.594785', '2026-04-05 11:25:42.594785', 27, 3);
INSERT INTO `courses_studyrecord` VALUES (57, 0, 1698, '2026-04-05 11:25:45.683874', '2026-04-05 11:25:45.683874', 13, 3);
INSERT INTO `courses_studyrecord` VALUES (58, 0, 2189, '2026-04-05 11:25:46.798925', '2026-04-05 11:25:46.798925', 9, 3);
INSERT INTO `courses_studyrecord` VALUES (59, 0, 1429, '2026-04-05 11:25:48.150549', '2026-04-05 11:25:48.150549', 8, 3);
INSERT INTO `courses_studyrecord` VALUES (60, 0, 656, '2026-04-05 11:26:02.542828', '2026-04-05 11:26:02.542828', 21, 12);
INSERT INTO `courses_studyrecord` VALUES (61, 1, 2015, '2026-04-05 11:26:07.260959', '2026-04-05 11:26:07.260959', 3, 12);
INSERT INTO `courses_studyrecord` VALUES (62, 0, 1373, '2026-04-05 11:26:09.926014', '2026-04-05 11:26:09.926014', 10, 12);
INSERT INTO `courses_studyrecord` VALUES (63, 0, 895, '2026-04-05 11:26:12.187957', '2026-04-05 11:26:12.187957', 20, 12);
INSERT INTO `courses_studyrecord` VALUES (64, 0, 421, '2026-04-05 11:26:15.099686', '2026-04-05 11:26:15.099686', 1, 11);
INSERT INTO `courses_studyrecord` VALUES (65, 0, 2152, '2026-04-05 11:26:17.792525', '2026-04-05 11:26:17.792525', 7, 11);
INSERT INTO `courses_studyrecord` VALUES (66, 0, 1490, '2026-04-05 11:26:20.292908', '2026-04-05 11:26:20.292908', 23, 11);
INSERT INTO `courses_studyrecord` VALUES (67, 1, 2466, '2026-04-05 11:26:22.142429', '2026-04-05 11:26:22.142429', 18, 11);
INSERT INTO `courses_studyrecord` VALUES (68, 0, 850, '2026-04-05 11:26:24.133761', '2026-04-05 11:26:24.133761', 2, 11);
INSERT INTO `courses_studyrecord` VALUES (69, 0, 1539, '2026-04-05 11:26:24.192389', '2026-04-05 11:26:24.192389', 27, 11);
INSERT INTO `courses_studyrecord` VALUES (70, 0, 2556, '2026-04-05 11:26:24.279733', '2026-04-05 11:26:24.279733', 17, 11);
INSERT INTO `courses_studyrecord` VALUES (71, 0, 303, '2026-04-05 11:26:24.338392', '2026-04-05 11:26:24.338392', 17, 10);
INSERT INTO `courses_studyrecord` VALUES (72, 0, 716, '2026-04-05 11:26:24.398840', '2026-04-05 11:26:24.398840', 2, 10);
INSERT INTO `courses_studyrecord` VALUES (73, 0, 2046, '2026-04-05 11:26:24.447938', '2026-04-05 11:26:24.447938', 16, 10);
INSERT INTO `courses_studyrecord` VALUES (74, 0, 1230, '2026-04-05 11:26:24.493985', '2026-04-05 11:26:24.493985', 13, 10);
INSERT INTO `courses_studyrecord` VALUES (75, 0, 1818, '2026-04-05 11:26:24.555062', '2026-04-05 11:26:24.555062', 8, 10);
INSERT INTO `courses_studyrecord` VALUES (76, 0, 1094, '2026-04-05 11:26:24.605053', '2026-04-05 11:26:24.605053', 28, 10);
INSERT INTO `courses_studyrecord` VALUES (77, 0, 1363, '2026-04-05 11:26:24.653496', '2026-04-05 11:26:24.653496', 21, 10);
INSERT INTO `courses_studyrecord` VALUES (78, 0, 917, '2026-04-05 11:26:24.699501', '2026-04-05 11:26:24.699501', 20, 10);
INSERT INTO `courses_studyrecord` VALUES (79, 0, 1446, '2026-04-05 11:26:24.759044', '2026-04-05 11:26:24.759044', 6, 10);
INSERT INTO `courses_studyrecord` VALUES (80, 0, 1247, '2026-04-05 11:26:29.160517', '2026-04-05 11:26:29.160517', 27, 9);
INSERT INTO `courses_studyrecord` VALUES (81, 0, 475, '2026-04-05 11:26:32.971807', '2026-04-05 11:26:32.971807', 2, 9);
INSERT INTO `courses_studyrecord` VALUES (82, 0, 527, '2026-04-05 11:26:43.726887', '2026-04-05 11:26:43.726887', 5, 9);
INSERT INTO `courses_studyrecord` VALUES (83, 0, 251, '2026-04-05 11:26:47.366657', '2026-04-05 11:26:47.366657', 6, 9);
INSERT INTO `courses_studyrecord` VALUES (84, 1, 2951, '2026-04-05 11:26:49.097529', '2026-04-05 11:26:49.097529', 17, 9);
INSERT INTO `courses_studyrecord` VALUES (85, 0, 1496, '2026-04-05 11:26:52.601384', '2026-04-05 11:26:52.601384', 21, 9);
INSERT INTO `courses_studyrecord` VALUES (86, 0, 245, '2026-04-05 11:26:54.547342', '2026-04-05 11:26:54.547342', 20, 9);
INSERT INTO `courses_studyrecord` VALUES (87, 1, 2586, '2026-04-05 11:26:56.954405', '2026-04-05 11:26:56.954405', 10, 8);
INSERT INTO `courses_studyrecord` VALUES (88, 0, 779, '2026-04-05 11:26:57.467489', '2026-04-05 11:26:57.467489', 15, 8);
INSERT INTO `courses_studyrecord` VALUES (89, 0, 236, '2026-04-05 11:26:57.537738', '2026-04-05 11:26:57.537738', 4, 8);
INSERT INTO `courses_studyrecord` VALUES (90, 0, 1798, '2026-04-05 11:26:57.604490', '2026-04-05 11:26:57.604490', 7, 8);
INSERT INTO `courses_studyrecord` VALUES (91, 0, 227, '2026-04-05 11:26:57.667270', '2026-04-05 11:26:57.667270', 23, 8);
INSERT INTO `courses_studyrecord` VALUES (92, 0, 1791, '2026-04-05 11:26:57.702831', '2026-04-05 11:26:57.702831', 13, 8);
INSERT INTO `courses_studyrecord` VALUES (93, 0, 794, '2026-04-05 11:26:58.932137', '2026-04-05 11:26:58.932137', 12, 8);
INSERT INTO `courses_studyrecord` VALUES (94, 0, 2032, '2026-04-05 11:26:59.909900', '2026-04-05 11:26:59.909900', 11, 8);
INSERT INTO `courses_studyrecord` VALUES (95, 0, 3225, '2026-04-05 11:26:59.971022', '2026-04-05 11:26:59.971022', 9, 7);
INSERT INTO `courses_studyrecord` VALUES (96, 0, 1960, '2026-04-05 11:27:00.054359', '2026-04-05 11:27:00.054359', 19, 7);
INSERT INTO `courses_studyrecord` VALUES (97, 1, 2343, '2026-04-05 11:27:00.137676', '2026-04-05 11:27:00.137676', 28, 7);
INSERT INTO `courses_studyrecord` VALUES (98, 0, 858, '2026-04-05 11:27:00.188426', '2026-04-05 11:27:00.188426', 6, 7);
INSERT INTO `courses_studyrecord` VALUES (99, 0, 1927, '2026-04-05 11:27:00.237671', '2026-04-05 11:27:00.237671', 9, 6);
INSERT INTO `courses_studyrecord` VALUES (100, 0, 1097, '2026-04-05 11:27:00.282123', '2026-04-05 11:27:00.282123', 23, 6);
INSERT INTO `courses_studyrecord` VALUES (101, 0, 358, '2026-04-05 11:27:00.332119', '2026-04-05 11:27:00.332119', 8, 6);
INSERT INTO `courses_studyrecord` VALUES (102, 0, 317, '2026-04-05 11:27:00.393221', '2026-04-05 11:27:00.393221', 7, 6);
INSERT INTO `courses_studyrecord` VALUES (103, 0, 177, '2026-04-05 11:27:00.456642', '2026-04-05 11:27:00.456642', 20, 6);
INSERT INTO `courses_studyrecord` VALUES (104, 1, 744, '2026-04-09 16:59:45.626824', '2026-04-05 11:27:00.515488', 16, 3);
INSERT INTO `courses_studyrecord` VALUES (105, 0, 1685, '2026-04-05 11:27:00.563884', '2026-04-05 11:27:00.563884', 24, 3);
INSERT INTO `courses_studyrecord` VALUES (106, 0, 984, '2026-04-05 11:27:00.610067', '2026-04-05 11:27:00.610067', 25, 3);
INSERT INTO `courses_studyrecord` VALUES (107, 0, 687, '2026-04-05 11:27:40.442425', '2026-04-05 11:27:40.442425', 2, 12);
INSERT INTO `courses_studyrecord` VALUES (108, 0, 485, '2026-04-05 11:27:40.470186', '2026-04-05 11:27:40.470186', 23, 12);
INSERT INTO `courses_studyrecord` VALUES (109, 0, 2341, '2026-04-05 11:27:40.505963', '2026-04-05 11:27:40.505963', 27, 12);
INSERT INTO `courses_studyrecord` VALUES (110, 0, 1741, '2026-04-05 11:27:40.531284', '2026-04-05 11:27:40.531284', 22, 12);
INSERT INTO `courses_studyrecord` VALUES (111, 0, 733, '2026-04-05 11:27:40.554408', '2026-04-05 11:27:40.554408', 25, 12);
INSERT INTO `courses_studyrecord` VALUES (112, 0, 986, '2026-04-05 11:27:40.579734', '2026-04-05 11:27:40.579734', 11, 12);
INSERT INTO `courses_studyrecord` VALUES (113, 0, 417, '2026-04-05 11:27:40.614626', '2026-04-05 11:27:40.614626', 8, 12);
INSERT INTO `courses_studyrecord` VALUES (114, 0, 1034, '2026-04-05 11:27:40.636852', '2026-04-05 11:27:40.636852', 6, 11);
INSERT INTO `courses_studyrecord` VALUES (115, 0, 451, '2026-04-05 11:27:40.664659', '2026-04-05 11:27:40.664659', 11, 11);
INSERT INTO `courses_studyrecord` VALUES (116, 0, 1537, '2026-04-05 11:27:40.686970', '2026-04-05 11:27:40.686970', 22, 11);
INSERT INTO `courses_studyrecord` VALUES (117, 0, 197, '2026-04-05 11:27:40.714752', '2026-04-05 11:27:40.714752', 23, 10);
INSERT INTO `courses_studyrecord` VALUES (118, 0, 653, '2026-04-05 11:27:40.736869', '2026-04-05 11:27:40.736869', 1, 10);
INSERT INTO `courses_studyrecord` VALUES (119, 0, 1108, '2026-04-05 11:27:40.845812', '2026-04-05 11:27:40.845812', 5, 10);
INSERT INTO `courses_studyrecord` VALUES (120, 0, 524, '2026-04-05 11:27:40.929733', '2026-04-05 11:27:40.929733', 8, 9);
INSERT INTO `courses_studyrecord` VALUES (121, 0, 1052, '2026-04-05 11:27:40.967057', '2026-04-05 11:27:40.967057', 19, 9);
INSERT INTO `courses_studyrecord` VALUES (122, 0, 1051, '2026-04-05 11:27:40.990854', '2026-04-05 11:27:40.990854', 23, 9);
INSERT INTO `courses_studyrecord` VALUES (123, 0, 1323, '2026-04-05 11:27:41.025739', '2026-04-05 11:27:41.025739', 5, 8);
INSERT INTO `courses_studyrecord` VALUES (124, 0, 499, '2026-04-05 11:27:41.048837', '2026-04-05 11:27:41.048837', 22, 8);
INSERT INTO `courses_studyrecord` VALUES (125, 0, 960, '2026-04-05 11:27:41.074169', '2026-04-05 11:27:41.074169', 9, 8);
INSERT INTO `courses_studyrecord` VALUES (126, 1, 2689, '2026-04-05 11:27:41.097956', '2026-04-05 11:27:41.097956', 27, 8);
INSERT INTO `courses_studyrecord` VALUES (127, 0, 411, '2026-04-05 11:27:41.124162', '2026-04-05 11:27:41.124162', 18, 8);
INSERT INTO `courses_studyrecord` VALUES (128, 0, 1283, '2026-04-05 11:27:41.148161', '2026-04-05 11:27:41.148161', 22, 7);
INSERT INTO `courses_studyrecord` VALUES (129, 0, 1995, '2026-04-05 11:27:41.172615', '2026-04-05 11:27:41.172615', 27, 7);
INSERT INTO `courses_studyrecord` VALUES (130, 0, 1580, '2026-04-05 11:27:41.207503', '2026-04-05 11:27:41.207503', 21, 7);
INSERT INTO `courses_studyrecord` VALUES (131, 0, 413, '2026-04-05 11:27:41.243274', '2026-04-05 11:27:41.243274', 2, 7);
INSERT INTO `courses_studyrecord` VALUES (132, 0, 1619, '2026-04-05 11:27:41.270187', '2026-04-05 11:27:41.270187', 18, 6);
INSERT INTO `courses_studyrecord` VALUES (133, 0, 2025, '2026-04-05 11:27:41.301964', '2026-04-05 11:27:41.301964', 17, 6);
INSERT INTO `courses_studyrecord` VALUES (134, 0, 1093, '2026-04-05 11:27:41.329964', '2026-04-05 11:27:41.329964', 3, 6);
INSERT INTO `courses_studyrecord` VALUES (135, 1, 1948, '2026-04-08 06:24:59.454889', '2026-04-05 11:27:41.357169', 5, 3);
INSERT INTO `courses_studyrecord` VALUES (136, 0, 1954, '2026-04-05 11:27:41.385574', '2026-04-05 11:27:41.385574', 7, 3);
INSERT INTO `courses_studyrecord` VALUES (137, 1, 575, '2026-04-08 06:57:19.612713', '2026-04-08 06:38:50.417759', 23, 3);
INSERT INTO `courses_studyrecord` VALUES (138, 1, 5, '2026-05-14 03:21:47.265232', '2026-05-14 03:21:32.754514', 34, 3);
INSERT INTO `courses_studyrecord` VALUES (139, 1, 0, '2026-05-14 03:25:27.643755', '2026-05-14 03:25:27.621735', 39, 3);

-- ----------------------------
-- Table structure for django_admin_log
-- ----------------------------
DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE `django_admin_log`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `object_repr` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NULL DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `django_admin_log_content_type_id_c4bce8eb_fk_django_co`(`content_type_id` ASC) USING BTREE,
  INDEX `django_admin_log_user_id_c564eba6_fk_accounts_user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `django_admin_log_chk_1` CHECK (`action_flag` >= 0)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of django_admin_log
-- ----------------------------

-- ----------------------------
-- Table structure for django_content_type
-- ----------------------------
DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE `django_content_type`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `django_content_type_app_label_model_76bd3d3b_uniq`(`app_label` ASC, `model` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of django_content_type
-- ----------------------------
INSERT INTO `django_content_type` VALUES (7, 'accounts', 'emailverificationcode');
INSERT INTO `django_content_type` VALUES (6, 'accounts', 'user');
INSERT INTO `django_content_type` VALUES (1, 'admin', 'logentry');
INSERT INTO `django_content_type` VALUES (3, 'auth', 'group');
INSERT INTO `django_content_type` VALUES (2, 'auth', 'permission');
INSERT INTO `django_content_type` VALUES (4, 'contenttypes', 'contenttype');
INSERT INTO `django_content_type` VALUES (8, 'courses', 'category');
INSERT INTO `django_content_type` VALUES (10, 'courses', 'coursecomment');
INSERT INTO `django_content_type` VALUES (9, 'courses', 'microcourse');
INSERT INTO `django_content_type` VALUES (11, 'courses', 'studyrecord');
INSERT INTO `django_content_type` VALUES (12, 'quiz', 'exam');
INSERT INTO `django_content_type` VALUES (16, 'quiz', 'examquestion');
INSERT INTO `django_content_type` VALUES (13, 'quiz', 'examrecord');
INSERT INTO `django_content_type` VALUES (14, 'quiz', 'question');
INSERT INTO `django_content_type` VALUES (18, 'quiz', 'questionbank');
INSERT INTO `django_content_type` VALUES (15, 'quiz', 'questionoption');
INSERT INTO `django_content_type` VALUES (17, 'quiz', 'studentanswer');
INSERT INTO `django_content_type` VALUES (5, 'sessions', 'session');

-- ----------------------------
-- Table structure for django_migrations
-- ----------------------------
DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE `django_migrations`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of django_migrations
-- ----------------------------
INSERT INTO `django_migrations` VALUES (1, 'contenttypes', '0001_initial', '2026-04-05 10:18:36.471089');
INSERT INTO `django_migrations` VALUES (2, 'contenttypes', '0002_remove_content_type_name', '2026-04-05 10:18:37.930114');
INSERT INTO `django_migrations` VALUES (3, 'auth', '0001_initial', '2026-04-05 10:18:40.610017');
INSERT INTO `django_migrations` VALUES (4, 'auth', '0002_alter_permission_name_max_length', '2026-04-05 10:18:41.040224');
INSERT INTO `django_migrations` VALUES (5, 'auth', '0003_alter_user_email_max_length', '2026-04-05 10:18:41.072223');
INSERT INTO `django_migrations` VALUES (6, 'auth', '0004_alter_user_username_opts', '2026-04-05 10:18:41.107171');
INSERT INTO `django_migrations` VALUES (7, 'auth', '0005_alter_user_last_login_null', '2026-04-05 10:18:41.140507');
INSERT INTO `django_migrations` VALUES (8, 'auth', '0006_require_contenttypes_0002', '2026-04-05 10:18:41.171274');
INSERT INTO `django_migrations` VALUES (9, 'auth', '0007_alter_validators_add_error_messages', '2026-04-05 10:18:41.196528');
INSERT INTO `django_migrations` VALUES (10, 'auth', '0008_alter_user_username_max_length', '2026-04-05 10:18:41.229664');
INSERT INTO `django_migrations` VALUES (11, 'auth', '0009_alter_user_last_name_max_length', '2026-04-05 10:18:41.262791');
INSERT INTO `django_migrations` VALUES (12, 'auth', '0010_alter_group_name_max_length', '2026-04-05 10:18:41.341500');
INSERT INTO `django_migrations` VALUES (13, 'auth', '0011_update_proxy_permissions', '2026-04-05 10:18:41.366001');
INSERT INTO `django_migrations` VALUES (14, 'auth', '0012_alter_user_first_name_max_length', '2026-04-05 10:18:41.399115');
INSERT INTO `django_migrations` VALUES (15, 'accounts', '0001_initial', '2026-04-05 10:18:44.422471');
INSERT INTO `django_migrations` VALUES (16, 'accounts', '0002_emailverificationcode', '2026-04-05 10:18:44.695252');
INSERT INTO `django_migrations` VALUES (17, 'admin', '0001_initial', '2026-04-05 10:18:45.867490');
INSERT INTO `django_migrations` VALUES (18, 'admin', '0002_logentry_remove_auto_add', '2026-04-05 10:18:45.923489');
INSERT INTO `django_migrations` VALUES (19, 'admin', '0003_logentry_add_action_flag_choices', '2026-04-05 10:18:45.960004');
INSERT INTO `django_migrations` VALUES (20, 'courses', '0001_initial', '2026-04-05 10:18:51.167320');
INSERT INTO `django_migrations` VALUES (21, 'quiz', '0001_initial', '2026-04-05 10:18:58.495336');
INSERT INTO `django_migrations` VALUES (22, 'quiz', '0002_question_related_course', '2026-04-05 10:18:59.149894');
INSERT INTO `django_migrations` VALUES (23, 'quiz', '0003_remove_question_related_course_questionbank_and_more', '2026-04-05 10:19:02.474826');
INSERT INTO `django_migrations` VALUES (24, 'sessions', '0001_initial', '2026-04-05 10:19:02.900152');

-- ----------------------------
-- Table structure for django_session
-- ----------------------------
DROP TABLE IF EXISTS `django_session`;
CREATE TABLE `django_session`  (
  `session_key` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`) USING BTREE,
  INDEX `django_session_expire_date_a5c62663`(`expire_date` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of django_session
-- ----------------------------
INSERT INTO `django_session` VALUES ('0u5v1l0f7hijot835e7i5c1bn3ueg30s', '.eJxVjEEOwiAQRe_C2hBoGSgu3XsGMsOAVA0kpV0Z765NutDtf-_9lwi4rSVsPS1hZnEWgzj9boTxkeoO-I711mRsdV1mkrsiD9rltXF6Xg7376BgL9_a0qhsspCMJeXQO_CaNTOwo-zBj4ajyxMqQIQhRtYGQJFHl53RE4n3B95jN90:1wNtAz:Zr7eIillJ_bWlkTWBNN6hTv10LZeI4fK7k-G2VeoRQE', '2026-05-29 14:06:05.216172');
INSERT INTO `django_session` VALUES ('ib2j6jhzd068cb8krv6ros3ycg4uu4bw', '.eJxVjEEOwiAQRe_C2pAOCHVcuu8ZyAxDpWpoUtqV8e7SpAvdvv_ef6tA25rDVtMSJlFXZdXplzHFZyr7IA8q91nHuazLxHpX9LFWPcySXrfD_TvIVHOrgaJFb9hdHBjoABOhRxQZocdGhc5jMj1S58lbYeuiFWBolWEPUX2-z9s3nw:1wAv29:KA2I6r-XM26Joeu5zjsdD9e7xWUCdLolKHDxJy4b3g0', '2026-04-23 19:27:21.778978');
INSERT INTO `django_session` VALUES ('nll6cqcf62d5qtp9qbcnxs4cqcr9f7na', '.eJxVjEEOwiAQRe_C2pAOCHVcuu8ZyAxDpWpoUtqV8e7SpAvdvv_ef6tA25rDVtMSJlFXZdXplzHFZyr7IA8q91nHuazLxHpX9LFWPcySXrfD_TvIVHOrgaJFb9hdHBjoABOhRxQZocdGhc5jMj1S58lbYeuiFWBolWEPUX2-z9s3nw:1wI9Ly:s-sTsvCd6l08nZ6yXGWKUXEOW1Po5jo6TViLqo3Butc', '2026-05-13 18:09:42.640131');

-- ----------------------------
-- Table structure for quiz_exam
-- ----------------------------
DROP TABLE IF EXISTS `quiz_exam`;
CREATE TABLE `quiz_exam`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `time_limit` int NOT NULL,
  `start_time` datetime(6) NULL DEFAULT NULL,
  `end_time` datetime(6) NULL DEFAULT NULL,
  `status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pass_score` int NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `related_course_id` bigint NULL DEFAULT NULL,
  `teacher_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `quiz_exam_related_course_id_a0895ca9_fk_courses_microcourse_id`(`related_course_id` ASC) USING BTREE,
  INDEX `quiz_exam_teacher_id_3184f78f_fk_accounts_user_id`(`teacher_id` ASC) USING BTREE,
  CONSTRAINT `quiz_exam_related_course_id_a0895ca9_fk_courses_microcourse_id` FOREIGN KEY (`related_course_id`) REFERENCES `courses_microcourse` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `quiz_exam_teacher_id_3184f78f_fk_accounts_user_id` FOREIGN KEY (`teacher_id`) REFERENCES `accounts_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of quiz_exam
-- ----------------------------
INSERT INTO `quiz_exam` VALUES (1, 'Python基础入门测验', '考查Python变量、数据类型、字符串操作等基础知识，限时30分钟。', 30, NULL, NULL, 'published', 60, '2026-04-05 11:22:22.301672', 1, 2);
INSERT INTO `quiz_exam` VALUES (2, 'Python函数与模块化编程测验', '考查Python函数的参数传递、闭包、装饰器、模块导入等知识，限时30分钟。', 30, NULL, NULL, 'published', 60, '2026-04-05 11:22:23.034004', 2, 2);
INSERT INTO `quiz_exam` VALUES (3, 'Python面向对象编程测验', '考查类与对象、继承多态、特殊方法、封装等核心知识点，限时35分钟。', 35, NULL, NULL, 'published', 60, '2026-04-05 11:22:56.697980', 3, 2);
INSERT INTO `quiz_exam` VALUES (4, 'Python数据处理综合测验', '考查Python异常处理、文件IO、Pandas基础，限时25分钟。', 25, NULL, NULL, 'published', 60, '2026-04-05 11:22:59.514638', 4, 2);
INSERT INTO `quiz_exam` VALUES (5, 'HTML5与CSS3基础测验', '考查HTML5语义化标签、CSS选择器、盒模型、Flexbox布局等知识，限时25分钟。', 25, NULL, NULL, 'published', 60, '2026-04-05 11:22:59.828655', 6, 4);
INSERT INTO `quiz_exam` VALUES (6, 'JavaScript与Vue3核心测验', '考查JavaScript数据类型、异步编程、ES6+特性，以及Vue3响应式原理，限时35分钟。', 35, NULL, NULL, 'published', 60, '2026-04-05 11:23:00.251060', 7, 4);
INSERT INTO `quiz_exam` VALUES (7, 'MySQL数据库基础测验', '考查SQL基本操作、聚合函数、索引原理、数据库设计范式，限时30分钟。', 30, NULL, NULL, 'published', 60, '2026-04-05 11:23:00.663833', 10, 5);
INSERT INTO `quiz_exam` VALUES (8, 'NoSQL与缓存技术测验', '考查Redis数据类型、持久化、分布式锁，以及MongoDB文档查询，限时25分钟。', 25, NULL, NULL, 'published', 60, '2026-04-05 11:23:02.244236', 11, 5);
INSERT INTO `quiz_exam` VALUES (9, '排序算法与复杂度分析测验', '考查各类排序算法原理、时间复杂度、稳定排序判断，限时25分钟。', 25, NULL, NULL, 'published', 60, '2026-04-05 11:23:02.618483', 13, 4);
INSERT INTO `quiz_exam` VALUES (10, '数据结构综合测验', '考查链表操作、二叉树遍历、栈和队列的应用场景，限时30分钟。', 30, NULL, NULL, 'published', 60, '2026-04-05 11:23:02.994226', 14, 4);
INSERT INTO `quiz_exam` VALUES (11, '算法与数据结构进阶测验', '考查动态规划、贪心算法、图论算法的高级应用，限时35分钟。', 35, NULL, NULL, 'published', 65, '2026-04-05 11:23:03.429398', 16, 4);
INSERT INTO `quiz_exam` VALUES (12, '职业素养与计算机基础综合测验', '考查Git操作、TCP/IP协议、HTTP状态码、简历面试技巧，限时30分钟。', 30, NULL, NULL, 'published', 60, '2026-04-05 11:23:03.865495', 23, 4);
INSERT INTO `quiz_exam` VALUES (13, 'Python全面测验', '覆盖Python基础、函数、面向对象三大模块，限时40分钟。', 40, NULL, NULL, 'published', 35, '2026-04-29 18:08:35.037494', NULL, 2);
INSERT INTO `quiz_exam` VALUES (14, 'Web前端开发测验', '考察HTML5/CSS3与JavaScript核心知识，限时30分钟。', 30, NULL, NULL, 'published', 25, '2026-04-29 18:08:35.160115', NULL, 2);
INSERT INTO `quiz_exam` VALUES (15, '后端开发综合测验', '涵盖Django框架与MySQL数据库知识，限时30分钟。', 30, NULL, NULL, 'published', 25, '2026-04-29 18:08:35.230376', NULL, 2);
INSERT INTO `quiz_exam` VALUES (16, '算法与数据结构测验', '考察排序算法与常见数据结构，限时25分钟。', 25, NULL, NULL, 'published', 20, '2026-04-29 18:08:35.288347', NULL, 2);

-- ----------------------------
-- Table structure for quiz_examquestion
-- ----------------------------
DROP TABLE IF EXISTS `quiz_examquestion`;
CREATE TABLE `quiz_examquestion`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `score` int NOT NULL,
  `order` int NOT NULL,
  `exam_id` bigint NOT NULL,
  `question_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `quiz_examquestion_exam_id_question_id_2318d739_uniq`(`exam_id` ASC, `question_id` ASC) USING BTREE,
  INDEX `quiz_examquestion_question_id_0da0877d_fk_quiz_question_id`(`question_id` ASC) USING BTREE,
  CONSTRAINT `quiz_examquestion_exam_id_9029b73d_fk_quiz_exam_id` FOREIGN KEY (`exam_id`) REFERENCES `quiz_exam` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `quiz_examquestion_question_id_0da0877d_fk_quiz_question_id` FOREIGN KEY (`question_id`) REFERENCES `quiz_question` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 200 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of quiz_examquestion
-- ----------------------------
INSERT INTO `quiz_examquestion` VALUES (1, 5, 0, 1, 1);
INSERT INTO `quiz_examquestion` VALUES (2, 5, 1, 1, 2);
INSERT INTO `quiz_examquestion` VALUES (3, 5, 2, 1, 3);
INSERT INTO `quiz_examquestion` VALUES (4, 5, 3, 1, 4);
INSERT INTO `quiz_examquestion` VALUES (5, 5, 4, 1, 5);
INSERT INTO `quiz_examquestion` VALUES (6, 5, 5, 1, 6);
INSERT INTO `quiz_examquestion` VALUES (7, 5, 6, 1, 7);
INSERT INTO `quiz_examquestion` VALUES (8, 5, 7, 1, 8);
INSERT INTO `quiz_examquestion` VALUES (9, 5, 8, 1, 9);
INSERT INTO `quiz_examquestion` VALUES (10, 5, 9, 1, 10);
INSERT INTO `quiz_examquestion` VALUES (11, 5, 10, 1, 11);
INSERT INTO `quiz_examquestion` VALUES (12, 5, 11, 1, 12);
INSERT INTO `quiz_examquestion` VALUES (13, 5, 12, 1, 13);
INSERT INTO `quiz_examquestion` VALUES (14, 5, 13, 1, 14);
INSERT INTO `quiz_examquestion` VALUES (15, 5, 14, 1, 15);
INSERT INTO `quiz_examquestion` VALUES (16, 5, 15, 1, 16);
INSERT INTO `quiz_examquestion` VALUES (17, 5, 16, 1, 17);
INSERT INTO `quiz_examquestion` VALUES (18, 5, 17, 1, 18);
INSERT INTO `quiz_examquestion` VALUES (19, 5, 18, 1, 19);
INSERT INTO `quiz_examquestion` VALUES (20, 5, 19, 1, 20);
INSERT INTO `quiz_examquestion` VALUES (21, 5, 0, 2, 19);
INSERT INTO `quiz_examquestion` VALUES (22, 5, 1, 2, 20);
INSERT INTO `quiz_examquestion` VALUES (23, 5, 2, 2, 21);
INSERT INTO `quiz_examquestion` VALUES (24, 5, 3, 2, 22);
INSERT INTO `quiz_examquestion` VALUES (25, 5, 4, 2, 23);
INSERT INTO `quiz_examquestion` VALUES (26, 5, 5, 2, 24);
INSERT INTO `quiz_examquestion` VALUES (27, 5, 6, 2, 25);
INSERT INTO `quiz_examquestion` VALUES (28, 5, 7, 2, 26);
INSERT INTO `quiz_examquestion` VALUES (29, 5, 8, 2, 27);
INSERT INTO `quiz_examquestion` VALUES (30, 5, 9, 2, 28);
INSERT INTO `quiz_examquestion` VALUES (31, 5, 10, 2, 29);
INSERT INTO `quiz_examquestion` VALUES (32, 5, 11, 2, 30);
INSERT INTO `quiz_examquestion` VALUES (33, 5, 12, 2, 31);
INSERT INTO `quiz_examquestion` VALUES (34, 5, 0, 3, 32);
INSERT INTO `quiz_examquestion` VALUES (35, 5, 1, 3, 33);
INSERT INTO `quiz_examquestion` VALUES (36, 5, 2, 3, 34);
INSERT INTO `quiz_examquestion` VALUES (37, 5, 3, 3, 35);
INSERT INTO `quiz_examquestion` VALUES (38, 5, 4, 3, 36);
INSERT INTO `quiz_examquestion` VALUES (39, 5, 5, 3, 37);
INSERT INTO `quiz_examquestion` VALUES (40, 5, 6, 3, 38);
INSERT INTO `quiz_examquestion` VALUES (41, 5, 7, 3, 39);
INSERT INTO `quiz_examquestion` VALUES (42, 5, 8, 3, 40);
INSERT INTO `quiz_examquestion` VALUES (43, 5, 9, 3, 41);
INSERT INTO `quiz_examquestion` VALUES (44, 5, 10, 3, 42);
INSERT INTO `quiz_examquestion` VALUES (45, 5, 11, 3, 43);
INSERT INTO `quiz_examquestion` VALUES (46, 5, 12, 3, 44);
INSERT INTO `quiz_examquestion` VALUES (47, 5, 13, 3, 45);
INSERT INTO `quiz_examquestion` VALUES (48, 5, 14, 3, 46);
INSERT INTO `quiz_examquestion` VALUES (60, 5, 0, 5, 58);
INSERT INTO `quiz_examquestion` VALUES (61, 5, 1, 5, 59);
INSERT INTO `quiz_examquestion` VALUES (62, 5, 2, 5, 60);
INSERT INTO `quiz_examquestion` VALUES (63, 5, 3, 5, 61);
INSERT INTO `quiz_examquestion` VALUES (64, 5, 4, 5, 62);
INSERT INTO `quiz_examquestion` VALUES (65, 5, 5, 5, 63);
INSERT INTO `quiz_examquestion` VALUES (66, 5, 6, 5, 64);
INSERT INTO `quiz_examquestion` VALUES (67, 5, 7, 5, 65);
INSERT INTO `quiz_examquestion` VALUES (68, 5, 8, 5, 66);
INSERT INTO `quiz_examquestion` VALUES (69, 5, 9, 5, 67);
INSERT INTO `quiz_examquestion` VALUES (70, 5, 10, 5, 68);
INSERT INTO `quiz_examquestion` VALUES (71, 5, 11, 5, 69);
INSERT INTO `quiz_examquestion` VALUES (72, 5, 12, 5, 70);
INSERT INTO `quiz_examquestion` VALUES (73, 5, 13, 5, 71);
INSERT INTO `quiz_examquestion` VALUES (74, 5, 0, 6, 72);
INSERT INTO `quiz_examquestion` VALUES (75, 5, 1, 6, 73);
INSERT INTO `quiz_examquestion` VALUES (76, 5, 2, 6, 74);
INSERT INTO `quiz_examquestion` VALUES (77, 5, 3, 6, 75);
INSERT INTO `quiz_examquestion` VALUES (78, 5, 4, 6, 76);
INSERT INTO `quiz_examquestion` VALUES (79, 5, 5, 6, 77);
INSERT INTO `quiz_examquestion` VALUES (80, 5, 6, 6, 78);
INSERT INTO `quiz_examquestion` VALUES (81, 5, 7, 6, 79);
INSERT INTO `quiz_examquestion` VALUES (82, 5, 8, 6, 80);
INSERT INTO `quiz_examquestion` VALUES (83, 5, 9, 6, 81);
INSERT INTO `quiz_examquestion` VALUES (84, 5, 10, 6, 82);
INSERT INTO `quiz_examquestion` VALUES (85, 5, 11, 6, 83);
INSERT INTO `quiz_examquestion` VALUES (86, 5, 12, 6, 84);
INSERT INTO `quiz_examquestion` VALUES (87, 5, 13, 6, 85);
INSERT INTO `quiz_examquestion` VALUES (88, 5, 14, 6, 86);
INSERT INTO `quiz_examquestion` VALUES (89, 5, 0, 7, 87);
INSERT INTO `quiz_examquestion` VALUES (90, 5, 1, 7, 88);
INSERT INTO `quiz_examquestion` VALUES (91, 5, 2, 7, 89);
INSERT INTO `quiz_examquestion` VALUES (92, 5, 3, 7, 90);
INSERT INTO `quiz_examquestion` VALUES (93, 5, 4, 7, 91);
INSERT INTO `quiz_examquestion` VALUES (94, 5, 5, 7, 92);
INSERT INTO `quiz_examquestion` VALUES (95, 5, 6, 7, 93);
INSERT INTO `quiz_examquestion` VALUES (96, 5, 7, 7, 94);
INSERT INTO `quiz_examquestion` VALUES (97, 5, 8, 7, 95);
INSERT INTO `quiz_examquestion` VALUES (98, 5, 9, 7, 96);
INSERT INTO `quiz_examquestion` VALUES (99, 5, 10, 7, 97);
INSERT INTO `quiz_examquestion` VALUES (100, 5, 11, 7, 98);
INSERT INTO `quiz_examquestion` VALUES (101, 5, 12, 7, 99);
INSERT INTO `quiz_examquestion` VALUES (102, 5, 13, 7, 100);
INSERT INTO `quiz_examquestion` VALUES (103, 5, 0, 8, 87);
INSERT INTO `quiz_examquestion` VALUES (104, 5, 1, 8, 88);
INSERT INTO `quiz_examquestion` VALUES (105, 5, 2, 8, 89);
INSERT INTO `quiz_examquestion` VALUES (106, 5, 3, 8, 90);
INSERT INTO `quiz_examquestion` VALUES (107, 5, 4, 8, 91);
INSERT INTO `quiz_examquestion` VALUES (108, 5, 5, 8, 92);
INSERT INTO `quiz_examquestion` VALUES (109, 5, 6, 8, 93);
INSERT INTO `quiz_examquestion` VALUES (110, 5, 7, 8, 94);
INSERT INTO `quiz_examquestion` VALUES (111, 5, 8, 8, 95);
INSERT INTO `quiz_examquestion` VALUES (112, 5, 9, 8, 96);
INSERT INTO `quiz_examquestion` VALUES (113, 5, 10, 8, 97);
INSERT INTO `quiz_examquestion` VALUES (114, 5, 11, 8, 98);
INSERT INTO `quiz_examquestion` VALUES (115, 5, 12, 8, 99);
INSERT INTO `quiz_examquestion` VALUES (116, 5, 13, 8, 100);
INSERT INTO `quiz_examquestion` VALUES (117, 5, 0, 9, 101);
INSERT INTO `quiz_examquestion` VALUES (118, 5, 1, 9, 102);
INSERT INTO `quiz_examquestion` VALUES (119, 5, 2, 9, 103);
INSERT INTO `quiz_examquestion` VALUES (120, 5, 3, 9, 104);
INSERT INTO `quiz_examquestion` VALUES (121, 5, 4, 9, 105);
INSERT INTO `quiz_examquestion` VALUES (122, 5, 5, 9, 106);
INSERT INTO `quiz_examquestion` VALUES (123, 5, 6, 9, 107);
INSERT INTO `quiz_examquestion` VALUES (124, 5, 7, 9, 108);
INSERT INTO `quiz_examquestion` VALUES (125, 5, 8, 9, 110);
INSERT INTO `quiz_examquestion` VALUES (126, 5, 9, 9, 111);
INSERT INTO `quiz_examquestion` VALUES (127, 5, 10, 9, 113);
INSERT INTO `quiz_examquestion` VALUES (128, 5, 11, 9, 114);
INSERT INTO `quiz_examquestion` VALUES (129, 5, 12, 9, 115);
INSERT INTO `quiz_examquestion` VALUES (130, 5, 0, 10, 101);
INSERT INTO `quiz_examquestion` VALUES (131, 5, 1, 10, 102);
INSERT INTO `quiz_examquestion` VALUES (132, 5, 2, 10, 103);
INSERT INTO `quiz_examquestion` VALUES (133, 5, 3, 10, 104);
INSERT INTO `quiz_examquestion` VALUES (134, 5, 4, 10, 105);
INSERT INTO `quiz_examquestion` VALUES (135, 5, 5, 10, 106);
INSERT INTO `quiz_examquestion` VALUES (136, 5, 6, 10, 107);
INSERT INTO `quiz_examquestion` VALUES (137, 5, 7, 10, 108);
INSERT INTO `quiz_examquestion` VALUES (138, 5, 8, 10, 109);
INSERT INTO `quiz_examquestion` VALUES (139, 5, 9, 10, 110);
INSERT INTO `quiz_examquestion` VALUES (140, 5, 10, 10, 111);
INSERT INTO `quiz_examquestion` VALUES (141, 5, 11, 10, 112);
INSERT INTO `quiz_examquestion` VALUES (142, 5, 12, 10, 113);
INSERT INTO `quiz_examquestion` VALUES (143, 5, 13, 10, 114);
INSERT INTO `quiz_examquestion` VALUES (144, 5, 14, 10, 115);
INSERT INTO `quiz_examquestion` VALUES (145, 5, 0, 11, 101);
INSERT INTO `quiz_examquestion` VALUES (146, 5, 1, 11, 102);
INSERT INTO `quiz_examquestion` VALUES (147, 5, 2, 11, 103);
INSERT INTO `quiz_examquestion` VALUES (148, 5, 3, 11, 104);
INSERT INTO `quiz_examquestion` VALUES (149, 5, 4, 11, 105);
INSERT INTO `quiz_examquestion` VALUES (150, 5, 5, 11, 106);
INSERT INTO `quiz_examquestion` VALUES (151, 5, 6, 11, 107);
INSERT INTO `quiz_examquestion` VALUES (152, 5, 7, 11, 108);
INSERT INTO `quiz_examquestion` VALUES (153, 5, 8, 11, 109);
INSERT INTO `quiz_examquestion` VALUES (154, 5, 9, 11, 110);
INSERT INTO `quiz_examquestion` VALUES (155, 5, 10, 11, 111);
INSERT INTO `quiz_examquestion` VALUES (156, 5, 11, 11, 112);
INSERT INTO `quiz_examquestion` VALUES (157, 5, 12, 11, 113);
INSERT INTO `quiz_examquestion` VALUES (158, 5, 13, 11, 114);
INSERT INTO `quiz_examquestion` VALUES (159, 5, 14, 11, 115);
INSERT INTO `quiz_examquestion` VALUES (160, 5, 0, 12, 116);
INSERT INTO `quiz_examquestion` VALUES (161, 5, 1, 12, 117);
INSERT INTO `quiz_examquestion` VALUES (162, 5, 2, 12, 118);
INSERT INTO `quiz_examquestion` VALUES (163, 5, 3, 12, 119);
INSERT INTO `quiz_examquestion` VALUES (164, 5, 4, 12, 120);
INSERT INTO `quiz_examquestion` VALUES (165, 5, 5, 12, 121);
INSERT INTO `quiz_examquestion` VALUES (166, 5, 6, 12, 122);
INSERT INTO `quiz_examquestion` VALUES (167, 5, 7, 12, 123);
INSERT INTO `quiz_examquestion` VALUES (168, 5, 8, 12, 124);
INSERT INTO `quiz_examquestion` VALUES (169, 5, 9, 12, 125);
INSERT INTO `quiz_examquestion` VALUES (170, 5, 10, 12, 126);
INSERT INTO `quiz_examquestion` VALUES (171, 5, 11, 12, 127);
INSERT INTO `quiz_examquestion` VALUES (172, 5, 12, 12, 128);
INSERT INTO `quiz_examquestion` VALUES (173, 5, 13, 12, 129);
INSERT INTO `quiz_examquestion` VALUES (174, 5, 14, 12, 130);
INSERT INTO `quiz_examquestion` VALUES (188, 5, 1, 4, 57);
INSERT INTO `quiz_examquestion` VALUES (189, 5, 2, 4, 56);
INSERT INTO `quiz_examquestion` VALUES (190, 5, 3, 4, 55);
INSERT INTO `quiz_examquestion` VALUES (191, 5, 4, 4, 54);
INSERT INTO `quiz_examquestion` VALUES (192, 5, 5, 4, 53);
INSERT INTO `quiz_examquestion` VALUES (193, 5, 6, 4, 52);
INSERT INTO `quiz_examquestion` VALUES (194, 5, 7, 4, 51);
INSERT INTO `quiz_examquestion` VALUES (195, 5, 8, 4, 50);
INSERT INTO `quiz_examquestion` VALUES (196, 5, 9, 4, 49);
INSERT INTO `quiz_examquestion` VALUES (197, 5, 10, 4, 48);
INSERT INTO `quiz_examquestion` VALUES (198, 5, 11, 4, 47);
INSERT INTO `quiz_examquestion` VALUES (199, 5, 12, 4, 1);

-- ----------------------------
-- Table structure for quiz_examrecord
-- ----------------------------
DROP TABLE IF EXISTS `quiz_examrecord`;
CREATE TABLE `quiz_examrecord`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `status` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `score` double NULL DEFAULT NULL,
  `started_at` datetime(6) NOT NULL,
  `submitted_at` datetime(6) NULL DEFAULT NULL,
  `exam_id` bigint NOT NULL,
  `student_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `quiz_examrecord_student_id_exam_id_83533ff7_uniq`(`student_id` ASC, `exam_id` ASC) USING BTREE,
  INDEX `quiz_examrecord_exam_id_43f2c7dc_fk_quiz_exam_id`(`exam_id` ASC) USING BTREE,
  CONSTRAINT `quiz_examrecord_exam_id_43f2c7dc_fk_quiz_exam_id` FOREIGN KEY (`exam_id`) REFERENCES `quiz_exam` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `quiz_examrecord_student_id_b8663bd9_fk_accounts_user_id` FOREIGN KEY (`student_id`) REFERENCES `accounts_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of quiz_examrecord
-- ----------------------------
INSERT INTO `quiz_examrecord` VALUES (1, 'in_progress', NULL, '2026-04-09 17:29:06.728603', NULL, 12, 3);
INSERT INTO `quiz_examrecord` VALUES (3, 'submitted', 30, '2026-05-14 03:41:19.224273', '2026-05-14 03:45:13.301395', 1, 3);
INSERT INTO `quiz_examrecord` VALUES (4, 'in_progress', NULL, '2026-05-14 03:44:21.606619', NULL, 16, 3);
INSERT INTO `quiz_examrecord` VALUES (5, 'in_progress', NULL, '2026-05-14 03:44:27.485996', NULL, 15, 3);
INSERT INTO `quiz_examrecord` VALUES (6, 'in_progress', NULL, '2026-05-14 03:44:29.922067', NULL, 10, 3);
INSERT INTO `quiz_examrecord` VALUES (7, 'in_progress', NULL, '2026-05-14 03:44:32.661800', NULL, 11, 3);

-- ----------------------------
-- Table structure for quiz_question
-- ----------------------------
DROP TABLE IF EXISTS `quiz_question`;
CREATE TABLE `quiz_question`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `question_type` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `difficulty` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_tag` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `explanation` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `teacher_id` bigint NOT NULL,
  `bank_id` bigint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `quiz_question_teacher_id_90541871_fk_accounts_user_id`(`teacher_id` ASC) USING BTREE,
  INDEX `quiz_question_bank_id_382fc2d4_fk_quiz_questionbank_id`(`bank_id` ASC) USING BTREE,
  CONSTRAINT `quiz_question_bank_id_382fc2d4_fk_quiz_questionbank_id` FOREIGN KEY (`bank_id`) REFERENCES `quiz_questionbank` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `quiz_question_teacher_id_90541871_fk_accounts_user_id` FOREIGN KEY (`teacher_id`) REFERENCES `accounts_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 155 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of quiz_question
-- ----------------------------
INSERT INTO `quiz_question` VALUES (1, 'single', 'Python中，下列哪个关键字用于定义函数？', 'easy', 'Python基础', 'Python使用def关键字定义函数。', '2026-04-05 11:20:16.767967', '2026-04-05 11:20:16.767967', 2, 1);
INSERT INTO `quiz_question` VALUES (2, 'single', '以下哪个是Python中合法的变量名？', 'easy', 'Python基础', '下划线开头合法，数字开头和保留字不合法。', '2026-04-05 11:20:16.917976', '2026-04-05 11:20:16.917976', 2, 1);
INSERT INTO `quiz_question` VALUES (3, 'single', 'print(type(1/2)) 的输出结果是？', 'medium', 'Python基础', 'Python3中 / 始终返回float，// 才是整除。', '2026-04-05 11:20:17.051312', '2026-04-05 11:20:17.051312', 2, 1);
INSERT INTO `quiz_question` VALUES (4, 'single', '以下哪个数据类型是Python中的可变类型？', 'easy', 'Python基础', 'list、dict、set是可变类型；tuple、str、int、float、bool是不可变类型。', '2026-04-05 11:20:17.171972', '2026-04-05 11:20:17.171972', 2, 1);
INSERT INTO `quiz_question` VALUES (5, 'single', '已知 s = \"hello world\"，s[1:8:2] 的结果是？', 'medium', 'Python基础', '切片[1:8:2]从索引1到7，步长2，得到\"el w\"实际是\"elwrd\"（h e l l o _ w，索引1-2-4-6）。', '2026-04-05 11:20:17.301288', '2026-04-05 11:20:17.301288', 2, 1);
INSERT INTO `quiz_question` VALUES (6, 'single', 'Python中，注释单行代码使用哪个符号？', 'easy', 'Python基础', 'Python使用#作为单行注释，/*...*/是多行注释（不推荐），//不是Python语法。', '2026-04-05 11:20:17.437099', '2026-04-05 11:20:17.437099', 2, 1);
INSERT INTO `quiz_question` VALUES (7, 'single', '执行 print(\"%.2f\" % 3.14159) 的输出是？', 'medium', 'Python基础', '\"%.2f\"格式化浮点数，保留2位小数，结果为\"3.14\"。', '2026-04-05 11:20:17.583067', '2026-04-05 11:20:17.583067', 2, 1);
INSERT INTO `quiz_question` VALUES (8, 'single', '关于Python深拷贝与浅拷贝，以下说法正确的是？', 'hard', 'Python基础', 'copy.copy()是浅拷贝，copy.deepcopy()是深拷贝。浅拷贝不递归复制嵌套对象。', '2026-04-05 11:20:17.751279', '2026-04-05 11:20:17.751279', 2, 1);
INSERT INTO `quiz_question` VALUES (9, 'multi', '以下哪些是Python的内置数据类型？（多选）', 'medium', 'Python基础', 'list/dict/tuple/set/frozenset/str/bool/int/float/complex是内置类型；array和stack不是。', '2026-04-05 11:20:17.884608', '2026-04-05 11:20:17.884608', 2, 1);
INSERT INTO `quiz_question` VALUES (10, 'multi', '以下哪些方法可以向列表末尾添加元素？（多选）', 'medium', 'Python基础', 'append追加单个元素，extend逐一添加可迭代对象，+=相当于extend；insert在指定位置插入。', '2026-04-05 11:20:18.051273', '2026-04-05 11:20:18.051273', 2, 1);
INSERT INTO `quiz_question` VALUES (11, 'multi', '关于Python中的布尔值，以下表达式结果为True的有？（多选）', 'hard', 'Python基础', 'Python中None、空列表[]、空字典{}、空字符串\"\"、数字0、空元组()的布尔值均为False。', '2026-04-05 11:20:24.017817', '2026-04-05 11:20:24.017817', 2, 1);
INSERT INTO `quiz_question` VALUES (12, 'multi', '以下哪些是Python中合法的字符串定界符？（多选）', 'medium', 'Python基础', 'Python支持单引号、双引号、三引号（单或双）来定义字符串。', '2026-04-05 11:20:42.156310', '2026-04-05 11:20:42.156310', 2, 1);
INSERT INTO `quiz_question` VALUES (13, 'judge', 'Python中字符串可以用单引号或双引号定义，两者完全等价。', 'easy', 'Python基础', '单引号和双引号均可定义字符串，功能相同。', '2026-04-05 11:20:54.370360', '2026-04-05 11:20:54.370360', 2, 1);
INSERT INTO `quiz_question` VALUES (14, 'judge', 'Python的list支持O(1)的随机索引访问。', 'easy', 'Python基础', '列表底层是连续内存，支持O(1)随机访问；插入删除平均O(n)。', '2026-04-05 11:20:56.290839', '2026-04-05 11:20:56.290839', 2, 1);
INSERT INTO `quiz_question` VALUES (15, 'judge', 'Python字典的键必须是不可变类型，如字符串、数字或元组。', 'medium', 'Python基础', '字典键要求hashable，即不可变类型；列表和字典不能作为键。', '2026-04-05 11:20:56.693837', '2026-04-05 11:20:56.693837', 2, 1);
INSERT INTO `quiz_question` VALUES (16, 'judge', '在Python中，is和==运算符完全等价。', 'medium', 'Python基础', 'is比较对象身份（内存地址），==比较值是否相等。两个不同的int对象值相同但地址不同。', '2026-04-05 11:20:56.798904', '2026-04-05 11:20:56.798904', 2, 1);
INSERT INTO `quiz_question` VALUES (17, 'judge', 'Python代码块使用缩进（空格或Tab）来划分作用域。', 'easy', 'Python基础', 'Python使用缩进表示代码块，缩进不一致会报IndentationError。', '2026-04-05 11:20:56.883873', '2026-04-05 11:20:56.883873', 2, 1);
INSERT INTO `quiz_question` VALUES (18, 'subjective', '请简述Python中列表（list）和元组（tuple）的区别，并说明各适合在什么场景使用。', 'medium', 'Python基础', '列表可变、元组不可变；列表适合需要频繁修改的数据集合，元组适合不变的数据记录（如坐标、数据库行）。', '2026-04-05 11:20:57.034866', '2026-04-05 11:20:57.034866', 2, 1);
INSERT INTO `quiz_question` VALUES (19, 'single', '*args用于接收任意数量的位置参数，说法正确的是？', 'easy', 'Python函数', '*args将多余位置参数收集为元组，**kwargs收集关键字参数为字典。', '2026-04-05 11:20:57.071128', '2026-04-05 11:20:57.071128', 2, 1);
INSERT INTO `quiz_question` VALUES (20, 'single', 'list.append()和list.extend()的主要区别是？', 'medium', 'Python函数', 'append整体添加参数；extend逐一添加可迭代对象的元素。', '2026-04-05 11:20:57.191803', '2026-04-05 11:20:57.191803', 2, 1);
INSERT INTO `quiz_question` VALUES (21, 'single', '关于Python函数默认参数，以下说法正确的是？', 'medium', 'Python函数', '默认参数在定义时绑定，作用于可修改对象（如list）时会导致每次调用共享同一对象。', '2026-04-05 11:20:57.365575', '2026-04-05 11:20:57.365575', 2, 1);
INSERT INTO `quiz_question` VALUES (22, 'single', '以下代码的输出是什么？\ndef f(a, b=[]):\n    b.append(a)\n    return b\nprint(f(1), f(2))', 'hard', 'Python函数', '默认参数b=[]在函数定义时创建，f(1)后b变为[1]，f(2)继续使用同一个b，结果为[1,2]。', '2026-04-05 11:20:57.603551', '2026-04-05 11:20:57.603551', 2, 1);
INSERT INTO `quiz_question` VALUES (23, 'single', 'Python中，pass关键字的作用是？', 'easy', 'Python函数', 'pass是空语句，用于占位，使代码块在语法上完整而不做任何操作。', '2026-04-05 11:20:57.735673', '2026-04-05 11:20:57.735673', 2, 1);
INSERT INTO `quiz_question` VALUES (24, 'single', 'Python内置函数map(lambda x: x*2, [1,2,3])的返回类型是？', 'medium', 'Python函数', 'map()返回迭代器对象，需list()转换后才能查看完整结果。', '2026-04-05 11:20:57.869106', '2026-04-05 11:20:57.869106', 2, 1);
INSERT INTO `quiz_question` VALUES (25, 'multi', '以下哪些是Python中有效的函数参数传递方式？（多选）', 'medium', 'Python函数', 'Python支持位置参数、关键字参数、*args、**kwargs四种参数传递方式。', '2026-04-05 11:20:57.989793', '2026-04-05 11:20:57.989793', 2, 1);
INSERT INTO `quiz_question` VALUES (26, 'multi', '关于Python闭包，以下说法正确的有？（多选）', 'hard', 'Python函数', '闭包需要内层函数引用外层变量且内层函数被返回； nonlocal声明后才能修改外层non-global变量。', '2026-04-05 11:20:58.122695', '2026-04-05 11:20:58.122695', 2, 1);
INSERT INTO `quiz_question` VALUES (27, 'judge', 'Python中，函数内部定义的变量默认是全局变量。', 'medium', 'Python函数', '函数内部变量是局部变量，需global关键字才能声明为全局变量。', '2026-04-05 11:20:58.242049', '2026-04-05 11:20:58.242049', 2, 1);
INSERT INTO `quiz_question` VALUES (28, 'judge', 'Python支持函数嵌套定义（在一个函数内部定义另一个函数）。', 'easy', 'Python函数', 'Python允许在函数内部定义函数，内部函数可以访问外层函数的变量。', '2026-04-05 11:20:58.345211', '2026-04-05 11:20:58.345211', 2, 1);
INSERT INTO `quiz_question` VALUES (29, 'judge', 'lambda函数可以包含多条语句。', 'hard', 'Python函数', 'lambda函数只能是单表达式，不能包含多条语句或控制流。', '2026-04-05 11:20:59.665427', '2026-04-05 11:20:59.665427', 2, 1);
INSERT INTO `quiz_question` VALUES (30, 'judge', 'Python中，yield关键字将函数变为生成器函数。', 'medium', 'Python函数', '含有yield的函数调用返回生成器对象，每次迭代时执行到yield处暂停。', '2026-04-05 11:20:59.797810', '2026-04-05 11:20:59.797810', 2, 1);
INSERT INTO `quiz_question` VALUES (31, 'subjective', '请描述Python装饰器的工作原理，并实现一个带参数的装饰器，用于记录函数执行时间。', 'hard', 'Python函数', '装饰器本质是高阶函数，接受被装饰函数作为参数并返回新函数；带参数的装饰器需要多一层嵌套。', '2026-04-05 11:20:59.879821', '2026-04-05 11:20:59.879821', 2, 1);
INSERT INTO `quiz_question` VALUES (32, 'single', 'Python中定义类使用哪个关键字？', 'easy', '面向对象', 'Python使用class关键字定义类。', '2026-04-05 11:20:59.919069', '2026-04-05 11:20:59.919069', 2, 2);
INSERT INTO `quiz_question` VALUES (33, 'single', '关于Python装饰器，以下说法正确的是？', 'medium', '面向对象', '装饰器是高阶函数，functools.wraps可保留原函数元信息。', '2026-04-05 11:21:00.051663', '2026-04-05 11:21:00.051663', 2, 2);
INSERT INTO `quiz_question` VALUES (34, 'single', 'Python中，类属性与实例属性的区别是？', 'medium', '面向对象', '类属性在类定义中，所有实例共享；实例属性在__init__中通过self.xxx定义，每个实例独有。', '2026-04-05 11:21:00.173180', '2026-04-05 11:21:00.173180', 2, 2);
INSERT INTO `quiz_question` VALUES (35, 'single', '以下代码的输出是什么？\nclass A:\n    def __init__(self):\n        self.x = 1\nclass B(A):\n    pass\nprint(B().x)', 'hard', '面向对象', '子类B继承A，未定义自己的__init__，所以调用父类的__init__，self.x=1。', '2026-04-05 11:21:00.305504', '2026-04-05 11:21:00.305504', 2, 2);
INSERT INTO `quiz_question` VALUES (36, 'single', 'Python中，@staticmethod和@classmethod的主要区别是？', 'medium', '面向对象', '静态方法不需要实例或类参数；类方法自动接收类本身作为第一个参数（cls）。', '2026-04-05 11:21:00.644854', '2026-04-05 11:21:00.644854', 2, 2);
INSERT INTO `quiz_question` VALUES (37, 'single', 'Python中，以下哪种方式可以创建一个单例（Singleton）？', 'easy', '面向对象', '单例模式需要控制类的实例化过程，常见实现有装饰器、__new__重写或元类（Metaclass）。', '2026-04-05 11:21:00.951299', '2026-04-05 11:21:00.951299', 2, 2);
INSERT INTO `quiz_question` VALUES (38, 'single', '以下关于Python多继承的说法，正确的是？', 'hard', '面向对象', 'Python通过C3线性化算法（MRO）解决多继承中的方法解析顺序问题。', '2026-04-05 11:21:01.083736', '2026-04-05 11:21:01.083736', 2, 2);
INSERT INTO `quiz_question` VALUES (39, 'multi', '关于Python类的特殊方法，以下说法正确的是？（多选）', 'hard', '面向对象', '__init__初始化、__str__字符串表示、__len__长度；__del__是析构方法在对象销毁时调用。', '2026-04-05 11:21:01.217024', '2026-04-05 11:21:01.217024', 2, 2);
INSERT INTO `quiz_question` VALUES (40, 'multi', '以下哪些是Python中实现封装的方式？（多选）', 'medium', '面向对象', 'Python通过命名约定（_和__）、@property实现封装，没有真正的访问控制关键字。', '2026-04-05 11:21:01.337838', '2026-04-05 11:21:01.337838', 2, 2);
INSERT INTO `quiz_question` VALUES (41, 'multi', '关于Python继承的说法，正确的有？（多选）', 'medium', '面向对象', '子类不能访问父类的私有属性（__name）；Python支持单继承和多继承。', '2026-04-05 11:21:01.494788', '2026-04-05 11:21:01.494788', 2, 2);
INSERT INTO `quiz_question` VALUES (42, 'judge', 'Python中子类可以重写父类的方法，这体现了面向对象的多态特性。', 'medium', '面向对象', '方法重写（Override）是多态的体现，子类用自己的实现替换父类方法。', '2026-04-05 11:21:02.702314', '2026-04-05 11:21:02.702314', 2, 2);
INSERT INTO `quiz_question` VALUES (43, 'judge', 'Python中的self关键字指向类的实例对象本身。', 'easy', '面向对象', 'self是类方法的第一个参数，代表当前实例，访问实例属性和方法时必须通过self。', '2026-04-05 11:21:02.823479', '2026-04-05 11:21:02.823479', 2, 2);
INSERT INTO `quiz_question` VALUES (44, 'judge', 'Python的实例方法、类方法和静态方法都可以被子类继承。', 'hard', '面向对象', '类方法和静态方法属于类而非实例，但通过子类或类名调用时行为不同；实例方法被子类继承。', '2026-04-05 11:21:02.894835', '2026-04-05 11:21:02.894835', 2, 2);
INSERT INTO `quiz_question` VALUES (45, 'judge', '使用@property装饰器可以将方法伪装成属性来访问。', 'medium', '面向对象', '@property将getter方法转换为只读属性，配合setter可实现属性读写控制。', '2026-04-05 11:21:02.967466', '2026-04-05 11:21:02.967466', 2, 2);
INSERT INTO `quiz_question` VALUES (46, 'subjective', '请设计一个银行账户类（BankAccount），包含属性：账户名、余额；方法：存款、取款（考虑余额不足情况）、查询余额，并写出使用示例。', 'hard', '面向对象', '需要封装属性（私有变量）、实现业务逻辑方法、使用异常或返回值处理边界情况。', '2026-04-05 11:21:03.041852', '2026-04-05 11:21:03.041852', 2, 2);
INSERT INTO `quiz_question` VALUES (47, 'single', 'Python中，捕获异常的语法结构是？', 'easy', 'Python进阶', 'Python使用try...except结构捕获异常，与JavaScript/C#的catch不同。', '2026-04-05 11:21:03.065406', '2026-04-05 11:21:03.065406', 2, 3);
INSERT INTO `quiz_question` VALUES (48, 'single', '以下哪个异常类型用于处理列表索引越界？', 'medium', 'Python进阶', 'IndexError表示序列索引超出范围，KeyError用于字典键不存在。', '2026-04-05 11:21:03.198702', '2026-04-05 11:21:03.198702', 2, 3);
INSERT INTO `quiz_question` VALUES (49, 'single', 'with open(\"test.txt\", \"r\") as f: 打开文件后，哪种方式可以正确读取所有内容？', 'medium', 'Python进阶', 'read()读取全部内容，readline()读一行，readlines()读所有行到列表。', '2026-04-05 11:21:03.319949', '2026-04-05 11:21:03.319949', 2, 3);
INSERT INTO `quiz_question` VALUES (50, 'single', 'Pandas中，DataFrame按列筛选时，以下哪种方式是正确的？', 'hard', 'Python进阶', 'df[\'col\']筛选单列返回Series，df[[\'col\']]筛选单列返回DataFrame。', '2026-04-05 11:21:03.476546', '2026-04-05 11:21:03.476546', 2, 3);
INSERT INTO `quiz_question` VALUES (51, 'multi', '以下哪些是Python中合法的文件打开模式？（多选）', 'medium', 'Python进阶', 'r/w/a/x是Python文件操作的基本模式，可组合b（二进制）和+（读写）。', '2026-04-05 11:21:03.594763', '2026-04-05 11:21:03.594763', 2, 3);
INSERT INTO `quiz_question` VALUES (52, 'multi', '以下哪些方法可以用于Pandas DataFrame的数据清洗？（多选）', 'medium', 'Python进阶', 'dropna/fillna处理缺失值，astype转换类型，sort_values排序，drop_duplicates去重。', '2026-04-05 11:21:03.731363', '2026-04-05 11:21:03.731363', 2, 3);
INSERT INTO `quiz_question` VALUES (53, 'judge', 'Python中使用try...except时，finally块一定会被执行，即使有return语句。', 'medium', 'Python进阶', 'finally块无论是否发生异常、是否有return，都会在方法返回前执行。', '2026-04-05 11:21:03.864622', '2026-04-05 11:21:03.864622', 2, 3);
INSERT INTO `quiz_question` VALUES (54, 'judge', 'Python的open()函数在文件操作完成后，必须手动调用close()关闭文件。', 'easy', 'Python进阶', '使用with语句可以自动关闭文件，这是推荐做法；手动close()在异常时可能未执行。', '2026-04-05 11:21:03.934075', '2026-04-05 11:21:03.934075', 2, 3);
INSERT INTO `quiz_question` VALUES (55, 'judge', 'Pandas中，Series是一种一位数据结构，类似带索引的列表。', 'medium', 'Python进阶', 'Series是带索引的一维数组，类似NumPy数组加上了标签索引。', '2026-04-05 11:21:04.021019', '2026-04-05 11:21:04.021019', 2, 3);
INSERT INTO `quiz_question` VALUES (56, 'judge', 'Python的json模块可以将Python字典直接序列化为JSON字符串。', 'medium', 'Python进阶', 'json.dumps()序列化（dict→str），json.loads()反序列化（str→dict）。', '2026-04-05 11:21:04.105964', '2026-04-05 11:21:04.105964', 2, 3);
INSERT INTO `quiz_question` VALUES (57, 'subjective', '请描述Python中try...except...else...finally结构的执行流程，以及各子句的作用和使用场景。', 'medium', 'Python进阶', 'try执行可能出错的代码，except捕获特定异常，else在无异常时执行，finally始终执行清理工作。', '2026-04-05 11:21:04.178339', '2026-04-05 11:21:04.178339', 2, 3);
INSERT INTO `quiz_question` VALUES (58, 'single', 'HTML5中，以下哪个标签用于定义导航栏？', 'easy', 'Web前端', '<nav>是HTML5语义化标签，专门用于定义导航链接区域。', '2026-04-05 11:21:04.202320', '2026-04-05 11:21:04.202320', 4, 4);
INSERT INTO `quiz_question` VALUES (59, 'single', 'CSS中，Flexbox容器属性display应设置为？', 'medium', 'Web前端', 'display:flex将元素设为flex容器，子元素成为flex项目。', '2026-04-05 11:21:04.336015', '2026-04-05 11:21:04.336015', 4, 4);
INSERT INTO `quiz_question` VALUES (60, 'single', 'CSS选择器#header表示选择什么元素？', 'easy', 'Web前端', '#id选择器用于选择具有特定id的元素，id在页面中应唯一。', '2026-04-05 11:21:04.504653', '2026-04-05 11:21:04.504653', 4, 4);
INSERT INTO `quiz_question` VALUES (61, 'single', 'CSS盒模型中，哪个属性控制内边距（padding）？', 'medium', 'Web前端', '盒模型从内到外：content→padding→border→margin。', '2026-04-05 11:21:05.657798', '2026-04-05 11:21:05.657798', 4, 4);
INSERT INTO `quiz_question` VALUES (62, 'single', 'CSS中，实现元素水平居中的正确写法是？', 'medium', 'Web前端', 'margin: 0 auto;使块级元素水平居中，前提是元素有明确宽度。', '2026-04-05 11:21:05.779207', '2026-04-05 11:21:05.779207', 4, 4);
INSERT INTO `quiz_question` VALUES (63, 'single', 'CSS Grid布局中，用于定义列数的属性是？', 'hard', 'Web前端', 'grid-template-columns定义网格的列，grid-template-rows定义行。', '2026-04-05 11:21:05.911079', '2026-04-05 11:21:05.911079', 4, 4);
INSERT INTO `quiz_question` VALUES (64, 'multi', '以下哪些是HTML5新增的语义化标签？（多选）', 'medium', 'Web前端', '<header><nav><article><section><footer><aside>都是HTML5语义化标签；<font>是HTML4的样式标签，已废弃。', '2026-04-05 11:21:06.092599', '2026-04-05 11:21:06.092599', 4, 4);
INSERT INTO `quiz_question` VALUES (65, 'multi', '以下哪些CSS属性可以影响元素的层叠顺序？（多选）', 'medium', 'Web前端', 'z-index控制重叠顺序（需配合定位），position决定定位上下文，opacity影响层叠。', '2026-04-05 11:21:06.222441', '2026-04-05 11:21:06.222441', 4, 4);
INSERT INTO `quiz_question` VALUES (66, 'multi', '关于CSS动画，以下说法正确的有？（多选）', 'hard', 'Web前端', 'transition用于过渡效果，@keyframes+animation用于复杂动画，两者可结合使用。', '2026-04-05 11:21:06.347494', '2026-04-05 11:21:06.347494', 4, 4);
INSERT INTO `quiz_question` VALUES (67, 'judge', 'CSS中，class选择器使用.前缀，id选择器使用#前缀。', 'easy', 'Web前端', 'class选择器用.className，id选择器用#idName。', '2026-04-05 11:21:06.528760', '2026-04-05 11:21:06.528760', 4, 4);
INSERT INTO `quiz_question` VALUES (68, 'judge', 'HTML的<script>标签可以放在<body>标签的末尾。', 'easy', 'Web前端', '将script放在body末尾可确保DOM元素已加载，避免获取元素失败。', '2026-04-05 11:21:06.994653', '2026-04-05 11:21:06.994653', 4, 4);
INSERT INTO `quiz_question` VALUES (69, 'judge', 'CSS的flex-direction: column-reverse; 会反转flex项目的排列顺序。', 'medium', 'Web前端', 'column-reverse从下往上排列（从交叉轴终点开始），reverse值均反转顺序。', '2026-04-05 11:21:07.092583', '2026-04-05 11:21:07.092583', 4, 4);
INSERT INTO `quiz_question` VALUES (70, 'judge', '响应式设计中，媒体查询@media只能用于屏幕宽度适配。', 'medium', 'Web前端', '@media还可以检测屏幕高度、打印设备、颜色方案等媒体特性。', '2026-04-05 11:21:07.201060', '2026-04-05 11:21:07.201060', 4, 4);
INSERT INTO `quiz_question` VALUES (71, 'subjective', '请解释CSS盒模型（box-sizing: content-box 和 box-sizing: border-box）的区别，以及各适用于什么场景。', 'medium', 'Web前端', 'content-box标准盒模型：width=content；border-box IE盒模型：width=content+padding+border。推荐border-box用于布局计算。', '2026-04-05 11:21:07.294646', '2026-04-05 11:21:07.294646', 4, 4);
INSERT INTO `quiz_question` VALUES (72, 'single', 'JavaScript中，向数组末尾添加元素使用哪个方法？', 'easy', 'JavaScript', 'push()添加到末尾，pop()删除末尾，shift()删除开头，unshift()添加到开头。', '2026-04-05 11:21:07.319298', '2026-04-05 11:21:07.319298', 4, 5);
INSERT INTO `quiz_question` VALUES (73, 'single', '关于var、let、const的说法，正确的是？', 'medium', 'JavaScript', 'let/const有块级作用域，var没有；const不能重新赋值。', '2026-04-05 11:21:07.516581', '2026-04-05 11:21:07.516581', 4, 5);
INSERT INTO `quiz_question` VALUES (74, 'single', '以下代码执行后，console.log的输出是什么？\nconst arr = [1,2,3];\narr.push(4);\nconsole.log(arr.length);', 'hard', 'JavaScript', 'const保证引用不变，但数组内容可以修改；push(4)后数组变为[1,2,3,4]，长度为4。', '2026-04-05 11:21:07.844929', '2026-04-05 11:21:07.844929', 4, 5);
INSERT INTO `quiz_question` VALUES (75, 'single', 'JavaScript中，this在普通函数内部指向什么？', 'medium', 'JavaScript', '普通函数中this指向调用者，非严格模式下全局调用指向window，严格模式下为undefined。', '2026-04-05 11:21:07.977184', '2026-04-05 11:21:07.977184', 4, 5);
INSERT INTO `quiz_question` VALUES (76, 'single', 'Promise.resolve(1).then(x => x * 2).then(x => console.log(x)) 的输出是？', 'medium', 'JavaScript', 'Promise.resolve(1)创建已决议Promise，链式then返回新Promise并传递返回值：1→*2→2。', '2026-04-05 11:21:08.111319', '2026-04-05 11:21:08.111319', 4, 5);
INSERT INTO `quiz_question` VALUES (77, 'single', 'Vue3中，setup()函数在哪个生命周期钩子之前被调用？', 'easy', 'JavaScript', 'setup()在组件实例初始化props和data之前调用，此时this为undefined。', '2026-04-05 11:21:08.243305', '2026-04-05 11:21:08.243305', 4, 5);
INSERT INTO `quiz_question` VALUES (78, 'single', 'Vue3的ref和reactive的主要区别是？', 'hard', 'JavaScript', 'ref通过getter/setter包装基本类型，访问需.value；reactive直接代理对象，默认深度响应。', '2026-04-05 11:21:08.364183', '2026-04-05 11:21:08.364183', 4, 5);
INSERT INTO `quiz_question` VALUES (79, 'multi', '以下哪些是JavaScript的数据类型？（多选）', 'hard', 'JavaScript', 'JS基本类型：String/Number/Boolean/null/undefined/Symbol/BigInt，没有Integer类型。', '2026-04-05 11:21:08.584113', '2026-04-05 11:21:08.584113', 4, 5);
INSERT INTO `quiz_question` VALUES (80, 'multi', '以下哪些是JavaScript中的假值（falsy value）？（多选）', 'medium', 'JavaScript', 'JavaScript假值：0, \"\", null, undefined, NaN, false；空数组[]是truthy。', '2026-04-05 11:21:09.473343', '2026-04-05 11:21:09.473343', 4, 5);
INSERT INTO `quiz_question` VALUES (81, 'multi', 'Vue3组合式API中，以下哪些是常用生命周期钩子？（多选）', 'medium', 'JavaScript', '组合式API使用onXxx格式的钩子（onMounted/onUpdated/onUnmounted等），与选项式API的created/beforeMount等对应。', '2026-04-05 11:21:09.594547', '2026-04-05 11:21:09.594547', 4, 5);
INSERT INTO `quiz_question` VALUES (82, 'judge', 'JavaScript是单线程语言，可通过Promise和async/await实现异步操作。', 'medium', 'JavaScript', 'JS通过事件循环机制配合Promise/async/await实现非阻塞异步。', '2026-04-05 11:21:09.726385', '2026-04-05 11:21:09.726385', 4, 5);
INSERT INTO `quiz_question` VALUES (83, 'judge', 'const obj = { a: 1 }; obj.b = 2; 不会报错。', 'medium', 'JavaScript', 'const保证obj引用不变，但可以修改对象的属性。', '2026-04-05 11:21:09.811611', '2026-04-05 11:21:09.811611', 4, 5);
INSERT INTO `quiz_question` VALUES (84, 'judge', 'JavaScript中的for...in循环可以保证遍历顺序为数字键升序。', 'hard', 'JavaScript', 'for...in遍历对象键，不保证顺序；数组建议用for...of，键值对用Object.keys().forEach。', '2026-04-05 11:21:09.894597', '2026-04-05 11:21:09.894597', 4, 5);
INSERT INTO `quiz_question` VALUES (85, 'judge', 'Vue3的响应式系统中，使用reactive()创建的对象失去响应式后会报警告。', 'medium', 'JavaScript', 'reactive()使用Proxy实现，响应式对象解构或替换会丢失响应能力，Vue会发出警告。', '2026-04-05 11:21:09.969031', '2026-04-05 11:21:09.969031', 4, 5);
INSERT INTO `quiz_question` VALUES (86, 'subjective', '请解释JavaScript事件循环（Event Loop）的工作原理，以及宏任务与微任务的区别，并说明setTimeout和Promise.then的执行顺序。', 'hard', 'JavaScript', '事件循环先执行同步代码，再从微任务队列（Promise.then、async/await）全部执行，然后执行一个宏任务（setTimeout/setInterval等），循环往复。', '2026-04-05 11:21:10.041688', '2026-04-05 11:21:10.041688', 4, 5);
INSERT INTO `quiz_question` VALUES (87, 'single', 'SQL中用于查询数据的关键字是？', 'easy', '数据库', 'SELECT查询，INSERT插入，UPDATE更新，DELETE删除。', '2026-04-05 11:21:10.077949', '2026-04-05 11:21:10.077949', 5, 6);
INSERT INTO `quiz_question` VALUES (88, 'single', '对查询结果降序排列使用哪个SQL语句？', 'medium', '数据库', 'ORDER BY配合DESC实现降序，ASC为升序（默认）。', '2026-04-05 11:21:10.210621', '2026-04-05 11:21:10.210621', 5, 6);
INSERT INTO `quiz_question` VALUES (89, 'single', 'MySQL中，哪个关键字用于消除查询结果中的重复行？', 'easy', '数据库', 'DISTINCT消除重复行，作用于所有SELECT字段；UNIQUE是约束不是关键字。', '2026-04-05 11:21:10.355703', '2026-04-05 11:21:10.355703', 5, 6);
INSERT INTO `quiz_question` VALUES (90, 'single', '在Redis中，哪个命令可以查看所有键？', 'medium', '数据库', 'KEYS *查看所有键（生产环境慎用），SCAN渐进式遍历更安全。', '2026-04-05 11:21:10.528840', '2026-04-05 11:21:10.528840', 5, 6);
INSERT INTO `quiz_question` VALUES (91, 'single', 'MongoDB中，以下哪种查询可以找到users集合中age大于18的文档？', 'hard', '数据库', 'MongoDB使用BSON文档查询语法，$gt表示大于，$lt表示小于等比较运算符。', '2026-04-05 11:21:10.674316', '2026-04-05 11:21:10.674316', 5, 6);
INSERT INTO `quiz_question` VALUES (92, 'single', 'Redis支持以下哪种持久化机制？', 'medium', '数据库', 'Redis支持RDB（快照）和AOF（追加文件）两种持久化方式，可单独使用或组合使用。', '2026-04-05 11:21:11.166080', '2026-04-05 11:21:11.166080', 5, 6);
INSERT INTO `quiz_question` VALUES (93, 'multi', '以下哪些是SQL中的聚合函数？（多选）', 'easy', '数据库', 'SQL聚合函数：COUNT/SUM/AVG/MAX/MIN，FIND不是聚合函数（MongoDB有find但含义不同）。', '2026-04-05 11:21:11.315181', '2026-04-05 11:21:11.315181', 5, 6);
INSERT INTO `quiz_question` VALUES (94, 'multi', '关于MySQL索引，以下说法正确的有？（多选）', 'medium', '数据库', '索引加快读但影响写，且需要存储空间；联合索引必须从最左列开始使用。', '2026-04-05 11:21:12.678875', '2026-04-05 11:21:12.678875', 5, 6);
INSERT INTO `quiz_question` VALUES (95, 'multi', 'Redis中哪些数据类型适合实现分布式锁？（多选）', 'medium', '数据库', '分布式锁通常用SET key value NX EX expire命令原子性设置，Lua脚本保证释放锁时只删除自己的值。', '2026-04-05 11:21:12.812420', '2026-04-05 11:21:12.812420', 5, 6);
INSERT INTO `quiz_question` VALUES (96, 'judge', 'MySQL中，主键的值不能重复且不能为NULL。', 'easy', '数据库', '主键必须唯一且非空，这是关系数据库的基本约束。', '2026-04-05 11:21:12.944521', '2026-04-05 11:21:12.944521', 5, 6);
INSERT INTO `quiz_question` VALUES (97, 'judge', '使用EXPLAIN语句可以查看MySQL查询执行计划，帮助分析慢查询。', 'medium', '数据库', 'EXPLAIN展示执行计划，包括是否使用索引、扫描行数等。', '2026-04-05 11:21:13.017723', '2026-04-05 11:21:13.017723', 5, 6);
INSERT INTO `quiz_question` VALUES (98, 'judge', 'MongoDB是关系型数据库，与MySQL使用相同的SQL查询语言。', 'medium', '数据库', 'MongoDB是文档型NoSQL数据库，使用BSON查询语法，与SQL完全不同。', '2026-04-05 11:21:13.103072', '2026-04-05 11:21:13.103072', 5, 6);
INSERT INTO `quiz_question` VALUES (99, 'judge', 'Redis的String类型可以存储JSON字符串，因此可以替代MySQL。', 'medium', '数据库', 'Redis是内存数据库，适合缓存和高速访问；MySQL是持久化关系数据库，适用于复杂查询和事务。两者互补而非替代。', '2026-04-05 11:21:13.172760', '2026-04-05 11:21:13.172760', 5, 6);
INSERT INTO `quiz_question` VALUES (100, 'subjective', '请描述MySQL InnoDB存储引擎的行锁与表锁机制，以及如何通过合理设计索引来减少锁冲突、提升并发性能。', 'hard', '数据库', 'InnoDB默认行锁，表锁在锁升级时发生；通过合理索引减少扫描行数，使用合理的事务隔离级别减少锁等待。', '2026-04-05 11:21:13.247174', '2026-04-05 11:21:13.247174', 5, 6);
INSERT INTO `quiz_question` VALUES (101, 'single', '以下哪种排序算法的平均时间复杂度为O(nlogn)？', 'easy', '算法', '快速排序平均O(nlogn)，冒泡/选择/插入排序均为O(n²)。', '2026-04-05 11:21:13.272293', '2026-04-05 11:21:13.272293', 4, 7);
INSERT INTO `quiz_question` VALUES (102, 'single', '单链表中，每个节点包含哪两部分？', 'easy', '算法', '链表节点由数据域（存储数据）和指针域（指向下一节点）组成。', '2026-04-05 11:21:13.392500', '2026-04-05 11:21:13.392500', 4, 7);
INSERT INTO `quiz_question` VALUES (103, 'single', '二叉搜索树（BST）的中序遍历结果是？', 'medium', '算法', 'BST的中序遍历（左-根-右）结果是升序序列，这是BST的重要性质。', '2026-04-05 11:21:13.573830', '2026-04-05 11:21:13.573830', 4, 7);
INSERT INTO `quiz_question` VALUES (104, 'single', '以下哪种数据结构最适合实现\"先进先出\"的队列？', 'medium', '算法', '队列（FIFO）适合用链表实现，头部出队（pop_front），尾部入队（push_back）。', '2026-04-05 11:21:13.705936', '2026-04-05 11:21:13.705936', 4, 7);
INSERT INTO `quiz_question` VALUES (105, 'single', '动态规划中，\"最优子结构\"是指？', 'hard', '算法', '最优子结构指问题的最优解可以由其子问题的最优解构造得到，是DP的必要条件。', '2026-04-05 11:21:13.840529', '2026-04-05 11:21:13.840529', 4, 7);
INSERT INTO `quiz_question` VALUES (106, 'single', '以下哪种算法使用了\"分治\"思想？', 'medium', '算法', '归并排序将数组二分，分别排序后合并；分治策略核心在于\"分-治-合\"三步。', '2026-04-05 11:21:13.986540', '2026-04-05 11:21:13.986540', 4, 7);
INSERT INTO `quiz_question` VALUES (107, 'single', '使用Dijkstra算法求单源最短路径时，以下哪种情况会导致算法失效或需要特殊处理？', 'hard', '算法', 'Dijkstra要求边权非负；存在负权边时应使用Bellman-Ford或SPFA算法。', '2026-04-05 11:21:14.147530', '2026-04-05 11:21:14.147530', 4, 7);
INSERT INTO `quiz_question` VALUES (108, 'multi', '以下哪些排序算法是稳定排序？（多选）', 'medium', '算法', '稳定排序：冒泡、归并、插入；不稳定：快速、堆、选择。', '2026-04-05 11:21:14.513232', '2026-04-05 11:21:14.513232', 4, 7);
INSERT INTO `quiz_question` VALUES (109, 'multi', '以下哪些操作的时间复杂度是O(1)？（多选）', 'medium', '数据结构', '数组随机访问和哈希表查找O(1)；链表随机访问需要遍历，O(n)。', '2026-04-05 11:21:14.947430', '2026-04-05 11:21:14.947430', 4, 7);
INSERT INTO `quiz_question` VALUES (110, 'multi', '关于回溯算法，以下说法正确的有？（多选）', 'hard', '算法', '回溯通过递归枚举所有可能，通过剪枝提高效率，不保证最优（需结合贪心或DP找最优）。', '2026-04-05 11:21:15.080840', '2026-04-05 11:21:15.080840', 4, 7);
INSERT INTO `quiz_question` VALUES (111, 'judge', '快速排序在最坏情况下的时间复杂度是O(n²)。', 'hard', '算法', '当每次pivot都选到极值（如已排序数组）时，快速排序退化为O(n²)。', '2026-04-05 11:21:15.202259', '2026-04-05 11:21:15.202259', 4, 7);
INSERT INTO `quiz_question` VALUES (112, 'judge', '链表的随机访问效率（O(1)）优于数组。', 'medium', '数据结构', '链表随机访问需O(n)遍历，数组支持O(1)随机访问；但链表插入删除为O(1)（已知位置）。', '2026-04-05 11:21:45.294726', '2026-04-05 11:21:45.294726', 4, 7);
INSERT INTO `quiz_question` VALUES (113, 'judge', ' Floyd-Warshall算法用于求单源最短路径。', 'medium', '算法', 'Floyd-Warshall是求任意两点间最短路径的动态规划算法；单源最短路径用Dijkstra或Bellman-Ford。', '2026-04-05 11:21:45.379697', '2026-04-05 11:21:45.379697', 4, 7);
INSERT INTO `quiz_question` VALUES (114, 'judge', '贪心算法一定能得到全局最优解。', 'hard', '算法', '贪心算法只保证每步最优，不保证全局最优；适用于具有贪心选择性质的问题（如活动选择）。', '2026-04-05 11:21:45.453378', '2026-04-05 11:21:45.453378', 4, 7);
INSERT INTO `quiz_question` VALUES (115, 'subjective', '请分析快速排序和归并排序的原理、时间复杂度，以及各自适用的场景，并说明为什么快速排序在实际应用中通常优于归并排序。', 'hard', '算法', '快速排序原地排序（空间O(1)），缓存友好；归并排序稳定但需要O(n)额外空间；但两者平均复杂度均为O(nlogn)。', '2026-04-05 11:21:45.608949', '2026-04-05 11:21:45.608949', 4, 7);
INSERT INTO `quiz_question` VALUES (116, 'single', '简历中，以下哪种描述方式最能体现项目经验的价值？', 'easy', '职业发展', '量化的成果描述（提升X%、处理X并发）比职责描述更有说服力。', '2026-04-05 11:21:45.636831', '2026-04-05 11:21:45.636831', 4, 8);
INSERT INTO `quiz_question` VALUES (117, 'single', 'Git中，以下哪个命令可以查看提交历史记录？', 'medium', '职业发展', 'git log查看提交历史，git status查看工作区状态，git diff查看差异。', '2026-04-05 11:21:45.779589', '2026-04-05 11:21:45.779589', 4, 8);
INSERT INTO `quiz_question` VALUES (118, 'single', 'TCP协议的三次握手过程中，以下哪个选项正确描述了三次握手？', 'easy', '计算机基础', '三次握手：客户端发送SYN，服务器返回SYN-ACK，客户端再发送ACK。', '2026-04-05 11:21:46.290693', '2026-04-05 11:21:46.290693', 4, 8);
INSERT INTO `quiz_question` VALUES (119, 'single', 'HTTP请求方法中，以下哪个方法用于更新服务器上的资源（部分更新）？', 'medium', '计算机基础', 'PUT用于完整替换资源，PATCH用于部分更新；POST用于创建资源。', '2026-04-05 11:21:46.410476', '2026-04-05 11:21:46.410476', 4, 8);
INSERT INTO `quiz_question` VALUES (120, 'single', '操作系统中，进程与线程的主要区别是？', 'medium', '计算机基础', '进程拥有独立地址空间，线程共享进程资源；线程切换开销更小，创建更轻量。', '2026-04-05 11:21:46.595362', '2026-04-05 11:21:46.595362', 4, 8);
INSERT INTO `quiz_question` VALUES (121, 'single', 'DNS解析过程中，浏览器首先查询哪个服务器？', 'hard', '计算机基础', '浏览器优先查询本地缓存和操作系统DNS缓存，未命中才查询递归DNS服务器。', '2026-04-05 11:21:46.716070', '2026-04-05 11:21:46.716070', 4, 8);
INSERT INTO `quiz_question` VALUES (122, 'multi', '以下哪些是技术面试中加分的回答方式？（多选）', 'medium', '职业发展', '技术面试展示思考过程和工程经验比只给答案更有价值。', '2026-04-05 11:21:48.277097', '2026-04-05 11:21:48.277097', 4, 8);
INSERT INTO `quiz_question` VALUES (123, 'multi', 'Git中，以下哪些操作可以安全地保存当前工作区更改？（多选）', 'medium', '职业发展', 'git stash暂存工作区更改，git commit提交；checkout -- .会丢弃未暂存的更改。', '2026-04-05 11:22:06.532274', '2026-04-05 11:22:06.532274', 4, 8);
INSERT INTO `quiz_question` VALUES (124, 'multi', '以下哪些HTTP状态码表示服务器处理成功？（多选）', 'medium', '计算机基础', '2xx表示成功，3xx重定向，4xx客户端错误，5xx服务器错误。', '2026-04-05 11:22:19.630789', '2026-04-05 11:22:19.630789', 4, 8);
INSERT INTO `quiz_question` VALUES (125, 'judge', '简历中的\"项目经历\"应该用第一人称（我）来描述。', 'easy', '职业发展', '简历应使用简洁的动词短语（\"负责...\"、\"设计...\"、\"优化...\"），不用\"我\"。', '2026-04-05 11:22:21.844049', '2026-04-05 11:22:21.844049', 4, 8);
INSERT INTO `quiz_question` VALUES (126, 'judge', 'Git的rebase操作可以将一组提交\"压缩\"成更少的提交，保持提交历史的线性。', 'medium', '职业发展', 'git rebase -i（交互式变基）可以合并、修改、删除提交，使历史更清晰。', '2026-04-05 11:22:21.940577', '2026-04-05 11:22:21.940577', 4, 8);
INSERT INTO `quiz_question` VALUES (127, 'judge', 'HTTP是无状态协议，即服务器不保存客户端的任何信息。', 'medium', '计算机基础', 'HTTP本身无状态，通过Cookie/Session、Token等机制实现状态管理。', '2026-04-05 11:22:22.026556', '2026-04-05 11:22:22.026556', 4, 8);
INSERT INTO `quiz_question` VALUES (128, 'judge', '进程是CPU调度的基本单位，线程是资源分配的基本单位。', 'easy', '计算机基础', '进程是资源分配单位，线程是CPU调度（执行）单位。', '2026-04-05 11:22:22.115622', '2026-04-05 11:22:22.115622', 4, 8);
INSERT INTO `quiz_question` VALUES (129, 'judge', 'TCP四次挥手过程中，主动关闭连接的一方会进入TIME_WAIT状态。', 'medium', '计算机基础', '主动关闭方发送FIN后进入FIN_WAIT_2，收到对方FIN后进入TIME_WAIT，等待2MSL后关闭。', '2026-04-05 11:22:22.191284', '2026-04-05 11:22:22.191284', 4, 8);
INSERT INTO `quiz_question` VALUES (130, 'subjective', '请描述TCP协议四次挥手的过程，以及为什么关闭连接需要四次，而不是像三次握手那样合并某些步骤。', 'medium', '职业发展', '四次挥手：主动关闭方发送FIN→被动方发ACK→被动方发FIN→主动方发ACK。被动方可能还有数据要发送，所以不能立即发FIN，必须分开确认。', '2026-04-05 11:22:22.264586', '2026-04-05 11:22:22.264586', 4, 8);
INSERT INTO `quiz_question` VALUES (132, 'single', 'HTML5中，以下哪个标签用于定义导航栏？', 'easy', 'Web前端', '<nav>是HTML5语义化标签，专门用于定义导航链接区域。', '2026-04-29 18:07:52.299592', '2026-04-29 18:09:01.694384', 2, 12);
INSERT INTO `quiz_question` VALUES (133, 'single', 'CSS中，Flexbox容器属性display应设置为？', 'medium', 'Web前端', 'display:flex将元素设为flex容器，子元素成为flex项目。', '2026-04-29 18:07:52.470193', '2026-04-29 18:09:02.101005', 2, 12);
INSERT INTO `quiz_question` VALUES (134, 'judge', 'CSS中，class选择器使用.前缀，id选择器使用#前缀。', 'easy', 'Web前端', 'class选择器用.className，id选择器用#idName。', '2026-04-29 18:07:52.760641', '2026-04-29 18:09:02.149522', 2, 12);
INSERT INTO `quiz_question` VALUES (135, 'single', 'JavaScript中，向数组末尾添加元素使用哪个方法？', 'easy', 'JavaScript', 'push()添加到末尾，pop()删除末尾，shift()删除开头，unshift()添加到开头。', '2026-04-29 18:07:52.906103', '2026-04-29 18:09:02.246718', 2, 13);
INSERT INTO `quiz_question` VALUES (136, 'single', '关于var、let、const的说法，正确的是？', 'medium', 'JavaScript', 'let/const有块级作用域，var没有；const不能重新赋值。', '2026-04-29 18:07:53.110934', '2026-04-29 18:09:02.316067', 2, 13);
INSERT INTO `quiz_question` VALUES (137, 'judge', 'JavaScript是单线程语言，可通过Promise和async/await实现异步操作。', 'medium', 'JavaScript', 'JS通过事件循环机制配合Promise/async/await实现非阻塞异步。', '2026-04-29 18:07:53.279070', '2026-04-29 18:09:02.451973', 2, 13);
INSERT INTO `quiz_question` VALUES (138, 'multi', '以下哪些是JavaScript的数据类型？（多选）', 'hard', 'JavaScript', 'JS基本类型：String/Number/Boolean/null/undefined/Symbol/BigInt，没有Integer。', '2026-04-29 18:07:53.412671', '2026-04-29 18:09:02.487874', 2, 13);
INSERT INTO `quiz_question` VALUES (139, 'single', 'Django中，URL配置文件通常命名为？', 'easy', 'Django', 'Django使用urls.py配置URL路由。', '2026-04-29 18:07:53.668618', '2026-04-29 18:09:02.509616', 2, 14);
INSERT INTO `quiz_question` VALUES (140, 'single', 'Django ORM中，获取单个对象不存在时抛出异常的方法是？', 'medium', 'Django', 'get()不存在抛DoesNotExist，多个则抛MultipleObjectsReturned。', '2026-04-29 18:07:53.796551', '2026-04-29 18:09:02.537481', 2, 14);
INSERT INTO `quiz_question` VALUES (141, 'judge', '@login_required装饰器用于限制只有登录用户才能访问某个视图。', 'medium', 'Django', '@login_required检查用户是否登录，未登录重定向到LOGIN_URL。', '2026-04-29 18:07:53.931536', '2026-04-29 18:09:01.657641', 2, 11);
INSERT INTO `quiz_question` VALUES (142, 'multi', 'Django ORM中，哪些操作会立即执行数据库查询？（多选）', 'hard', 'Django', 'QuerySet是惰性的，len()/list()/迭代/切片才真正执行SQL。', '2026-04-29 18:07:54.017303', '2026-04-29 18:09:02.587122', 2, 14);
INSERT INTO `quiz_question` VALUES (143, 'single', 'SQL中用于查询数据的关键字是？', 'easy', '数据库', 'SELECT查询，INSERT插入，UPDATE更新，DELETE删除。', '2026-04-29 18:07:54.161506', '2026-04-29 18:09:02.622249', 2, 15);
INSERT INTO `quiz_question` VALUES (144, 'single', '对查询结果降序排列使用哪个SQL语句？', 'medium', '数据库', 'ORDER BY配合DESC实现降序，ASC为升序（默认）。', '2026-04-29 18:07:54.352997', '2026-04-29 18:09:02.643554', 2, 15);
INSERT INTO `quiz_question` VALUES (145, 'judge', 'MySQL中，主键的值不能重复且不能为NULL。', 'easy', '数据库', '主键必须唯一且非空，这是关系数据库的基本约束。', '2026-04-29 18:07:54.856057', '2026-04-29 18:09:02.669702', 2, 15);
INSERT INTO `quiz_question` VALUES (146, 'multi', '以下哪些是SQL中的聚合函数？（多选）', 'medium', '数据库', 'SQL聚合函数：COUNT/SUM/AVG/MAX/MIN，FIND不是聚合函数。', '2026-04-29 18:07:54.955921', '2026-04-29 18:09:02.691369', 2, 15);
INSERT INTO `quiz_question` VALUES (147, 'single', '以下关于MySQL索引的说法正确的是？', 'medium', '数据库优化', '索引加快查询，但INSERT/UPDATE/DELETE需维护索引，有额外开销。', '2026-04-29 18:07:55.184801', '2026-04-29 18:09:02.731573', 2, 16);
INSERT INTO `quiz_question` VALUES (148, 'judge', '使用EXPLAIN语句可以查看MySQL查询执行计划，帮助分析慢查询。', 'medium', '数据库优化', 'EXPLAIN展示执行计划，包括是否使用索引、扫描行数等。', '2026-04-29 18:08:24.951803', '2026-04-29 18:09:02.754034', 2, 16);
INSERT INTO `quiz_question` VALUES (149, 'single', '以下哪种排序算法的平均时间复杂度为O(nlogn)？', 'easy', '算法', '快速排序平均O(nlogn)，冒泡/选择/插入排序均为O(n2)。', '2026-04-29 18:08:26.810373', '2026-04-29 18:09:02.791448', 2, 17);
INSERT INTO `quiz_question` VALUES (150, 'judge', '快速排序在最坏情况下的时间复杂度是O(n2)。', 'hard', '算法', '当每次pivot都选到极值（如已排序数组）时，快速排序退化为O(n2)。', '2026-04-29 18:08:27.225865', '2026-04-29 18:09:02.837376', 2, 17);
INSERT INTO `quiz_question` VALUES (151, 'multi', '以下哪些排序算法是稳定排序？（多选）', 'medium', '算法', '稳定排序：冒泡、归并、插入；不稳定：快速、堆、选择。', '2026-04-29 18:08:27.373914', '2026-04-29 18:09:02.863192', 2, 17);
INSERT INTO `quiz_question` VALUES (152, 'single', '单链表中，每个节点包含哪两部分？', 'easy', '数据结构', '链表节点由数据域（存储数据）和指针域（指向下一节点）组成。', '2026-04-29 18:08:34.498620', '2026-04-29 18:09:02.909559', 2, 18);
INSERT INTO `quiz_question` VALUES (153, 'single', '二叉搜索树（BST）的中序遍历结果是？', 'medium', '数据结构', 'BST的中序遍历（左-根-右）结果是升序序列，这是BST的重要性质。', '2026-04-29 18:08:34.711094', '2026-04-29 18:09:02.935463', 2, 18);
INSERT INTO `quiz_question` VALUES (154, 'judge', '链表的随机访问效率（O(1)）优于数组。', 'medium', '数据结构', '链表随机访问需O(n)遍历，数组支持O(1)随机访问；但链表插入删除为O(1)。', '2026-04-29 18:08:34.901049', '2026-04-29 18:09:02.959939', 2, 18);

-- ----------------------------
-- Table structure for quiz_questionbank
-- ----------------------------
DROP TABLE IF EXISTS `quiz_questionbank`;
CREATE TABLE `quiz_questionbank`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `related_course_id` bigint NULL DEFAULT NULL,
  `teacher_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `quiz_questionbank_related_course_id_095ced2e_fk_courses_m`(`related_course_id` ASC) USING BTREE,
  INDEX `quiz_questionbank_teacher_id_02d24a50_fk_accounts_user_id`(`teacher_id` ASC) USING BTREE,
  CONSTRAINT `quiz_questionbank_related_course_id_095ced2e_fk_courses_m` FOREIGN KEY (`related_course_id`) REFERENCES `courses_microcourse` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `quiz_questionbank_teacher_id_02d24a50_fk_accounts_user_id` FOREIGN KEY (`teacher_id`) REFERENCES `accounts_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of quiz_questionbank
-- ----------------------------
INSERT INTO `quiz_questionbank` VALUES (1, 'Python基础题库（变量、数据类型、函数）', '涵盖Python变量、数据类型、条件循环、函数参数等基础知识点。', '2026-04-05 11:20:16.499765', '2026-04-05 11:20:16.499765', 1, 2);
INSERT INTO `quiz_questionbank` VALUES (2, 'Python面向对象与高级特性题库', '包含类与对象、继承多态、装饰器、迭代器生成器等OOP与高级特性。', '2026-04-05 11:20:16.521974', '2026-04-05 11:20:16.521974', 3, 2);
INSERT INTO `quiz_questionbank` VALUES (3, 'Python异常、文件与数据处理题库', '涵盖异常捕获机制、文件IO操作及Pandas数据分析基础。', '2026-04-05 11:20:16.545759', '2026-04-05 11:20:16.545759', 4, 2);
INSERT INTO `quiz_questionbank` VALUES (4, 'HTML5与CSS3基础题库', '涵盖HTML5语义化标签、CSS选择器、盒模型、Flexbox布局。', '2026-04-05 11:20:16.567974', '2026-04-05 11:20:16.567974', 6, 4);
INSERT INTO `quiz_questionbank` VALUES (5, 'JavaScript与Vue3核心题库', '包含JavaScript作用域、异步编程、DOM操作及Vue3响应式原理。', '2026-04-05 11:20:16.594193', '2026-04-05 11:20:16.594193', 7, 4);
INSERT INTO `quiz_questionbank` VALUES (6, '数据库系统综合题库', '涵盖MySQL基础操作、Redis缓存、MongoDB文档数据库。', '2026-04-05 11:20:16.631927', '2026-04-05 11:20:16.631927', 10, 5);
INSERT INTO `quiz_questionbank` VALUES (7, '算法与数据结构题库', '包含排序算法、链表树形结构、图论和动态规划各类题目。', '2026-04-05 11:20:16.701304', '2026-04-05 11:20:16.701304', 13, 4);
INSERT INTO `quiz_questionbank` VALUES (8, '职业发展与计算机基础题库', '涵盖简历技巧、职业规划、计算机网络与操作系统基础。', '2026-04-05 11:20:16.740206', '2026-04-05 11:20:16.740206', 23, 4);
INSERT INTO `quiz_questionbank` VALUES (9, 'Python基础入门题库', 'Python变量、类型、内置函数等基础知识', '2026-04-29 18:09:01.387826', '2026-04-29 18:09:01.387826', 29, 2);
INSERT INTO `quiz_questionbank` VALUES (10, 'Python函数与模块题库', 'Python函数定义、参数、作用域等', '2026-04-29 18:09:01.419368', '2026-04-29 18:09:01.419368', 30, 2);
INSERT INTO `quiz_questionbank` VALUES (11, 'Python面向对象题库', '类、继承、多态、特殊方法等', '2026-04-29 18:09:01.444504', '2026-04-29 18:09:01.444504', 31, 2);
INSERT INTO `quiz_questionbank` VALUES (12, 'HTML5与CSS3题库', 'HTML语义化标签、CSS布局等', '2026-04-29 18:09:01.467582', '2026-04-29 18:09:01.467582', NULL, 2);
INSERT INTO `quiz_questionbank` VALUES (13, 'JavaScript题库', 'JS数据类型、变量声明、异步等', '2026-04-29 18:09:01.505026', '2026-04-29 18:09:01.505026', NULL, 2);
INSERT INTO `quiz_questionbank` VALUES (14, 'Django框架题库', 'Django路由、ORM、视图、装饰器等', '2026-04-29 18:09:01.525299', '2026-04-29 18:09:01.525299', 34, 2);
INSERT INTO `quiz_questionbank` VALUES (15, 'MySQL基础题库', 'SQL语句、聚合函数、约束等', '2026-04-29 18:09:01.551913', '2026-04-29 18:09:01.551913', 35, 2);
INSERT INTO `quiz_questionbank` VALUES (16, 'MySQL索引优化题库', '索引原理、EXPLAIN、查询优化等', '2026-04-29 18:09:01.574813', '2026-04-29 18:09:01.574813', 36, 2);
INSERT INTO `quiz_questionbank` VALUES (17, '排序算法题库', '各类排序算法的时间复杂度、稳定性等', '2026-04-29 18:09:01.600989', '2026-04-29 18:09:01.600989', 37, 2);
INSERT INTO `quiz_questionbank` VALUES (18, '链表与树题库', '链表结构、二叉树遍历、BST性质等', '2026-04-29 18:09:01.625817', '2026-04-29 18:09:01.625817', NULL, 2);

-- ----------------------------
-- Table structure for quiz_questionoption
-- ----------------------------
DROP TABLE IF EXISTS `quiz_questionoption`;
CREATE TABLE `quiz_questionoption`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `label` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_correct` tinyint(1) NOT NULL,
  `question_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `quiz_questionoption_question_id_0b0d23ee_fk_quiz_question_id`(`question_id` ASC) USING BTREE,
  CONSTRAINT `quiz_questionoption_question_id_0b0d23ee_fk_quiz_question_id` FOREIGN KEY (`question_id`) REFERENCES `quiz_question` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 499 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of quiz_questionoption
-- ----------------------------
INSERT INTO `quiz_questionoption` VALUES (1, 'A', 'def', 1, 1);
INSERT INTO `quiz_questionoption` VALUES (2, 'B', 'func', 0, 1);
INSERT INTO `quiz_questionoption` VALUES (3, 'C', 'function', 0, 1);
INSERT INTO `quiz_questionoption` VALUES (4, 'D', 'define', 0, 1);
INSERT INTO `quiz_questionoption` VALUES (5, 'A', '2name', 0, 2);
INSERT INTO `quiz_questionoption` VALUES (6, 'B', 'my-var', 0, 2);
INSERT INTO `quiz_questionoption` VALUES (7, 'C', '_count', 1, 2);
INSERT INTO `quiz_questionoption` VALUES (8, 'D', 'class', 0, 2);
INSERT INTO `quiz_questionoption` VALUES (9, 'A', '<class \'int\'>', 0, 3);
INSERT INTO `quiz_questionoption` VALUES (10, 'B', '<class \'float\'>', 1, 3);
INSERT INTO `quiz_questionoption` VALUES (11, 'C', '<class \'str\'>', 0, 3);
INSERT INTO `quiz_questionoption` VALUES (12, 'D', '报错', 0, 3);
INSERT INTO `quiz_questionoption` VALUES (13, 'A', 'tuple', 0, 4);
INSERT INTO `quiz_questionoption` VALUES (14, 'B', 'str', 0, 4);
INSERT INTO `quiz_questionoption` VALUES (15, 'C', 'list', 1, 4);
INSERT INTO `quiz_questionoption` VALUES (16, 'D', 'int', 0, 4);
INSERT INTO `quiz_questionoption` VALUES (17, 'A', 'elworld', 0, 5);
INSERT INTO `quiz_questionoption` VALUES (18, 'B', 'el ol', 0, 5);
INSERT INTO `quiz_questionoption` VALUES (19, 'C', 'el o', 0, 5);
INSERT INTO `quiz_questionoption` VALUES (20, 'D', 'elwrd', 1, 5);
INSERT INTO `quiz_questionoption` VALUES (21, 'A', '//', 0, 6);
INSERT INTO `quiz_questionoption` VALUES (22, 'B', '/*', 0, 6);
INSERT INTO `quiz_questionoption` VALUES (23, 'C', '#', 1, 6);
INSERT INTO `quiz_questionoption` VALUES (24, 'D', '<!--', 0, 6);
INSERT INTO `quiz_questionoption` VALUES (25, 'A', '3.14', 0, 7);
INSERT INTO `quiz_questionoption` VALUES (26, 'B', '3.141', 0, 7);
INSERT INTO `quiz_questionoption` VALUES (27, 'C', '3.14159', 0, 7);
INSERT INTO `quiz_questionoption` VALUES (28, 'D', '3.14', 1, 7);
INSERT INTO `quiz_questionoption` VALUES (29, 'A', '两者完全相同', 0, 8);
INSERT INTO `quiz_questionoption` VALUES (30, 'B', '浅拷贝只拷贝父对象，深拷贝递归拷贝所有子对象', 1, 8);
INSERT INTO `quiz_questionoption` VALUES (31, 'C', 'copy.copy()是深拷贝', 0, 8);
INSERT INTO `quiz_questionoption` VALUES (32, 'D', '深拷贝会复制引用', 0, 8);
INSERT INTO `quiz_questionoption` VALUES (33, 'A', 'list', 1, 9);
INSERT INTO `quiz_questionoption` VALUES (34, 'B', 'dict', 1, 9);
INSERT INTO `quiz_questionoption` VALUES (35, 'C', 'array', 0, 9);
INSERT INTO `quiz_questionoption` VALUES (36, 'D', 'tuple', 1, 9);
INSERT INTO `quiz_questionoption` VALUES (37, 'E', 'stack', 0, 9);
INSERT INTO `quiz_questionoption` VALUES (38, 'A', 'append()', 1, 10);
INSERT INTO `quiz_questionoption` VALUES (39, 'B', 'extend()', 1, 10);
INSERT INTO `quiz_questionoption` VALUES (40, 'C', 'insert()', 0, 10);
INSERT INTO `quiz_questionoption` VALUES (41, 'D', '+= 操作符', 1, 10);
INSERT INTO `quiz_questionoption` VALUES (42, 'A', 'bool(None)', 0, 11);
INSERT INTO `quiz_questionoption` VALUES (43, 'B', 'bool([])', 0, 11);
INSERT INTO `quiz_questionoption` VALUES (44, 'C', 'bool({})', 0, 11);
INSERT INTO `quiz_questionoption` VALUES (45, 'D', 'bool(\"\")', 0, 11);
INSERT INTO `quiz_questionoption` VALUES (46, 'E', 'bool(0)', 0, 11);
INSERT INTO `quiz_questionoption` VALUES (47, 'A', '单引号', 1, 12);
INSERT INTO `quiz_questionoption` VALUES (48, 'B', '双引号', 1, 12);
INSERT INTO `quiz_questionoption` VALUES (49, 'C', '三引号', 1, 12);
INSERT INTO `quiz_questionoption` VALUES (50, 'D', '中括号', 0, 12);
INSERT INTO `quiz_questionoption` VALUES (51, 'E', '花括号', 0, 12);
INSERT INTO `quiz_questionoption` VALUES (52, 'A', '正确', 1, 13);
INSERT INTO `quiz_questionoption` VALUES (53, 'B', '错误', 0, 13);
INSERT INTO `quiz_questionoption` VALUES (54, 'A', '正确', 1, 14);
INSERT INTO `quiz_questionoption` VALUES (55, 'B', '错误', 0, 14);
INSERT INTO `quiz_questionoption` VALUES (56, 'A', '正确', 1, 15);
INSERT INTO `quiz_questionoption` VALUES (57, 'B', '错误', 0, 15);
INSERT INTO `quiz_questionoption` VALUES (58, 'A', '正确', 0, 16);
INSERT INTO `quiz_questionoption` VALUES (59, 'B', '错误', 1, 16);
INSERT INTO `quiz_questionoption` VALUES (60, 'A', '正确', 1, 17);
INSERT INTO `quiz_questionoption` VALUES (61, 'B', '错误', 0, 17);
INSERT INTO `quiz_questionoption` VALUES (62, 'A', '只能传一个参数', 0, 19);
INSERT INTO `quiz_questionoption` VALUES (63, 'B', '接收任意数量位置参数为元组', 1, 19);
INSERT INTO `quiz_questionoption` VALUES (64, 'C', '只能接收关键字参数', 0, 19);
INSERT INTO `quiz_questionoption` VALUES (65, 'D', '与**kwargs完全相同', 0, 19);
INSERT INTO `quiz_questionoption` VALUES (66, 'A', 'append添加单个元素，extend添加可迭代对象所有元素', 1, 20);
INSERT INTO `quiz_questionoption` VALUES (67, 'B', '两者完全相同', 0, 20);
INSERT INTO `quiz_questionoption` VALUES (68, 'C', 'extend只能添加列表', 0, 20);
INSERT INTO `quiz_questionoption` VALUES (69, 'D', 'append只能添加数字', 0, 20);
INSERT INTO `quiz_questionoption` VALUES (70, 'A', '默认参数必须放在位置参数之前', 0, 21);
INSERT INTO `quiz_questionoption` VALUES (71, 'B', '默认参数可以使用可变对象而没有副作用', 0, 21);
INSERT INTO `quiz_questionoption` VALUES (72, 'C', '默认参数在函数定义时求值一次', 1, 21);
INSERT INTO `quiz_questionoption` VALUES (73, 'D', '所有参数都必须有默认值', 0, 21);
INSERT INTO `quiz_questionoption` VALUES (74, 'A', '[1] [2]', 0, 22);
INSERT INTO `quiz_questionoption` VALUES (75, 'B', '[1] [1,2]', 0, 22);
INSERT INTO `quiz_questionoption` VALUES (76, 'C', '[1,2] [1,2]', 1, 22);
INSERT INTO `quiz_questionoption` VALUES (77, 'D', '[1] [1,2]', 0, 22);
INSERT INTO `quiz_questionoption` VALUES (78, 'A', '跳过本次循环', 0, 23);
INSERT INTO `quiz_questionoption` VALUES (79, 'B', '定义空代码块，保持语法正确', 1, 23);
INSERT INTO `quiz_questionoption` VALUES (80, 'C', '退出函数', 0, 23);
INSERT INTO `quiz_questionoption` VALUES (81, 'D', '抛出异常', 0, 23);
INSERT INTO `quiz_questionoption` VALUES (82, 'A', 'list', 0, 24);
INSERT INTO `quiz_questionoption` VALUES (83, 'B', 'set', 0, 24);
INSERT INTO `quiz_questionoption` VALUES (84, 'C', 'map对象（迭代器）', 1, 24);
INSERT INTO `quiz_questionoption` VALUES (85, 'D', 'tuple', 0, 24);
INSERT INTO `quiz_questionoption` VALUES (86, 'A', '位置参数', 1, 25);
INSERT INTO `quiz_questionoption` VALUES (87, 'B', '关键字参数', 1, 25);
INSERT INTO `quiz_questionoption` VALUES (88, 'C', '*args可变参数', 1, 25);
INSERT INTO `quiz_questionoption` VALUES (89, 'D', '**kwargs关键字字典', 1, 25);
INSERT INTO `quiz_questionoption` VALUES (90, 'A', '闭包是指内层函数引用了外层函数的变量', 1, 26);
INSERT INTO `quiz_questionoption` VALUES (91, 'B', '闭包可以延长外层变量的生命周期', 1, 26);
INSERT INTO `quiz_questionoption` VALUES (92, 'C', '所有函数都是闭包', 0, 26);
INSERT INTO `quiz_questionoption` VALUES (93, 'D', ' nonlocal关键字用于在嵌套函数中修改外层变量', 1, 26);
INSERT INTO `quiz_questionoption` VALUES (94, 'A', '正确', 0, 27);
INSERT INTO `quiz_questionoption` VALUES (95, 'B', '错误', 1, 27);
INSERT INTO `quiz_questionoption` VALUES (96, 'A', '正确', 1, 28);
INSERT INTO `quiz_questionoption` VALUES (97, 'B', '错误', 0, 28);
INSERT INTO `quiz_questionoption` VALUES (98, 'A', '正确', 0, 29);
INSERT INTO `quiz_questionoption` VALUES (99, 'B', '错误', 1, 29);
INSERT INTO `quiz_questionoption` VALUES (100, 'A', '正确', 1, 30);
INSERT INTO `quiz_questionoption` VALUES (101, 'B', '错误', 0, 30);
INSERT INTO `quiz_questionoption` VALUES (102, 'A', 'class', 1, 32);
INSERT INTO `quiz_questionoption` VALUES (103, 'B', 'def', 0, 32);
INSERT INTO `quiz_questionoption` VALUES (104, 'C', 'object', 0, 32);
INSERT INTO `quiz_questionoption` VALUES (105, 'D', 'struct', 0, 32);
INSERT INTO `quiz_questionoption` VALUES (106, 'A', '只能用于类方法', 0, 33);
INSERT INTO `quiz_questionoption` VALUES (107, 'B', '是接受函数作为参数并返回函数的高阶函数', 1, 33);
INSERT INTO `quiz_questionoption` VALUES (108, 'C', '使用后原函数名称永久丢失', 0, 33);
INSERT INTO `quiz_questionoption` VALUES (109, 'D', '不能带参数', 0, 33);
INSERT INTO `quiz_questionoption` VALUES (110, 'A', '两者完全相同', 0, 34);
INSERT INTO `quiz_questionoption` VALUES (111, 'B', '类属性被所有实例共享，实例属性只属于单个对象', 1, 34);
INSERT INTO `quiz_questionoption` VALUES (112, 'C', '实例属性不能修改', 0, 34);
INSERT INTO `quiz_questionoption` VALUES (113, 'D', '类属性必须用self访问', 0, 34);
INSERT INTO `quiz_questionoption` VALUES (114, 'A', '报错', 0, 35);
INSERT INTO `quiz_questionoption` VALUES (115, 'B', 'None', 0, 35);
INSERT INTO `quiz_questionoption` VALUES (116, 'C', '1', 1, 35);
INSERT INTO `quiz_questionoption` VALUES (117, 'D', '0', 0, 35);
INSERT INTO `quiz_questionoption` VALUES (118, 'A', '两者完全相同', 0, 36);
INSERT INTO `quiz_questionoption` VALUES (119, 'B', 'staticmethod不需要self参数，classmethod自动接收cls参数', 1, 36);
INSERT INTO `quiz_questionoption` VALUES (120, 'C', 'classmethod不能被继承', 0, 36);
INSERT INTO `quiz_questionoption` VALUES (121, 'D', 'staticmethod必须返回实例', 0, 36);
INSERT INTO `quiz_questionoption` VALUES (122, 'A', '使用class关键字', 0, 37);
INSERT INTO `quiz_questionoption` VALUES (123, 'B', '使用装饰器或重写__new__方法', 1, 37);
INSERT INTO `quiz_questionoption` VALUES (124, 'C', '使用global关键字', 0, 37);
INSERT INTO `quiz_questionoption` VALUES (125, 'D', '使用@property', 0, 37);
INSERT INTO `quiz_questionoption` VALUES (126, 'A', 'Python不支持多继承', 0, 38);
INSERT INTO `quiz_questionoption` VALUES (127, 'B', '多继承时使用MRO（方法解析顺序）确定方法查找顺序', 1, 38);
INSERT INTO `quiz_questionoption` VALUES (128, 'C', '多继承一定不会产生菱形继承问题', 0, 38);
INSERT INTO `quiz_questionoption` VALUES (129, 'D', '所有属性都是通过继承获得的', 0, 38);
INSERT INTO `quiz_questionoption` VALUES (130, 'A', '__init__是构造方法，用于初始化对象', 1, 39);
INSERT INTO `quiz_questionoption` VALUES (131, 'B', '__str__定义对象的字符串表示', 1, 39);
INSERT INTO `quiz_questionoption` VALUES (132, 'C', '__len__在调用len()时被调用', 1, 39);
INSERT INTO `quiz_questionoption` VALUES (133, 'D', '__del__在对象创建时被调用', 0, 39);
INSERT INTO `quiz_questionoption` VALUES (134, 'A', '私有属性（双下划线前缀）', 1, 40);
INSERT INTO `quiz_questionoption` VALUES (135, 'B', '受保护属性（单下划线前缀）', 1, 40);
INSERT INTO `quiz_questionoption` VALUES (136, 'C', '@property装饰器', 1, 40);
INSERT INTO `quiz_questionoption` VALUES (137, 'D', 'global关键字', 0, 40);
INSERT INTO `quiz_questionoption` VALUES (138, 'A', '子类可以继承父类的所有属性和方法', 0, 41);
INSERT INTO `quiz_questionoption` VALUES (139, 'B', '子类可以重写（override）父类的方法', 1, 41);
INSERT INTO `quiz_questionoption` VALUES (140, 'C', 'super()函数用于调用父类的方法', 1, 41);
INSERT INTO `quiz_questionoption` VALUES (141, 'D', 'Python只支持单继承', 0, 41);
INSERT INTO `quiz_questionoption` VALUES (142, 'A', '正确', 1, 42);
INSERT INTO `quiz_questionoption` VALUES (143, 'B', '错误', 0, 42);
INSERT INTO `quiz_questionoption` VALUES (144, 'A', '正确', 1, 43);
INSERT INTO `quiz_questionoption` VALUES (145, 'B', '错误', 0, 43);
INSERT INTO `quiz_questionoption` VALUES (146, 'A', '正确', 0, 44);
INSERT INTO `quiz_questionoption` VALUES (147, 'B', '错误', 1, 44);
INSERT INTO `quiz_questionoption` VALUES (148, 'A', '正确', 1, 45);
INSERT INTO `quiz_questionoption` VALUES (149, 'B', '错误', 0, 45);
INSERT INTO `quiz_questionoption` VALUES (150, 'A', 'try...catch', 0, 47);
INSERT INTO `quiz_questionoption` VALUES (151, 'B', 'try...except', 1, 47);
INSERT INTO `quiz_questionoption` VALUES (152, 'C', 'begin...end', 0, 47);
INSERT INTO `quiz_questionoption` VALUES (153, 'D', 'catch...finally', 0, 47);
INSERT INTO `quiz_questionoption` VALUES (154, 'A', 'ValueError', 0, 48);
INSERT INTO `quiz_questionoption` VALUES (155, 'B', 'TypeError', 0, 48);
INSERT INTO `quiz_questionoption` VALUES (156, 'C', 'IndexError', 1, 48);
INSERT INTO `quiz_questionoption` VALUES (157, 'D', 'KeyError', 0, 48);
INSERT INTO `quiz_questionoption` VALUES (158, 'A', 'f.read()', 1, 49);
INSERT INTO `quiz_questionoption` VALUES (159, 'B', 'f.readline()', 0, 49);
INSERT INTO `quiz_questionoption` VALUES (160, 'C', 'f.readlines()', 0, 49);
INSERT INTO `quiz_questionoption` VALUES (161, 'D', 'f.readall()', 0, 49);
INSERT INTO `quiz_questionoption` VALUES (162, 'A', 'df[\'name\']', 1, 50);
INSERT INTO `quiz_questionoption` VALUES (163, 'B', 'df[name]', 0, 50);
INSERT INTO `quiz_questionoption` VALUES (164, 'C', 'df{0}', 0, 50);
INSERT INTO `quiz_questionoption` VALUES (165, 'D', 'df(name)', 0, 50);
INSERT INTO `quiz_questionoption` VALUES (166, 'A', 'r（只读）', 1, 51);
INSERT INTO `quiz_questionoption` VALUES (167, 'B', 'w（写入，覆盖）', 1, 51);
INSERT INTO `quiz_questionoption` VALUES (168, 'C', 'a（追加）', 1, 51);
INSERT INTO `quiz_questionoption` VALUES (169, 'D', 'x（新建写入）', 1, 51);
INSERT INTO `quiz_questionoption` VALUES (170, 'A', 'dropna() 删除空值', 1, 52);
INSERT INTO `quiz_questionoption` VALUES (171, 'B', 'fillna() 填充空值', 1, 52);
INSERT INTO `quiz_questionoption` VALUES (172, 'C', 'astype() 转换数据类型', 1, 52);
INSERT INTO `quiz_questionoption` VALUES (173, 'D', 'sort_values() 删除重复', 0, 52);
INSERT INTO `quiz_questionoption` VALUES (174, 'A', '正确', 1, 53);
INSERT INTO `quiz_questionoption` VALUES (175, 'B', '错误', 0, 53);
INSERT INTO `quiz_questionoption` VALUES (176, 'A', '正确', 0, 54);
INSERT INTO `quiz_questionoption` VALUES (177, 'B', '错误', 1, 54);
INSERT INTO `quiz_questionoption` VALUES (178, 'A', '正确', 1, 55);
INSERT INTO `quiz_questionoption` VALUES (179, 'B', '错误', 0, 55);
INSERT INTO `quiz_questionoption` VALUES (180, 'A', '正确', 1, 56);
INSERT INTO `quiz_questionoption` VALUES (181, 'B', '错误', 0, 56);
INSERT INTO `quiz_questionoption` VALUES (182, '<A', '<div>', 0, 58);
INSERT INTO `quiz_questionoption` VALUES (183, '<B', '<nav>', 1, 58);
INSERT INTO `quiz_questionoption` VALUES (184, '<C', '<header>', 0, 58);
INSERT INTO `quiz_questionoption` VALUES (185, '<D', '<menu>', 0, 58);
INSERT INTO `quiz_questionoption` VALUES (186, 'A', 'display: block', 0, 59);
INSERT INTO `quiz_questionoption` VALUES (187, 'B', 'display: inline', 0, 59);
INSERT INTO `quiz_questionoption` VALUES (188, 'C', 'display: flex', 1, 59);
INSERT INTO `quiz_questionoption` VALUES (189, 'D', 'display: grid', 0, 59);
INSERT INTO `quiz_questionoption` VALUES (190, 'A', 'class=\"header\"的元素', 0, 60);
INSERT INTO `quiz_questionoption` VALUES (191, 'B', 'id=\"header\"的元素', 1, 60);
INSERT INTO `quiz_questionoption` VALUES (192, 'C', '所有header标签', 0, 60);
INSERT INTO `quiz_questionoption` VALUES (193, 'D', 'header元素的第一个子元素', 0, 60);
INSERT INTO `quiz_questionoption` VALUES (194, 'A', 'margin', 0, 61);
INSERT INTO `quiz_questionoption` VALUES (195, 'B', 'padding', 1, 61);
INSERT INTO `quiz_questionoption` VALUES (196, 'C', 'border', 0, 61);
INSERT INTO `quiz_questionoption` VALUES (197, 'D', 'content', 0, 61);
INSERT INTO `quiz_questionoption` VALUES (198, 'A', 'margin: 0 auto;', 1, 62);
INSERT INTO `quiz_questionoption` VALUES (199, 'B', 'align: center;', 0, 62);
INSERT INTO `quiz_questionoption` VALUES (200, 'C', 'text-align: center;', 0, 62);
INSERT INTO `quiz_questionoption` VALUES (201, 'D', 'center: middle;', 0, 62);
INSERT INTO `quiz_questionoption` VALUES (202, 'A', 'grid-template-rows', 0, 63);
INSERT INTO `quiz_questionoption` VALUES (203, 'B', 'grid-template-columns', 1, 63);
INSERT INTO `quiz_questionoption` VALUES (204, 'C', 'grid-row', 0, 63);
INSERT INTO `quiz_questionoption` VALUES (205, 'D', 'grid-area', 0, 63);
INSERT INTO `quiz_questionoption` VALUES (206, 'A', '<header>', 1, 64);
INSERT INTO `quiz_questionoption` VALUES (207, 'B', '<nav>', 1, 64);
INSERT INTO `quiz_questionoption` VALUES (208, 'C', '<article>', 1, 64);
INSERT INTO `quiz_questionoption` VALUES (209, 'D', '<font>', 0, 64);
INSERT INTO `quiz_questionoption` VALUES (210, 'A', 'z-index', 1, 65);
INSERT INTO `quiz_questionoption` VALUES (211, 'B', 'position', 1, 65);
INSERT INTO `quiz_questionoption` VALUES (212, 'C', 'opacity', 1, 65);
INSERT INTO `quiz_questionoption` VALUES (213, 'D', 'display', 0, 65);
INSERT INTO `quiz_questionoption` VALUES (214, 'A', '@keyframes定义动画关键帧', 1, 66);
INSERT INTO `quiz_questionoption` VALUES (215, 'B', 'animation-delay设置动画延迟播放时间', 1, 66);
INSERT INTO `quiz_questionoption` VALUES (216, 'C', 'animation-iteration-count控制播放次数', 1, 66);
INSERT INTO `quiz_questionoption` VALUES (217, 'D', 'transition只能实现淡入淡出效果', 0, 66);
INSERT INTO `quiz_questionoption` VALUES (218, 'A', '正确', 1, 67);
INSERT INTO `quiz_questionoption` VALUES (219, 'B', '错误', 0, 67);
INSERT INTO `quiz_questionoption` VALUES (220, 'A', '正确', 1, 68);
INSERT INTO `quiz_questionoption` VALUES (221, 'B', '错误', 0, 68);
INSERT INTO `quiz_questionoption` VALUES (222, 'A', '正确', 1, 69);
INSERT INTO `quiz_questionoption` VALUES (223, 'B', '错误', 0, 69);
INSERT INTO `quiz_questionoption` VALUES (224, 'A', '正确', 0, 70);
INSERT INTO `quiz_questionoption` VALUES (225, 'B', '错误', 1, 70);
INSERT INTO `quiz_questionoption` VALUES (226, 'A', 'push()', 1, 72);
INSERT INTO `quiz_questionoption` VALUES (227, 'B', 'pop()', 0, 72);
INSERT INTO `quiz_questionoption` VALUES (228, 'C', 'shift()', 0, 72);
INSERT INTO `quiz_questionoption` VALUES (229, 'D', 'unshift()', 0, 72);
INSERT INTO `quiz_questionoption` VALUES (230, 'A', '三者完全相同', 0, 73);
INSERT INTO `quiz_questionoption` VALUES (231, 'B', 'const不能重新赋值，let有块级作用域', 1, 73);
INSERT INTO `quiz_questionoption` VALUES (232, 'C', 'var有块级作用域', 0, 73);
INSERT INTO `quiz_questionoption` VALUES (233, 'D', 'let可在同一作用域重复声明', 0, 73);
INSERT INTO `quiz_questionoption` VALUES (234, 'A', '3', 0, 74);
INSERT INTO `quiz_questionoption` VALUES (235, 'B', '4', 1, 74);
INSERT INTO `quiz_questionoption` VALUES (236, 'C', '报错', 0, 74);
INSERT INTO `quiz_questionoption` VALUES (237, 'D', 'undefined', 0, 74);
INSERT INTO `quiz_questionoption` VALUES (238, 'A', 'undefined', 0, 75);
INSERT INTO `quiz_questionoption` VALUES (239, 'B', 'window对象（在浏览器中）', 1, 75);
INSERT INTO `quiz_questionoption` VALUES (240, 'C', '函数本身', 0, 75);
INSERT INTO `quiz_questionoption` VALUES (241, 'D', '父对象', 0, 75);
INSERT INTO `quiz_questionoption` VALUES (242, 'A', '1', 0, 76);
INSERT INTO `quiz_questionoption` VALUES (243, 'B', '2', 1, 76);
INSERT INTO `quiz_questionoption` VALUES (244, 'C', 'undefined', 0, 76);
INSERT INTO `quiz_questionoption` VALUES (245, 'D', '报错', 0, 76);
INSERT INTO `quiz_questionoption` VALUES (246, 'A', 'beforeCreate', 1, 77);
INSERT INTO `quiz_questionoption` VALUES (247, 'B', 'created', 0, 77);
INSERT INTO `quiz_questionoption` VALUES (248, 'C', 'mounted', 0, 77);
INSERT INTO `quiz_questionoption` VALUES (249, 'D', 'beforeMount', 0, 77);
INSERT INTO `quiz_questionoption` VALUES (250, 'A', 'ref用于基本类型，reactive用于对象类型', 1, 78);
INSERT INTO `quiz_questionoption` VALUES (251, 'B', '两者完全相同', 0, 78);
INSERT INTO `quiz_questionoption` VALUES (252, 'C', 'reactive不能嵌套', 0, 78);
INSERT INTO `quiz_questionoption` VALUES (253, 'D', 'ref是浅响应，reactive是深度响应', 0, 78);
INSERT INTO `quiz_questionoption` VALUES (254, 'A', 'String', 1, 79);
INSERT INTO `quiz_questionoption` VALUES (255, 'B', 'Number', 1, 79);
INSERT INTO `quiz_questionoption` VALUES (256, 'C', 'Boolean', 1, 79);
INSERT INTO `quiz_questionoption` VALUES (257, 'D', 'Integer', 0, 79);
INSERT INTO `quiz_questionoption` VALUES (258, 'E', 'undefined', 1, 79);
INSERT INTO `quiz_questionoption` VALUES (259, 'A', '0', 1, 80);
INSERT INTO `quiz_questionoption` VALUES (260, 'B', '\"\"（空字符串）', 1, 80);
INSERT INTO `quiz_questionoption` VALUES (261, 'C', 'null', 1, 80);
INSERT INTO `quiz_questionoption` VALUES (262, 'D', '[]（空数组）', 0, 80);
INSERT INTO `quiz_questionoption` VALUES (263, 'A', 'onMounted', 1, 81);
INSERT INTO `quiz_questionoption` VALUES (264, 'B', 'onUpdated', 1, 81);
INSERT INTO `quiz_questionoption` VALUES (265, 'C', 'onBeforeUnmount', 1, 81);
INSERT INTO `quiz_questionoption` VALUES (266, 'D', 'onBeforeCreate', 0, 81);
INSERT INTO `quiz_questionoption` VALUES (267, 'A', '正确', 1, 82);
INSERT INTO `quiz_questionoption` VALUES (268, 'B', '错误', 0, 82);
INSERT INTO `quiz_questionoption` VALUES (269, 'A', '正确', 1, 83);
INSERT INTO `quiz_questionoption` VALUES (270, 'B', '错误', 0, 83);
INSERT INTO `quiz_questionoption` VALUES (271, 'A', '正确', 0, 84);
INSERT INTO `quiz_questionoption` VALUES (272, 'B', '错误', 1, 84);
INSERT INTO `quiz_questionoption` VALUES (273, 'A', '正确', 1, 85);
INSERT INTO `quiz_questionoption` VALUES (274, 'B', '错误', 0, 85);
INSERT INTO `quiz_questionoption` VALUES (275, 'A', 'INSERT', 0, 87);
INSERT INTO `quiz_questionoption` VALUES (276, 'B', 'SELECT', 1, 87);
INSERT INTO `quiz_questionoption` VALUES (277, 'C', 'UPDATE', 0, 87);
INSERT INTO `quiz_questionoption` VALUES (278, 'D', 'DELETE', 0, 87);
INSERT INTO `quiz_questionoption` VALUES (279, 'A', 'ORDER BY f ASC', 0, 88);
INSERT INTO `quiz_questionoption` VALUES (280, 'B', 'ORDER BY f DESC', 1, 88);
INSERT INTO `quiz_questionoption` VALUES (281, 'C', 'SORT BY f DESC', 0, 88);
INSERT INTO `quiz_questionoption` VALUES (282, 'D', 'GROUP BY f DESC', 0, 88);
INSERT INTO `quiz_questionoption` VALUES (283, 'A', 'DISTINCT', 1, 89);
INSERT INTO `quiz_questionoption` VALUES (284, 'B', 'UNIQUE', 0, 89);
INSERT INTO `quiz_questionoption` VALUES (285, 'C', 'TOP', 0, 89);
INSERT INTO `quiz_questionoption` VALUES (286, 'D', 'LIMIT', 0, 89);
INSERT INTO `quiz_questionoption` VALUES (287, 'A', 'KEYS *', 1, 90);
INSERT INTO `quiz_questionoption` VALUES (288, 'B', 'SHOW KEYS', 0, 90);
INSERT INTO `quiz_questionoption` VALUES (289, 'C', 'GET ALL', 0, 90);
INSERT INTO `quiz_questionoption` VALUES (290, 'D', 'LIST KEYS', 0, 90);
INSERT INTO `quiz_questionoption` VALUES (291, 'A', 'db.users.find({ age: { $gt: 18 } })', 1, 91);
INSERT INTO `quiz_questionoption` VALUES (292, 'B', 'db.users.find({ age > 18 })', 0, 91);
INSERT INTO `quiz_questionoption` VALUES (293, 'C', 'db.users.find({ age: 18 })', 0, 91);
INSERT INTO `quiz_questionoption` VALUES (294, 'D', 'db.users.select(age > 18)', 0, 91);
INSERT INTO `quiz_questionoption` VALUES (295, 'A', 'RDB', 1, 92);
INSERT INTO `quiz_questionoption` VALUES (296, 'B', 'AOF', 1, 92);
INSERT INTO `quiz_questionoption` VALUES (297, 'C', '两者都支持', 1, 92);
INSERT INTO `quiz_questionoption` VALUES (298, 'D', '只支持DB文件', 0, 92);
INSERT INTO `quiz_questionoption` VALUES (299, 'A', 'COUNT()', 1, 93);
INSERT INTO `quiz_questionoption` VALUES (300, 'B', 'SUM()', 1, 93);
INSERT INTO `quiz_questionoption` VALUES (301, 'C', 'AVG()', 1, 93);
INSERT INTO `quiz_questionoption` VALUES (302, 'D', 'FIND()', 0, 93);
INSERT INTO `quiz_questionoption` VALUES (303, 'E', 'MAX()', 1, 93);
INSERT INTO `quiz_questionoption` VALUES (304, 'A', '主键自动创建唯一索引', 1, 94);
INSERT INTO `quiz_questionoption` VALUES (305, 'B', '索引可以加快查询但会降低写入速度', 1, 94);
INSERT INTO `quiz_questionoption` VALUES (306, 'C', '联合索引遵循最左前缀原则', 1, 94);
INSERT INTO `quiz_questionoption` VALUES (307, 'D', '索引越多越好', 0, 94);
INSERT INTO `quiz_questionoption` VALUES (308, 'A', 'String（SET NX EX）', 1, 95);
INSERT INTO `quiz_questionoption` VALUES (309, 'B', 'Hash', 0, 95);
INSERT INTO `quiz_questionoption` VALUES (310, 'C', 'List', 0, 95);
INSERT INTO `quiz_questionoption` VALUES (311, 'D', 'Set', 0, 95);
INSERT INTO `quiz_questionoption` VALUES (312, 'A', '正确', 1, 96);
INSERT INTO `quiz_questionoption` VALUES (313, 'B', '错误', 0, 96);
INSERT INTO `quiz_questionoption` VALUES (314, 'A', '正确', 1, 97);
INSERT INTO `quiz_questionoption` VALUES (315, 'B', '错误', 0, 97);
INSERT INTO `quiz_questionoption` VALUES (316, 'A', '正确', 0, 98);
INSERT INTO `quiz_questionoption` VALUES (317, 'B', '错误', 1, 98);
INSERT INTO `quiz_questionoption` VALUES (318, 'A', '正确', 0, 99);
INSERT INTO `quiz_questionoption` VALUES (319, 'B', '错误', 1, 99);
INSERT INTO `quiz_questionoption` VALUES (320, 'A', '冒泡排序', 0, 101);
INSERT INTO `quiz_questionoption` VALUES (321, 'B', '选择排序', 0, 101);
INSERT INTO `quiz_questionoption` VALUES (322, 'C', '快速排序', 1, 101);
INSERT INTO `quiz_questionoption` VALUES (323, 'D', '插入排序', 0, 101);
INSERT INTO `quiz_questionoption` VALUES (324, 'A', '数据域和指针域', 1, 102);
INSERT INTO `quiz_questionoption` VALUES (325, 'B', '键和值', 0, 102);
INSERT INTO `quiz_questionoption` VALUES (326, 'C', '左子树和右子树', 0, 102);
INSERT INTO `quiz_questionoption` VALUES (327, 'D', '数组和索引', 0, 102);
INSERT INTO `quiz_questionoption` VALUES (328, 'A', '随机顺序', 0, 103);
INSERT INTO `quiz_questionoption` VALUES (329, 'B', '升序排列', 1, 103);
INSERT INTO `quiz_questionoption` VALUES (330, 'C', '降序排列', 0, 103);
INSERT INTO `quiz_questionoption` VALUES (331, 'D', '层序排列', 0, 103);
INSERT INTO `quiz_questionoption` VALUES (332, 'A', '栈', 0, 104);
INSERT INTO `quiz_questionoption` VALUES (333, 'B', '链表', 1, 104);
INSERT INTO `quiz_questionoption` VALUES (334, 'C', '树', 0, 104);
INSERT INTO `quiz_questionoption` VALUES (335, 'D', '图', 0, 104);
INSERT INTO `quiz_questionoption` VALUES (336, 'A', '问题的最优解包含其子问题的最优解', 1, 105);
INSERT INTO `quiz_questionoption` VALUES (337, 'B', '所有子问题都是独立的', 0, 105);
INSERT INTO `quiz_questionoption` VALUES (338, 'C', '子问题的数量很少', 0, 105);
INSERT INTO `quiz_questionoption` VALUES (339, 'D', '每个子问题只有一种解法', 0, 105);
INSERT INTO `quiz_questionoption` VALUES (340, 'A', '归并排序', 1, 106);
INSERT INTO `quiz_questionoption` VALUES (341, 'B', '贪心算法', 0, 106);
INSERT INTO `quiz_questionoption` VALUES (342, 'C', '动态规划', 0, 106);
INSERT INTO `quiz_questionoption` VALUES (343, 'D', '回溯算法', 0, 106);
INSERT INTO `quiz_questionoption` VALUES (344, 'A', '图中存在负权边', 1, 107);
INSERT INTO `quiz_questionoption` VALUES (345, 'B', '图中所有边权值相同', 0, 107);
INSERT INTO `quiz_questionoption` VALUES (346, 'C', '图中为稀疏图', 0, 107);
INSERT INTO `quiz_questionoption` VALUES (347, 'D', '源点出度为0', 0, 107);
INSERT INTO `quiz_questionoption` VALUES (348, 'A', '冒泡排序', 1, 108);
INSERT INTO `quiz_questionoption` VALUES (349, 'B', '快速排序', 0, 108);
INSERT INTO `quiz_questionoption` VALUES (350, 'C', '归并排序', 1, 108);
INSERT INTO `quiz_questionoption` VALUES (351, 'D', '堆排序', 0, 108);
INSERT INTO `quiz_questionoption` VALUES (352, 'E', '插入排序', 1, 108);
INSERT INTO `quiz_questionoption` VALUES (353, 'A', '数组按下标随机访问', 1, 109);
INSERT INTO `quiz_questionoption` VALUES (354, 'B', '哈希表查找', 1, 109);
INSERT INTO `quiz_questionoption` VALUES (355, 'C', '链表头部插入', 1, 109);
INSERT INTO `quiz_questionoption` VALUES (356, 'D', '链表随机访问', 0, 109);
INSERT INTO `quiz_questionoption` VALUES (357, 'A', '回溯算法本质上是一种深度优先搜索（DFS）', 1, 110);
INSERT INTO `quiz_questionoption` VALUES (358, 'B', '回溯算法通过\"撤销选择\"回退到上一步', 1, 110);
INSERT INTO `quiz_questionoption` VALUES (359, 'C', '回溯算法一定能找到最优解', 0, 110);
INSERT INTO `quiz_questionoption` VALUES (360, 'D', 'N皇后问题是回溯算法的经典应用', 1, 110);
INSERT INTO `quiz_questionoption` VALUES (361, 'A', '正确', 1, 111);
INSERT INTO `quiz_questionoption` VALUES (362, 'B', '错误', 0, 111);
INSERT INTO `quiz_questionoption` VALUES (363, 'A', '正确', 0, 112);
INSERT INTO `quiz_questionoption` VALUES (364, 'B', '错误', 1, 112);
INSERT INTO `quiz_questionoption` VALUES (365, 'A', '正确', 0, 113);
INSERT INTO `quiz_questionoption` VALUES (366, 'B', '错误', 1, 113);
INSERT INTO `quiz_questionoption` VALUES (367, 'A', '正确', 0, 114);
INSERT INTO `quiz_questionoption` VALUES (368, 'B', '错误', 1, 114);
INSERT INTO `quiz_questionoption` VALUES (369, 'A', '负责了XXX项目', 0, 116);
INSERT INTO `quiz_questionoption` VALUES (370, 'B', '使用XXX技术完成了YYY功能', 0, 116);
INSERT INTO `quiz_questionoption` VALUES (371, 'C', '通过优化算法，将查询速度提升80%，支撑日均百万级访问', 1, 116);
INSERT INTO `quiz_questionoption` VALUES (372, 'D', '项目顺利完成', 0, 116);
INSERT INTO `quiz_questionoption` VALUES (373, 'A', 'git log', 1, 117);
INSERT INTO `quiz_questionoption` VALUES (374, 'B', 'git status', 0, 117);
INSERT INTO `quiz_questionoption` VALUES (375, 'C', 'git diff', 0, 117);
INSERT INTO `quiz_questionoption` VALUES (376, 'D', 'git branch', 0, 117);
INSERT INTO `quiz_questionoption` VALUES (377, 'A', 'SYN → SYN-ACK → ACK', 1, 118);
INSERT INTO `quiz_questionoption` VALUES (378, 'B', 'SYN → ACK → SYN', 0, 118);
INSERT INTO `quiz_questionoption` VALUES (379, 'C', 'SYN-ACK → SYN → ACK', 0, 118);
INSERT INTO `quiz_questionoption` VALUES (380, 'D', 'ACK → SYN → SYN-ACK', 0, 118);
INSERT INTO `quiz_questionoption` VALUES (381, 'A', 'PUT', 0, 119);
INSERT INTO `quiz_questionoption` VALUES (382, 'B', 'PATCH', 1, 119);
INSERT INTO `quiz_questionoption` VALUES (383, 'C', 'POST', 0, 119);
INSERT INTO `quiz_questionoption` VALUES (384, 'D', 'GET', 0, 119);
INSERT INTO `quiz_questionoption` VALUES (385, 'A', '进程是资源分配单位，线程是CPU调度单位', 1, 120);
INSERT INTO `quiz_questionoption` VALUES (386, 'B', '线程比进程更占用内存', 0, 120);
INSERT INTO `quiz_questionoption` VALUES (387, 'C', '进程不能共享资源', 0, 120);
INSERT INTO `quiz_questionoption` VALUES (388, 'D', '线程不能创建子线程', 0, 120);
INSERT INTO `quiz_questionoption` VALUES (389, 'A', '权威DNS服务器', 0, 121);
INSERT INTO `quiz_questionoption` VALUES (390, 'B', '根域名服务器', 0, 121);
INSERT INTO `quiz_questionoption` VALUES (391, 'C', '本地DNS缓存/操作系统DNS缓存', 1, 121);
INSERT INTO `quiz_questionoption` VALUES (392, 'D', '递归DNS服务器', 0, 121);
INSERT INTO `quiz_questionoption` VALUES (393, 'A', '不仅回答\"怎么做\"，还解释\"为什么\"', 1, 122);
INSERT INTO `quiz_questionoption` VALUES (394, 'B', '主动分析时间和空间复杂度', 1, 122);
INSERT INTO `quiz_questionoption` VALUES (395, 'C', '提及实际项目中类似问题的解决经验', 1, 122);
INSERT INTO `quiz_questionoption` VALUES (396, 'D', '直接说\"我不知道\"', 0, 122);
INSERT INTO `quiz_questionoption` VALUES (397, 'A', 'git stash', 1, 123);
INSERT INTO `quiz_questionoption` VALUES (398, 'B', 'git commit', 1, 123);
INSERT INTO `quiz_questionoption` VALUES (399, 'C', 'git checkout -- .', 0, 123);
INSERT INTO `quiz_questionoption` VALUES (400, 'D', 'git branch + git checkout', 0, 123);
INSERT INTO `quiz_questionoption` VALUES (401, 'A', '200 OK', 1, 124);
INSERT INTO `quiz_questionoption` VALUES (402, 'B', '201 Created', 1, 124);
INSERT INTO `quiz_questionoption` VALUES (403, 'C', '301 Moved Permanently', 0, 124);
INSERT INTO `quiz_questionoption` VALUES (404, 'D', '204 No Content', 1, 124);
INSERT INTO `quiz_questionoption` VALUES (405, 'A', '正确', 0, 125);
INSERT INTO `quiz_questionoption` VALUES (406, 'B', '错误', 1, 125);
INSERT INTO `quiz_questionoption` VALUES (407, 'A', '正确', 1, 126);
INSERT INTO `quiz_questionoption` VALUES (408, 'B', '错误', 0, 126);
INSERT INTO `quiz_questionoption` VALUES (409, 'A', '正确', 1, 127);
INSERT INTO `quiz_questionoption` VALUES (410, 'B', '错误', 0, 127);
INSERT INTO `quiz_questionoption` VALUES (411, 'A', '正确', 0, 128);
INSERT INTO `quiz_questionoption` VALUES (412, 'B', '错误', 1, 128);
INSERT INTO `quiz_questionoption` VALUES (413, 'A', '正确', 1, 129);
INSERT INTO `quiz_questionoption` VALUES (414, 'B', '错误', 0, 129);
INSERT INTO `quiz_questionoption` VALUES (417, 'A', '<div>', 0, 132);
INSERT INTO `quiz_questionoption` VALUES (418, 'B', '<nav>', 1, 132);
INSERT INTO `quiz_questionoption` VALUES (419, 'C', '<header>', 0, 132);
INSERT INTO `quiz_questionoption` VALUES (420, 'D', '<menu>', 0, 132);
INSERT INTO `quiz_questionoption` VALUES (421, 'A', 'display: block', 0, 133);
INSERT INTO `quiz_questionoption` VALUES (422, 'B', 'display: inline', 0, 133);
INSERT INTO `quiz_questionoption` VALUES (423, 'C', 'display: flex', 1, 133);
INSERT INTO `quiz_questionoption` VALUES (424, 'D', 'display: grid', 0, 133);
INSERT INTO `quiz_questionoption` VALUES (425, 'A', '正确', 1, 134);
INSERT INTO `quiz_questionoption` VALUES (426, 'B', '错误', 0, 134);
INSERT INTO `quiz_questionoption` VALUES (427, 'A', 'push()', 1, 135);
INSERT INTO `quiz_questionoption` VALUES (428, 'B', 'pop()', 0, 135);
INSERT INTO `quiz_questionoption` VALUES (429, 'C', 'shift()', 0, 135);
INSERT INTO `quiz_questionoption` VALUES (430, 'D', 'unshift()', 0, 135);
INSERT INTO `quiz_questionoption` VALUES (431, 'A', '三者完全相同', 0, 136);
INSERT INTO `quiz_questionoption` VALUES (432, 'B', 'const不能重新赋值，let有块级作用域', 1, 136);
INSERT INTO `quiz_questionoption` VALUES (433, 'C', 'var有块级作用域', 0, 136);
INSERT INTO `quiz_questionoption` VALUES (434, 'D', 'let可在同一作用域重复声明', 0, 136);
INSERT INTO `quiz_questionoption` VALUES (435, 'A', '正确', 1, 137);
INSERT INTO `quiz_questionoption` VALUES (436, 'B', '错误', 0, 137);
INSERT INTO `quiz_questionoption` VALUES (437, 'A', 'String', 1, 138);
INSERT INTO `quiz_questionoption` VALUES (438, 'B', 'Number', 1, 138);
INSERT INTO `quiz_questionoption` VALUES (439, 'C', 'Boolean', 1, 138);
INSERT INTO `quiz_questionoption` VALUES (440, 'D', 'Integer', 0, 138);
INSERT INTO `quiz_questionoption` VALUES (441, 'E', 'undefined', 1, 138);
INSERT INTO `quiz_questionoption` VALUES (442, 'A', 'urls.py', 1, 139);
INSERT INTO `quiz_questionoption` VALUES (443, 'B', 'routes.py', 0, 139);
INSERT INTO `quiz_questionoption` VALUES (444, 'C', 'views.py', 0, 139);
INSERT INTO `quiz_questionoption` VALUES (445, 'D', 'config.py', 0, 139);
INSERT INTO `quiz_questionoption` VALUES (446, 'A', 'filter()', 0, 140);
INSERT INTO `quiz_questionoption` VALUES (447, 'B', 'get()', 1, 140);
INSERT INTO `quiz_questionoption` VALUES (448, 'C', 'first()', 0, 140);
INSERT INTO `quiz_questionoption` VALUES (449, 'D', 'find()', 0, 140);
INSERT INTO `quiz_questionoption` VALUES (450, 'A', '正确', 1, 141);
INSERT INTO `quiz_questionoption` VALUES (451, 'B', '错误', 0, 141);
INSERT INTO `quiz_questionoption` VALUES (452, 'A', 'filter()', 0, 142);
INSERT INTO `quiz_questionoption` VALUES (453, 'B', 'len(queryset)', 1, 142);
INSERT INTO `quiz_questionoption` VALUES (454, 'C', 'list(queryset)', 1, 142);
INSERT INTO `quiz_questionoption` VALUES (455, 'D', 'exclude()', 0, 142);
INSERT INTO `quiz_questionoption` VALUES (456, 'E', 'queryset[0]', 1, 142);
INSERT INTO `quiz_questionoption` VALUES (457, 'A', 'INSERT', 0, 143);
INSERT INTO `quiz_questionoption` VALUES (458, 'B', 'SELECT', 1, 143);
INSERT INTO `quiz_questionoption` VALUES (459, 'C', 'UPDATE', 0, 143);
INSERT INTO `quiz_questionoption` VALUES (460, 'D', 'DELETE', 0, 143);
INSERT INTO `quiz_questionoption` VALUES (461, 'A', 'ORDER BY f ASC', 0, 144);
INSERT INTO `quiz_questionoption` VALUES (462, 'B', 'ORDER BY f DESC', 1, 144);
INSERT INTO `quiz_questionoption` VALUES (463, 'C', 'SORT BY f DESC', 0, 144);
INSERT INTO `quiz_questionoption` VALUES (464, 'D', 'GROUP BY f DESC', 0, 144);
INSERT INTO `quiz_questionoption` VALUES (465, 'A', '正确', 1, 145);
INSERT INTO `quiz_questionoption` VALUES (466, 'B', '错误', 0, 145);
INSERT INTO `quiz_questionoption` VALUES (467, 'A', 'COUNT()', 1, 146);
INSERT INTO `quiz_questionoption` VALUES (468, 'B', 'SUM()', 1, 146);
INSERT INTO `quiz_questionoption` VALUES (469, 'C', 'AVG()', 1, 146);
INSERT INTO `quiz_questionoption` VALUES (470, 'D', 'FIND()', 0, 146);
INSERT INTO `quiz_questionoption` VALUES (471, 'E', 'MAX()', 1, 146);
INSERT INTO `quiz_questionoption` VALUES (472, 'A', '索引越多越好', 0, 147);
INSERT INTO `quiz_questionoption` VALUES (473, 'B', '索引可加快查询但会降低写入速度', 1, 147);
INSERT INTO `quiz_questionoption` VALUES (474, 'C', '索引对SELECT没有影响', 0, 147);
INSERT INTO `quiz_questionoption` VALUES (475, 'D', '主键不是索引', 0, 147);
INSERT INTO `quiz_questionoption` VALUES (476, 'A', '正确', 1, 148);
INSERT INTO `quiz_questionoption` VALUES (477, 'B', '错误', 0, 148);
INSERT INTO `quiz_questionoption` VALUES (478, 'A', '冒泡排序', 0, 149);
INSERT INTO `quiz_questionoption` VALUES (479, 'B', '选择排序', 0, 149);
INSERT INTO `quiz_questionoption` VALUES (480, 'C', '快速排序', 1, 149);
INSERT INTO `quiz_questionoption` VALUES (481, 'D', '插入排序', 0, 149);
INSERT INTO `quiz_questionoption` VALUES (482, 'A', '正确', 1, 150);
INSERT INTO `quiz_questionoption` VALUES (483, 'B', '错误', 0, 150);
INSERT INTO `quiz_questionoption` VALUES (484, 'A', '冒泡排序', 1, 151);
INSERT INTO `quiz_questionoption` VALUES (485, 'B', '快速排序', 0, 151);
INSERT INTO `quiz_questionoption` VALUES (486, 'C', '归并排序', 1, 151);
INSERT INTO `quiz_questionoption` VALUES (487, 'D', '堆排序', 0, 151);
INSERT INTO `quiz_questionoption` VALUES (488, 'E', '插入排序', 1, 151);
INSERT INTO `quiz_questionoption` VALUES (489, 'A', '数据域和指针域', 1, 152);
INSERT INTO `quiz_questionoption` VALUES (490, 'B', '键和值', 0, 152);
INSERT INTO `quiz_questionoption` VALUES (491, 'C', '左子树和右子树', 0, 152);
INSERT INTO `quiz_questionoption` VALUES (492, 'D', '数组和索引', 0, 152);
INSERT INTO `quiz_questionoption` VALUES (493, 'A', '随机顺序', 0, 153);
INSERT INTO `quiz_questionoption` VALUES (494, 'B', '升序排列', 1, 153);
INSERT INTO `quiz_questionoption` VALUES (495, 'C', '降序排列', 0, 153);
INSERT INTO `quiz_questionoption` VALUES (496, 'D', '层序排列', 0, 153);
INSERT INTO `quiz_questionoption` VALUES (497, 'A', '正确', 0, 154);
INSERT INTO `quiz_questionoption` VALUES (498, 'B', '错误', 1, 154);

-- ----------------------------
-- Table structure for quiz_studentanswer
-- ----------------------------
DROP TABLE IF EXISTS `quiz_studentanswer`;
CREATE TABLE `quiz_studentanswer`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `answer_text` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_correct` tinyint(1) NULL DEFAULT NULL,
  `score_got` double NOT NULL,
  `question_id` bigint NOT NULL,
  `record_id` bigint NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `quiz_studentanswer_record_id_question_id_0c0ec7cd_uniq`(`record_id` ASC, `question_id` ASC) USING BTREE,
  INDEX `quiz_studentanswer_question_id_aeb56a58_fk_quiz_question_id`(`question_id` ASC) USING BTREE,
  CONSTRAINT `quiz_studentanswer_question_id_aeb56a58_fk_quiz_question_id` FOREIGN KEY (`question_id`) REFERENCES `quiz_question` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `quiz_studentanswer_record_id_c1323c06_fk_quiz_examrecord_id` FOREIGN KEY (`record_id`) REFERENCES `quiz_examrecord` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of quiz_studentanswer
-- ----------------------------
INSERT INTO `quiz_studentanswer` VALUES (14, 'C', 0, 0, 1, 3);
INSERT INTO `quiz_studentanswer` VALUES (15, 'D', 0, 0, 2, 3);
INSERT INTO `quiz_studentanswer` VALUES (16, 'B', 1, 5, 3, 3);
INSERT INTO `quiz_studentanswer` VALUES (17, 'C', 1, 5, 4, 3);
INSERT INTO `quiz_studentanswer` VALUES (18, 'B', 0, 0, 5, 3);
INSERT INTO `quiz_studentanswer` VALUES (19, 'B', 0, 0, 6, 3);
INSERT INTO `quiz_studentanswer` VALUES (20, 'B', 0, 0, 7, 3);
INSERT INTO `quiz_studentanswer` VALUES (21, 'C', 0, 0, 8, 3);
INSERT INTO `quiz_studentanswer` VALUES (22, 'B,C', 0, 0, 9, 3);
INSERT INTO `quiz_studentanswer` VALUES (23, 'B,C', 0, 0, 10, 3);
INSERT INTO `quiz_studentanswer` VALUES (24, 'B,C,E', 0, 0, 11, 3);
INSERT INTO `quiz_studentanswer` VALUES (25, 'A,B,C', 1, 5, 12, 3);
INSERT INTO `quiz_studentanswer` VALUES (26, 'B', 0, 0, 13, 3);
INSERT INTO `quiz_studentanswer` VALUES (27, 'A', 1, 5, 14, 3);
INSERT INTO `quiz_studentanswer` VALUES (28, 'A', 1, 5, 15, 3);
INSERT INTO `quiz_studentanswer` VALUES (29, 'A', 0, 0, 16, 3);
INSERT INTO `quiz_studentanswer` VALUES (30, 'A', 1, 5, 17, 3);
INSERT INTO `quiz_studentanswer` VALUES (31, 'buzhidao', NULL, 0, 18, 3);
INSERT INTO `quiz_studentanswer` VALUES (32, 'A', 0, 0, 19, 3);
INSERT INTO `quiz_studentanswer` VALUES (33, 'C', 0, 0, 20, 3);

SET FOREIGN_KEY_CHECKS = 1;
