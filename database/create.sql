/*
 Navicat Premium Data Transfer

 Source Server         : localhost2
 Source Server Type    : MySQL
 Source Server Version : 80403
 Source Host           : localhost:3306
 Source Schema         : inlislite_v33

 Target Server Type    : MySQL
 Target Server Version : 80403
 File Encoding         : 65001

 Date: 05/11/2026 08:14:16
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for agama
-- ----------------------------
DROP TABLE IF EXISTS `agama`;
CREATE TABLE `agama`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `agama_createby`(`CreateBy`) USING BTREE,
  INDEX `agama_updateby`(`UpdateBy`) USING BTREE,
  INDEX `agama_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `agama_createdate`(`CreateDate`) USING BTREE,
  INDEX `agama_updatedate`(`UpdateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for auth_activation_attempts
-- ----------------------------
DROP TABLE IF EXISTS `auth_activation_attempts`;
CREATE TABLE `auth_activation_attempts`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `user_agent` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for auth_groups
-- ----------------------------
DROP TABLE IF EXISTS `auth_groups`;
CREATE TABLE `auth_groups`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `sort` tinyint NULL DEFAULT NULL,
  `category` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '0',
  `level` int NOT NULL DEFAULT 0,
  `branch_id` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for auth_groups_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_groups_permissions`;
CREATE TABLE `auth_groups_permissions`  (
  `group_id` int UNSIGNED NOT NULL DEFAULT 0,
  `permission_id` int UNSIGNED NOT NULL DEFAULT 0,
  `category` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '0',
  `branch_id` int NOT NULL DEFAULT 0,
  INDEX `auth_groups_permissions_permission_id_foreign`(`permission_id`) USING BTREE,
  INDEX `group_id_permission_id`(`group_id`, `permission_id`) USING BTREE,
  CONSTRAINT `fk_auth_groups_permissions_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_groups` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_auth_groups_permissions_permission_id` FOREIGN KEY (`permission_id`) REFERENCES `auth_permissions` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for auth_groups_users
-- ----------------------------
DROP TABLE IF EXISTS `auth_groups_users`;
CREATE TABLE `auth_groups_users`  (
  `group_id` int UNSIGNED NOT NULL DEFAULT 0,
  `user_id` int UNSIGNED NOT NULL DEFAULT 0,
  INDEX `auth_groups_users_user_id_foreign`(`user_id`) USING BTREE,
  INDEX `group_id_user_id`(`group_id`, `user_id`) USING BTREE,
  CONSTRAINT `fk_auth_groups_users_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_groups` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for auth_logins
-- ----------------------------
DROP TABLE IF EXISTS `auth_logins`;
CREATE TABLE `auth_logins`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `user_id` int UNSIGNED NULL DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `email`(`email`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 188 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for auth_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_permissions`;
CREATE TABLE `auth_permissions`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `route` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `menu` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `category` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1039 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for auth_reset_attempts
-- ----------------------------
DROP TABLE IF EXISTS `auth_reset_attempts`;
CREATE TABLE `auth_reset_attempts`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `email` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ip_address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `user_agent` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for auth_tokens
-- ----------------------------
DROP TABLE IF EXISTS `auth_tokens`;
CREATE TABLE `auth_tokens`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `selector` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `hashedValidator` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `expires` datetime NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `auth_tokens_user_id_foreign`(`user_id`) USING BTREE,
  INDEX `selector`(`selector`) USING BTREE,
  CONSTRAINT `fk_auth_tokens_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 125 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for auth_users_permissions
-- ----------------------------
DROP TABLE IF EXISTS `auth_users_permissions`;
CREATE TABLE `auth_users_permissions`  (
  `user_id` int UNSIGNED NOT NULL DEFAULT 0,
  `permission_id` int UNSIGNED NOT NULL DEFAULT 0,
  INDEX `auth_users_permissions_permission_id_foreign`(`permission_id`) USING BTREE,
  INDEX `user_id_permission_id`(`user_id`, `permission_id`) USING BTREE,
  CONSTRAINT `fk_auth_users_permissions_permission_id` FOREIGN KEY (`permission_id`) REFERENCES `auth_permissions` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for bacaditempat
-- ----------------------------
DROP TABLE IF EXISTS `bacaditempat`;
CREATE TABLE `bacaditempat`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NoPengunjung` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `collection_id` int UNSIGNED NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Member_id` int NULL DEFAULT NULL,
  `Nama` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Location_Id` int NULL DEFAULT NULL,
  `Is_return` enum('0','1') CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT '0',
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `BacaDitempat_NoPengujung`(`NoPengunjung`) USING BTREE,
  INDEX `bacaditempat_createby`(`CreateBy`) USING BTREE,
  INDEX `bacaditempat_updateby`(`UpdateBy`) USING BTREE,
  INDEX `bacaditempat_collections`(`collection_id`) USING BTREE,
  INDEX `bacaditempat_locations`(`Location_Id`) USING BTREE,
  INDEX `bacaditempat_Noanggota`(`Member_id`) USING BTREE,
  CONSTRAINT `fk_bacaditempat_collection_id` FOREIGN KEY (`collection_id`) REFERENCES `collections` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_bacaditempat_location_id` FOREIGN KEY (`Location_Id`) REFERENCES `locations` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_bacaditempat_member_id` FOREIGN KEY (`Member_id`) REFERENCES `members` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for bacaditempat_locations
-- ----------------------------
DROP TABLE IF EXISTS `bacaditempat_locations`;
CREATE TABLE `bacaditempat_locations`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `IP_PC` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Location_ID` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `FK_logincheckpoint_locations`(`Location_ID`) USING BTREE,
  INDEX `checkpoint_locations_createby`(`CreateBy`) USING BTREE,
  INDEX `checkpoint_locations_updateby`(`UpdateBy`) USING BTREE,
  INDEX `bacaditempat_locations_ip`(`IP_PC`) USING BTREE,
  CONSTRAINT `fk_bacaditempat_locations_location_id` FOREIGN KEY (`Location_ID`) REFERENCES `locations` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for bookinglogs
-- ----------------------------
DROP TABLE IF EXISTS `bookinglogs`;
CREATE TABLE `bookinglogs`  (
  `memberId` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `collectionId` int UNSIGNED NULL DEFAULT NULL,
  `bookingDate` datetime NULL DEFAULT NULL,
  `bookingExpired` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  INDEX `fk_bookinglogs_memberId_idx`(`memberId`) USING BTREE,
  INDEX `fk_bookinglogs_collectionid`(`collectionId`) USING BTREE,
  CONSTRAINT `fk_bookinglogs_collectionid` FOREIGN KEY (`collectionId`) REFERENCES `collections` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for branchs
-- ----------------------------
DROP TABLE IF EXISTS `branchs`;
CREATE TABLE `branchs`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `branchs_createby`(`CreateBy`) USING BTREE,
  INDEX `branchs_updateby`(`UpdateBy`) USING BTREE,
  INDEX `branchs_code`(`Code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 44 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for c_categories
-- ----------------------------
DROP TABLE IF EXISTS `c_categories`;
CREATE TABLE `c_categories`  (
  `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `slug` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `sort` mediumint NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `active` tinyint UNSIGNED NOT NULL DEFAULT 1,
  `created_by` int NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for c_logs
-- ----------------------------
DROP TABLE IF EXISTS `c_logs`;
CREATE TABLE `c_logs`  (
  `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT,
  `message` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `controller` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `operation` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ref_table` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ref_id` mediumint UNSIGNED NULL DEFAULT NULL,
  `sort` mediumint NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `active` tinyint UNSIGNED NOT NULL DEFAULT 1,
  `created_by` int NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 453 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for c_menus
-- ----------------------------
DROP TABLE IF EXISTS `c_menus`;
CREATE TABLE `c_menus`  (
  `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `parent` mediumint NOT NULL DEFAULT 0,
  `controller` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `slug` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `icon` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `permission` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `file_image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `type` enum('menu','label','reference') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT 'menu',
  `category_id` mediumint UNSIGNED NOT NULL,
  `category` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT 'backend-menu',
  `sort` mediumint NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `active` tinyint UNSIGNED NOT NULL DEFAULT 1,
  `created_by` int NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_c_menus_category_id`(`category_id`) USING BTREE,
  CONSTRAINT `fk_c_menus_category_id` FOREIGN KEY (`category_id`) REFERENCES `c_categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 269 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for c_parameters
-- ----------------------------
DROP TABLE IF EXISTS `c_parameters`;
CREATE TABLE `c_parameters`  (
  `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `value` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `category` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `sort` mediumint NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `active` tinyint UNSIGNED NOT NULL DEFAULT 1,
  `created_by` int NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 54 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for c_references
-- ----------------------------
DROP TABLE IF EXISTS `c_references`;
CREATE TABLE `c_references`  (
  `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `slug` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `menu_id` mediumint UNSIGNED NULL DEFAULT NULL,
  `sort` mediumint NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `active` tinyint UNSIGNED NOT NULL DEFAULT 1,
  `created_by` int NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 123 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for c_visitors
-- ----------------------------
DROP TABLE IF EXISTS `c_visitors`;
CREATE TABLE `c_visitors`  (
  `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT,
  `slug` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `ip_address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ip_country` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ip_regionName` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ip_city` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ip_lat` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ip_lon` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ip_isp` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `timestamp` datetime NULL DEFAULT NULL,
  `hits` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `sort` mediumint NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `active` tinyint UNSIGNED NOT NULL DEFAULT 1,
  `created_by` int NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `ip_lon`(`ip_lon`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 479 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for cardformats
-- ----------------------------
DROP TABLE IF EXISTS `cardformats`;
CREATE TABLE `cardformats`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Width` int NULL DEFAULT 400,
  `Height` int NULL DEFAULT 400,
  `FontName` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT 'Verdana',
  `FontSize` int NULL DEFAULT 12,
  `FormatTeks` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `FormatTeksNoAuthor` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `cardformats_createby`(`CreateBy`) USING BTREE,
  INDEX `cardformats_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for catalog_embeddings
-- ----------------------------
DROP TABLE IF EXISTS `catalog_embeddings`;
CREATE TABLE `catalog_embeddings`  (
  `Catalog_id` int NOT NULL,
  `Embedding` blob NOT NULL,
  `ContentHash` char(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `UpdatedAt` datetime NOT NULL,
  PRIMARY KEY (`Catalog_id`) USING BTREE,
  INDEX `UpdatedAt`(`UpdatedAt`) USING BTREE,
  CONSTRAINT `fk_catalog_embeddings_catalog_id` FOREIGN KEY (`Catalog_id`) REFERENCES `catalogs` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for catalog_ruas
-- ----------------------------
DROP TABLE IF EXISTS `catalog_ruas`;
CREATE TABLE `catalog_ruas`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `CatalogId` int NOT NULL,
  `Tag` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Indicator1` char(1) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Indicator2` char(1) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Value` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `Sequence` int NOT NULL DEFAULT 0,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `catalog_ruas_catalogs_idx`(`CatalogId`) USING BTREE,
  INDEX `catalog_ruas_createby_idx`(`CreateBy`) USING BTREE,
  INDEX `catalog_ruas_tag`(`Tag`) USING BTREE,
  INDEX `catalog_ruas_IDX1`(`CatalogId`, `Tag`, `Value`(767)) USING BTREE,
  INDEX `catalog_ruas_updateby_idx`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 656 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for catalogfiles
-- ----------------------------
DROP TABLE IF EXISTS `catalogfiles`;
CREATE TABLE `catalogfiles`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Catalog_id` int NOT NULL,
  `FileURL` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `FileFlash` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `IsPublish` tinyint NULL DEFAULT 1,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `IsFromMember` bit(1) NULL DEFAULT b'0',
  `Member_id` int NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `catalogfiles_catalog`(`Catalog_id`) USING BTREE,
  INDEX `catalogfiles_createby`(`CreateBy`) USING BTREE,
  INDEX `catalogfiles_updateby`(`UpdateBy`) USING BTREE,
  INDEX `catalogfiles_fileurl`(`FileURL`) USING BTREE,
  INDEX `catalogfiles_fileflash`(`FileFlash`) USING BTREE,
  INDEX `catalogfiles_ispublish`(`IsPublish`) USING BTREE,
  INDEX `catalogfiles_member_idx`(`Member_id`) USING BTREE,
  CONSTRAINT `fk_catalogfiles_catalog_id` FOREIGN KEY (`Catalog_id`) REFERENCES `catalogs` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for catalogs
-- ----------------------------
DROP TABLE IF EXISTS `catalogs`;
CREATE TABLE `catalogs`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ControlNumber` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `BIBID` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Title` varchar(700) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Author` varchar(700) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Edition` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Publisher` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `PublishLocation` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `PublishYear` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Publikasi` varchar(700) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Subject` varchar(700) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `PhysicalDescription` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ISBN` varchar(700) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CallNumber` varchar(700) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Note` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `Languages` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `DeweyNo` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ApproveDateOPAC` datetime NULL DEFAULT NULL,
  `IsOPAC` tinyint NULL DEFAULT 1,
  `IsBNI` bit(1) NULL DEFAULT b'1',
  `IsKIN` bit(1) NULL DEFAULT b'1',
  `IsRDA` bit(1) NULL DEFAULT b'0',
  `CoverURL` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `Location_id` int NULL DEFAULT NULL,
  `Worksheet_id` int NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `ISDRM` int NOT NULL DEFAULT 0,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `MARC_LOC` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `PRESERVASI_ID` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `QUARANTINEDBY` int NULL DEFAULT NULL,
  `QUARANTINEDDATE` datetime NULL DEFAULT NULL,
  `QUARANTINEDTERMINAL` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Member_id` int NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `IsQUARANTINE` int NULL DEFAULT 0,
  `sort` int NULL DEFAULT NULL,
  `active` int NOT NULL DEFAULT 1,
  `IsPopuler` int NOT NULL DEFAULT 0,
  `IsKeranjang` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `catalogs_BIBID`(`BIBID`) USING BTREE,
  INDEX `catalogs_createby`(`CreateBy`) USING BTREE,
  INDEX `catalogs_updateby`(`UpdateBy`) USING BTREE,
  INDEX `catalogs_author`(`Author`) USING BTREE,
  INDEX `catalogs_edition`(`Edition`) USING BTREE,
  INDEX `catalogs_publisher`(`Publisher`) USING BTREE,
  INDEX `catalogs_publishlocation`(`PublishLocation`) USING BTREE,
  INDEX `catalogs_publishyear`(`PublishYear`) USING BTREE,
  INDEX `catalogs_subject`(`Subject`) USING BTREE,
  INDEX `catalogs_physicaldesc`(`PhysicalDescription`) USING BTREE,
  INDEX `catalogs_isbn`(`ISBN`) USING BTREE,
  INDEX `catalogs_callnumber`(`CallNumber`) USING BTREE,
  INDEX `catalogs_deweyno`(`DeweyNo`) USING BTREE,
  INDEX `catalogs_languages`(`Languages`) USING BTREE,
  INDEX `catalogs_quarantinedby`(`QUARANTINEDBY`) USING BTREE,
  INDEX `catalogs_createdate`(`CreateDate`) USING BTREE,
  INDEX `catalogs_isopac`(`IsOPAC`) USING BTREE,
  INDEX `catalogs_Worksheet_id`(`Worksheet_id`) USING BTREE,
  INDEX `catalogs_Branch_id`(`Branch_id`) USING BTREE,
  INDEX `catalogs_member_idx`(`Member_id`) USING BTREE,
  INDEX `catalogs_controlnumber`(`ControlNumber`) USING BTREE,
  INDEX `catalogs_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `catalogs_updatedate`(`UpdateDate`) USING BTREE,
  INDEX `catalogs_title`(`Title`) USING BTREE,
  INDEX `catalogs_publikasi`(`Publikasi`) USING BTREE,
  INDEX `idx_publish_year`(`PublishYear`) USING BTREE,
  INDEX `idx_languages`(`Languages`(50)) USING BTREE,
  INDEX `idx_create_date`(`CreateDate`) USING BTREE,
  INDEX `fk_catalogs_location_id`(`Location_id`) USING BTREE,
  FULLTEXT INDEX `ft_title`(`Title`),
  FULLTEXT INDEX `ft_author`(`Author`),
  FULLTEXT INDEX `ft_subject`(`Subject`),
  FULLTEXT INDEX `ft_publisher`(`Publisher`),
  FULLTEXT INDEX `ft_all`(`Title`, `Author`, `Subject`, `Publisher`),
  CONSTRAINT `fk_catalogs_location_id` FOREIGN KEY (`Location_id`) REFERENCES `locations` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_catalogs_worksheet_id` FOREIGN KEY (`Worksheet_id`) REFERENCES `worksheets` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for catalogstaging
-- ----------------------------
DROP TABLE IF EXISTS `catalogstaging`;
CREATE TABLE `catalogstaging`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Title` varchar(700) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Author` varchar(700) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Publishment` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Edition` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `MARC_LOC` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `Worksheet_id` int NULL DEFAULT 1,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `catalogstaging_createby`(`CreateBy`) USING BTREE,
  INDEX `catalogstaging_updateby`(`UpdateBy`) USING BTREE,
  INDEX `fk_catalogstaging_worksheet_id`(`Worksheet_id`) USING BTREE,
  CONSTRAINT `fk_catalogstaging_worksheet_id` FOREIGN KEY (`Worksheet_id`) REFERENCES `worksheets` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category`  (
  `category_id` tinyint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(25) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`category_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 17 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for ci_sessions
-- ----------------------------
DROP TABLE IF EXISTS `ci_sessions`;
CREATE TABLE `ci_sessions`  (
  `id` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `timestamp` int UNSIGNED NOT NULL DEFAULT 0,
  `data` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `timestamp`(`timestamp`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collectioncategorys
-- ----------------------------
DROP TABLE IF EXISTS `collectioncategorys`;
CREATE TABLE `collectioncategorys`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `collectioncategorys_createby`(`CreateBy`) USING BTREE,
  INDEX `collectioncategorys_updateby`(`UpdateBy`) USING BTREE,
  INDEX `collectioncategorys_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `collectioncategorys_createdate`(`CreateDate`) USING BTREE,
  INDEX `collectioncategorys_updatedate`(`UpdateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collectioncategorysdefault
-- ----------------------------
DROP TABLE IF EXISTS `collectioncategorysdefault`;
CREATE TABLE `collectioncategorysdefault`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `CollectionCategory_id` int NULL DEFAULT NULL,
  `JenisAnggota_id` int NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `collectioncategorysdefault_category`(`CollectionCategory_id`) USING BTREE,
  INDEX `collectioncategorysdefault_jenis_anggota`(`JenisAnggota_id`) USING BTREE,
  INDEX `collectioncategorysdefault_createby`(`CreateBy`) USING BTREE,
  INDEX `collectioncategorysdefault_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_collectioncategorysdefault_jenisanggota_id` FOREIGN KEY (`JenisAnggota_id`) REFERENCES `jenis_anggota` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collectioncategorysloanhari
-- ----------------------------
DROP TABLE IF EXISTS `collectioncategorysloanhari`;
CREATE TABLE `collectioncategorysloanhari`  (
  `DataID` int NOT NULL AUTO_INCREMENT,
  `Category_id` int NULL DEFAULT NULL,
  `Peminjaman_hari_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`DataID`) USING BTREE,
  INDEX `collectioncategorysloanhari_category_id`(`Category_id`) USING BTREE,
  INDEX `collectioncategorysloanhari_peminjaman_hari_id`(`Peminjaman_hari_id`) USING BTREE,
  INDEX `collectioncategorysloanhari_createby`(`CreateBy`) USING BTREE,
  INDEX `collectioncategorysloanhari_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_collectioncategorysloanhari_peminjaman_hari_id` FOREIGN KEY (`Peminjaman_hari_id`) REFERENCES `peraturan_peminjaman_hari` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 90 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collectionloanextends
-- ----------------------------
DROP TABLE IF EXISTS `collectionloanextends`;
CREATE TABLE `collectionloanextends`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `CollectionLoan_id` bigint NOT NULL,
  `CollectionLoanItem_id` int NOT NULL,
  `Collection_id` int UNSIGNED NOT NULL,
  `Member_id` int NOT NULL,
  `DateExtend` datetime NOT NULL,
  `DueDateExtend` datetime NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `collectionloanextends_colloan_idx`(`CollectionLoan_id`) USING BTREE,
  INDEX `collectionloanextends_colloanitem_idx`(`CollectionLoanItem_id`) USING BTREE,
  INDEX `collectionloanextends_col_idx`(`Collection_id`) USING BTREE,
  INDEX `collectionloanextends_member_idx`(`Member_id`) USING BTREE,
  INDEX `collectionloanextends_createby_idx`(`CreateBy`) USING BTREE,
  INDEX `collectionloanextends_updateby_idx`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_collectionloanextends_collection_id` FOREIGN KEY (`Collection_id`) REFERENCES `collections` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_collectionloanextends_collectionloan_id` FOREIGN KEY (`CollectionLoan_id`) REFERENCES `collectionloans` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_collectionloanextends_collectionloanitem_id` FOREIGN KEY (`CollectionLoanItem_id`) REFERENCES `collectionloanitems` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_collectionloanextends_member_id` FOREIGN KEY (`Member_id`) REFERENCES `members` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collectionloanitems
-- ----------------------------
DROP TABLE IF EXISTS `collectionloanitems`;
CREATE TABLE `collectionloanitems`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `CollectionLoan_id` bigint NOT NULL,
  `LoanDate` datetime NULL DEFAULT NULL,
  `DueDate` datetime NULL DEFAULT NULL,
  `ActualReturn` datetime NULL DEFAULT NULL,
  `LateDays` int NULL DEFAULT NULL,
  `LoanStatus` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Collection_id` int UNSIGNED NOT NULL,
  `member_id` int NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `collectionloanitems_members`(`member_id`) USING BTREE,
  INDEX `collectionloanitems_LoanDate`(`LoanDate`) USING BTREE,
  INDEX `collectionloanitems_LoanStatus`(`LoanStatus`) USING BTREE,
  INDEX `collectionloanitems_createby`(`CreateBy`) USING BTREE,
  INDEX `collectionloanitems_updateby`(`UpdateBy`) USING BTREE,
  INDEX `collectionloanitems_collections`(`Collection_id`) USING BTREE,
  INDEX `collectionloanitems_collectionloans`(`CollectionLoan_id`) USING BTREE,
  INDEX `collectionloanitems_duedate`(`DueDate`) USING BTREE,
  INDEX `collectionloanitems_actualreturn`(`ActualReturn`) USING BTREE,
  INDEX `collectionloanitems_idx1`(`LoanDate`, `member_id`) USING BTREE,
  CONSTRAINT `fk_collectionloanitems_collection_id` FOREIGN KEY (`Collection_id`) REFERENCES `collections` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collectionloans
-- ----------------------------
DROP TABLE IF EXISTS `collectionloans`;
CREATE TABLE `collectionloans`  (
  `ID` bigint NOT NULL AUTO_INCREMENT,
  `CollectionCount` int NULL DEFAULT 0,
  `LateCount` int NULL DEFAULT 0,
  `ExtendCount` int NULL DEFAULT 0,
  `LoanCount` int NULL DEFAULT 0,
  `ReturnCount` int NULL DEFAULT 0,
  `Member_id` int NOT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `LocationLibrary_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `Member_id`(`Member_id`) USING BTREE,
  INDEX `Branch_id`(`Branch_id`) USING BTREE,
  INDEX `collectionloans_createby`(`CreateBy`) USING BTREE,
  INDEX `collectionloans_updateby`(`UpdateBy`) USING BTREE,
  INDEX `FK_collectionloans_location_library`(`LocationLibrary_id`) USING BTREE,
  CONSTRAINT `fk_collectionloans_locationlibrary_id` FOREIGN KEY (`LocationLibrary_id`) REFERENCES `location_library` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 26052800012 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collectionlocations
-- ----------------------------
DROP TABLE IF EXISTS `collectionlocations`;
CREATE TABLE `collectionlocations`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Description` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `collectionlocations_createby`(`CreateBy`) USING BTREE,
  INDEX `collectionlocations_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collectionmedias
-- ----------------------------
DROP TABLE IF EXISTS `collectionmedias`;
CREATE TABLE `collectionmedias`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Worksheet_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `collectionmedias_worksheet`(`Worksheet_id`) USING BTREE,
  INDEX `collectionmedias_createby`(`CreateBy`) USING BTREE,
  INDEX `collectionmedias_updateby`(`UpdateBy`) USING BTREE,
  INDEX `collectionmedias_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `collectionmedias_createdate`(`CreateDate`) USING BTREE,
  INDEX `collectionmedias_updatedate`(`UpdateDate`) USING BTREE,
  CONSTRAINT `fk_collectionmedias_worksheet_id` FOREIGN KEY (`Worksheet_id`) REFERENCES `worksheets` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 41 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collectionrules
-- ----------------------------
DROP TABLE IF EXISTS `collectionrules`;
CREATE TABLE `collectionrules`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `collectionrules_createby`(`CreateBy`) USING BTREE,
  INDEX `collectionrules_updateby`(`UpdateBy`) USING BTREE,
  INDEX `collectionrules_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `collectionrules_createdate`(`CreateDate`) USING BTREE,
  INDEX `collectionrules_updatedate`(`UpdateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collectionrulesitems
-- ----------------------------
DROP TABLE IF EXISTS `collectionrulesitems`;
CREATE TABLE `collectionrulesitems`  (
  `CollectionRules_id` int NOT NULL,
  `StartDay` int NOT NULL,
  `EndDay` int NOT NULL,
  `SuspendDays` int NULL DEFAULT 0,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  INDEX `CollectionRules_id`(`CollectionRules_id`) USING BTREE,
  INDEX `collectionrulesitems_createby`(`CreateBy`) USING BTREE,
  INDEX `collectionrulesitems_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_collectionrulesitems_collectionrules_id` FOREIGN KEY (`CollectionRules_id`) REFERENCES `collectionrules` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collections
-- ----------------------------
DROP TABLE IF EXISTS `collections`;
CREATE TABLE `collections`  (
  `ID` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `NomorBarcode` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `NoInduk` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Currency` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `RFID` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Price` decimal(10, 0) NULL DEFAULT NULL,
  `PriceType` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `TanggalPengadaan` datetime NULL DEFAULT NULL,
  `CallNumber` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `Catalog_id` int NULL DEFAULT NULL,
  `Partner_id` int NULL DEFAULT NULL,
  `Location_id` int NULL DEFAULT NULL,
  `Rule_id` int NULL DEFAULT NULL,
  `Category_id` int NULL DEFAULT NULL,
  `Media_id` int NULL DEFAULT NULL,
  `Source_id` int NULL DEFAULT NULL,
  `Status_id` int NULL DEFAULT 9,
  `Location_Library_id` int NULL DEFAULT NULL,
  `Keterangan_Sumber` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `IsVerified` bit(1) NULL DEFAULT b'0',
  `QUARANTINEDBY` int NULL DEFAULT NULL,
  `QUARANTINEDDATE` date NULL DEFAULT NULL,
  `QUARANTINEDTERMINAL` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ISREFERENSI` bit(1) NULL DEFAULT b'0',
  `EDISISERIAL` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `NOJILID` int NULL DEFAULT NULL,
  `TANGGAL_TERBIT_EDISI_SERIAL` date NULL DEFAULT NULL,
  `BAHAN_SERTAAN` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KETERANGAN_LAIN` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `TGLENTRYJILID` date NULL DEFAULT NULL,
  `IDJILID` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `NOMORPANGGILJILID` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ISOPAC` tinyint NULL DEFAULT 1,
  `ISDRM` int NOT NULL DEFAULT 0,
  `JILIDCREATEBY` int NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `BookingMemberID` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `BookingExpiredDate` datetime NULL DEFAULT NULL,
  `IsDeposit` int NULL DEFAULT NULL,
  `NomorDeposit` varchar(21) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ThnTerbitDeposit` int NULL DEFAULT NULL,
  `deposit_ws_ID` int NULL DEFAULT NULL,
  `deposit_kode_wilayah_ID` int NULL DEFAULT NULL,
  `Nomor_Regis` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `NomorBarcodeBMN` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `IsQUARANTINE` int NULL DEFAULT 0,
  `active` int NULL DEFAULT 1,
  `IsKeranjang` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `collections_NomorBarcode`(`NomorBarcode`) USING BTREE,
  INDEX `Branch_id`(`Branch_id`) USING BTREE,
  INDEX `Catalog_id`(`Catalog_id`) USING BTREE,
  INDEX `Partner_id`(`Partner_id`) USING BTREE,
  INDEX `Location_id`(`Location_id`) USING BTREE,
  INDEX `Rule_id`(`Rule_id`) USING BTREE,
  INDEX `Category_id`(`Category_id`) USING BTREE,
  INDEX `Media_id`(`Media_id`) USING BTREE,
  INDEX `Source_id`(`Source_id`) USING BTREE,
  INDEX `collections_callnumber`(`CallNumber`) USING BTREE,
  INDEX `collections_status`(`Status_id`) USING BTREE,
  INDEX `collections_createby`(`CreateBy`) USING BTREE,
  INDEX `collections_updateby`(`UpdateBy`) USING BTREE,
  INDEX `collections_quarantinedby`(`QUARANTINEDBY`) USING BTREE,
  INDEX `collections_jilidcreateby`(`JILIDCREATEBY`) USING BTREE,
  INDEX `collections_idjilid`(`IDJILID`) USING BTREE,
  INDEX `collections_currency`(`Currency`) USING BTREE,
  INDEX `collections_NoInduk`(`NoInduk`) USING BTREE,
  INDEX `collections_edisiserial`(`EDISISERIAL`) USING BTREE,
  INDEX `collections_nopanggiljilid`(`NOMORPANGGILJILID`) USING BTREE,
  INDEX `collections_jilid1`(`IDJILID`, `NOMORPANGGILJILID`, `Catalog_id`) USING BTREE,
  INDEX `collections_tglentryjilid`(`TGLENTRYJILID`) USING BTREE,
  INDEX `collections_tanggalpengadaan`(`TanggalPengadaan`) USING BTREE,
  INDEX `collections_rfid`(`RFID`) USING BTREE,
  INDEX `collections_location_library_idx`(`Location_Library_id`) USING BTREE,
  INDEX `collections_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `collections_createdate`(`CreateDate`) USING BTREE,
  INDEX `collections_updatedate`(`UpdateDate`) USING BTREE,
  CONSTRAINT `fk_collections_catalog_id` FOREIGN KEY (`Catalog_id`) REFERENCES `catalogs` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_collections_location_library_id` FOREIGN KEY (`Location_Library_id`) REFERENCES `location_library` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_collections_partner_id` FOREIGN KEY (`Partner_id`) REFERENCES `partners` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_collections_rule_id` FOREIGN KEY (`Rule_id`) REFERENCES `collectionrules` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_collections_status_id` FOREIGN KEY (`Status_id`) REFERENCES `collectionstatus` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collectionsources
-- ----------------------------
DROP TABLE IF EXISTS `collectionsources`;
CREATE TABLE `collectionsources`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `collectionsources_createby`(`CreateBy`) USING BTREE,
  INDEX `collectionsources_updateby`(`UpdateBy`) USING BTREE,
  INDEX `collectionsources_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `collectionsources_createdate`(`CreateDate`) USING BTREE,
  INDEX `collectionsources_updatedate`(`UpdateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for collectionstatus
-- ----------------------------
DROP TABLE IF EXISTS `collectionstatus`;
CREATE TABLE `collectionstatus`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `collectionstatus_createby`(`CreateBy`) USING BTREE,
  INDEX `collectionstatus_updateby`(`UpdateBy`) USING BTREE,
  INDEX `collectionstatus_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `collectionstatus_createdate`(`CreateDate`) USING BTREE,
  INDEX `collectionstatus_updatedate`(`UpdateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for colloclib
-- ----------------------------
DROP TABLE IF EXISTS `colloclib`;
CREATE TABLE `colloclib`  (
  `Col_id` int UNSIGNED NOT NULL,
  `LocLib_id` int NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  INDEX `Col_id`(`Col_id`) USING BTREE,
  INDEX `LocLib_id`(`LocLib_id`) USING BTREE,
  INDEX `colloclib_createby`(`CreateBy`) USING BTREE,
  INDEX `colloclib_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_colloclib_col_id` FOREIGN KEY (`Col_id`) REFERENCES `collections` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_colloclib_loclib_id` FOREIGN KEY (`LocLib_id`) REFERENCES `location_library` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for currency
-- ----------------------------
DROP TABLE IF EXISTS `currency`;
CREATE TABLE `currency`  (
  `Currency` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Description` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Sort_ID` int NULL DEFAULT 999,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`Currency`) USING BTREE,
  UNIQUE INDEX `CURRENCY_UNIQUE`(`Currency`) USING BTREE,
  INDEX `currency_createby`(`CreateBy`) USING BTREE,
  INDEX `currency_updateby`(`UpdateBy`) USING BTREE,
  INDEX `currency_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `currency_createdate`(`CreateDate`) USING BTREE,
  INDEX `currency_updatedate`(`UpdateDate`) USING BTREE,
  INDEX `currency_sortno`(`Sort_ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for database_seeder_runs
-- ----------------------------
DROP TABLE IF EXISTS `database_seeder_runs`;
CREATE TABLE `database_seeder_runs`  (
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `checksum` char(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `executed_at` datetime NOT NULL,
  PRIMARY KEY (`name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for departments
-- ----------------------------
DROP TABLE IF EXISTS `departments`;
CREATE TABLE `departments`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Description` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `IsActive` bit(1) NULL DEFAULT b'1',
  `ParentID` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `Code`(`Code`) USING BTREE,
  INDEX `ParentID`(`ParentID`) USING BTREE,
  INDEX `departments_createby`(`CreateBy`) USING BTREE,
  INDEX `departments_updateby`(`UpdateBy`) USING BTREE,
  INDEX `departments_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `departments_createdate`(`CreateDate`) USING BTREE,
  INDEX `departments_updatedate`(`UpdateDate`) USING BTREE,
  CONSTRAINT `fk_departments_parentid` FOREIGN KEY (`ParentID`) REFERENCES `departments` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for djkn_data
-- ----------------------------
DROP TABLE IF EXISTS `djkn_data`;
CREATE TABLE `djkn_data`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Collection_id` int UNSIGNED NULL DEFAULT NULL,
  `Cover` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Finishing_Cover` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Finishing_HardCover` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Binding` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Total_Page` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Paper_Type` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Book_Size` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Condition_Book` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Conditions_Outdated` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `FULL_COLOR` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `djkn_data_createby_idx`(`CreateBy`) USING BTREE,
  INDEX `djkn_data_updateby_idx`(`UpdateBy`) USING BTREE,
  INDEX `djkn_data_collection_idx`(`Collection_id`) USING BTREE,
  CONSTRAINT `fk_djkn_data_collection_id` FOREIGN KEY (`Collection_id`) REFERENCES `collections` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for fielddatas
-- ----------------------------
DROP TABLE IF EXISTS `fielddatas`;
CREATE TABLE `fielddatas`  (
  `Field_id` int NOT NULL,
  `Code` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Delimiter` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `SortNo` int NULL DEFAULT 99,
  `Repeatable` bit(1) NULL DEFAULT b'0',
  `IsShow` bit(1) NULL DEFAULT b'1',
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`Field_id`, `Code`) USING BTREE,
  INDEX `fielddatas_delimiter`(`Delimiter`) USING BTREE,
  INDEX `fielddatas_createby`(`CreateBy`) USING BTREE,
  INDEX `fielddatas_updateby`(`UpdateBy`) USING BTREE,
  INDEX `fielddatas_fieldid`(`Field_id`) USING BTREE,
  INDEX `fielddatas_code`(`Code`) USING BTREE,
  CONSTRAINT `fk_fielddatas_field_id` FOREIGN KEY (`Field_id`) REFERENCES `fields` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for fieldgroups
-- ----------------------------
DROP TABLE IF EXISTS `fieldgroups`;
CREATE TABLE `fieldgroups`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `fieldgroups_createby`(`CreateBy`) USING BTREE,
  INDEX `fieldgroups_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for fieldindicator1s
-- ----------------------------
DROP TABLE IF EXISTS `fieldindicator1s`;
CREATE TABLE `fieldindicator1s`  (
  `Field_id` int NOT NULL,
  `Code` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`Field_id`, `Code`) USING BTREE,
  INDEX `Field_id`(`Field_id`) USING BTREE,
  INDEX `fieldindicator1s_createby`(`CreateBy`) USING BTREE,
  INDEX `fieldindicator1s_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_fieldindicator1s_field_id` FOREIGN KEY (`Field_id`) REFERENCES `fields` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for fieldindicator2s
-- ----------------------------
DROP TABLE IF EXISTS `fieldindicator2s`;
CREATE TABLE `fieldindicator2s`  (
  `Field_id` int NOT NULL,
  `Code` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`Field_id`, `Code`) USING BTREE,
  INDEX `Field_id`(`Field_id`) USING BTREE,
  INDEX `fieldindicator2s_createby`(`CreateBy`) USING BTREE,
  INDEX `fieldindicator2s_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_fieldindicator2s_field_id` FOREIGN KEY (`Field_id`) REFERENCES `fields` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for fields
-- ----------------------------
DROP TABLE IF EXISTS `fields`;
CREATE TABLE `fields`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Tag` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Name` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Fixed` bit(1) NULL DEFAULT NULL,
  `Enabled` bit(1) NULL DEFAULT NULL,
  `Length` int NULL DEFAULT NULL,
  `Repeatable` bit(1) NULL DEFAULT NULL,
  `Mandatory` bit(1) NULL DEFAULT NULL,
  `IsCustomable` bit(1) NULL DEFAULT NULL,
  `Format_id` int NOT NULL,
  `Group_id` int NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `DEFAULTSUBTAG` varchar(12) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT 'a',
  `ISSUBSERIAL` bit(1) NULL DEFAULT b'0',
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `UQ_Tag`(`Tag`, `Format_id`) USING BTREE,
  INDEX `Format_id`(`Format_id`) USING BTREE,
  INDEX `Group_id`(`Group_id`) USING BTREE,
  INDEX `fields_createby`(`CreateBy`) USING BTREE,
  INDEX `fields_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_fields_format_id` FOREIGN KEY (`Format_id`) REFERENCES `formats` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_fields_group_id` FOREIGN KEY (`Group_id`) REFERENCES `fieldgroups` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 143 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for formats
-- ----------------------------
DROP TABLE IF EXISTS `formats`;
CREATE TABLE `formats`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Name` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `formats_createby`(`CreateBy`) USING BTREE,
  INDEX `formats_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for groupguesses
-- ----------------------------
DROP TABLE IF EXISTS `groupguesses`;
CREATE TABLE `groupguesses`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NamaKetua` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `NomerTelponKetua` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `AsalInstansi` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `AlamatInstansi` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CountPersonel` int NULL DEFAULT NULL,
  `CountPNS` int NULL DEFAULT NULL,
  `CountPSwasta` int NULL DEFAULT NULL,
  `CountPeneliti` int NULL DEFAULT NULL,
  `CountGuru` int NULL DEFAULT NULL,
  `CountDosen` int NULL DEFAULT NULL,
  `CountPensiunan` int NULL DEFAULT NULL,
  `CountTNI` int NULL DEFAULT NULL,
  `CountWiraswasta` int NULL DEFAULT NULL,
  `CountPelajar` int NULL DEFAULT NULL,
  `CountMahasiswa` int NULL DEFAULT NULL,
  `CountLainnya` int NULL DEFAULT NULL,
  `CountSD` int NULL DEFAULT NULL,
  `CountTk` int NOT NULL DEFAULT 0,
  `CountSMP` int NULL DEFAULT NULL,
  `CountSMA` int NULL DEFAULT NULL,
  `CountD1` int NULL DEFAULT NULL,
  `CountD2` int NULL DEFAULT NULL,
  `CountD3` int NULL DEFAULT NULL,
  `CountS1` int NULL DEFAULT NULL,
  `CountS2` int NULL DEFAULT NULL,
  `CountS3` int NULL DEFAULT NULL,
  `CountLaki` int NULL DEFAULT NULL,
  `CountPerempuan` int NULL DEFAULT NULL,
  `TujuanKunjungan_ID` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `LocationLoans_ID` int NULL DEFAULT NULL,
  `Location_ID` int NULL DEFAULT NULL,
  `TeleponInstansi` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `EmailInstansi` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Information` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `NoPengunjung` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `groupguesses_locations`(`Location_ID`) USING BTREE,
  INDEX `groupguesses_tujuankunjungan_fk`(`TujuanKunjungan_ID`) USING BTREE,
  INDEX `groupguesses_createby`(`CreateBy`) USING BTREE,
  INDEX `groupguesses_updateby`(`UpdateBy`) USING BTREE,
  INDEX `groupguesses_loclib_idx`(`LocationLoans_ID`) USING BTREE,
  CONSTRAINT `fk_groupguesses_location_id` FOREIGN KEY (`Location_ID`) REFERENCES `locations` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_groupguesses_locationloans_id` FOREIGN KEY (`LocationLoans_ID`) REFERENCES `location_library` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_groupguesses_tujuankunjungan_id` FOREIGN KEY (`TujuanKunjungan_ID`) REFERENCES `tujuan_kunjungan` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 201 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for guestbook_kiosks
-- ----------------------------
DROP TABLE IF EXISTS `guestbook_kiosks`;
CREATE TABLE `guestbook_kiosks`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Location_id` int NOT NULL,
  `CodeHash` char(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `CodeExpiresAt` datetime NOT NULL,
  `ActivatedAt` datetime NULL DEFAULT NULL,
  `ActivatedTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ExpiresAt` datetime NULL DEFAULT NULL,
  `RevokedAt` datetime NULL DEFAULT NULL,
  `RevokedBy` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NOT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `CodeHash`(`CodeHash`) USING BTREE,
  INDEX `Location_id`(`Location_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for historydata
-- ----------------------------
DROP TABLE IF EXISTS `historydata`;
CREATE TABLE `historydata`  (
  `ID` bigint NOT NULL AUTO_INCREMENT,
  `Action` varchar(10) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `TableName` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `IDRef` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `Note` text CHARACTER SET latin1 COLLATE latin1_general_ci NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `Member_id` int NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `historydata_createby`(`CreateBy`) USING BTREE,
  INDEX `historydata_updateby`(`UpdateBy`) USING BTREE,
  INDEX `historydata_IDX1`(`TableName`, `IDRef`, `Action`) USING BTREE,
  INDEX `historydata_IDX2`(`TableName`, `Action`, `CreateBy`, `CreateDate`) USING BTREE,
  INDEX `historydata_createdate`(`CreateDate`) USING BTREE,
  INDEX `historydata_member_idx`(`Member_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for holidays
-- ----------------------------
DROP TABLE IF EXISTS `holidays`;
CREATE TABLE `holidays`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Dates` datetime NOT NULL,
  `Names` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `holidays_createby`(`CreateBy`) USING BTREE,
  INDEX `holidays_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for inbox
-- ----------------------------
DROP TABLE IF EXISTS `inbox`;
CREATE TABLE `inbox`  (
  `UpdatedInDB` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `ReceivingDateTime` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `Text` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `SenderNumber` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `Coding` enum('Default_No_Compression','Unicode_No_Compression','8bit','Default_Compression','Unicode_Compression') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT 'Default_No_Compression',
  `UDH` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `SMSCNumber` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `Class` int NOT NULL DEFAULT -1,
  `TextDecoded` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ID` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `RecipientID` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Processed` enum('false','true') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT 'false',
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for jenis_anggota
-- ----------------------------
DROP TABLE IF EXISTS `jenis_anggota`;
CREATE TABLE `jenis_anggota`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `jenisanggota` varchar(50) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `MasaBerlakuAnggota` int NULL DEFAULT 365,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `BiayaPendaftaran` decimal(10, 0) NULL DEFAULT 0,
  `BiayaPerpanjangan` decimal(10, 0) NULL DEFAULT 0,
  `UploadDokumenKeanggotaanOnline` bit(1) NULL DEFAULT b'0',
  `MaxPinjamKoleksi` int NULL DEFAULT 1000,
  `MaxLoanDays` int NULL DEFAULT 0,
  `DendaType` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT 'Konstan',
  `DendaTenorJumlah` double NULL DEFAULT 0,
  `DendaTenorSatuan` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT 'Hari',
  `DendaPerTenor` decimal(10, 0) NULL DEFAULT 0,
  `DendaTenorMultiply` int NULL DEFAULT 1,
  `SuspendMember` bit(1) NULL DEFAULT b'0',
  `WarningLoanDueDay` int NULL DEFAULT 0,
  `SuspendType` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT 'Konstan',
  `SuspendTenorJumlah` double NULL DEFAULT 0,
  `SuspendTenorSatuan` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT 'Hari',
  `DaySuspend` int NULL DEFAULT 0,
  `SuspendTenorMultiply` int NULL DEFAULT 1,
  `DayPerpanjang` int NULL DEFAULT 0,
  `CountPerpanjang` int NULL DEFAULT 0,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `active` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `jenis_anggota_createby`(`CreateBy`) USING BTREE,
  INDEX `jenis_anggota_updateby`(`UpdateBy`) USING BTREE,
  INDEX `jenis_anggota_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `jenis_anggota_createdate`(`CreateDate`) USING BTREE,
  INDEX `jenis_anggota_updatedate`(`UpdateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for jenis_denda
-- ----------------------------
DROP TABLE IF EXISTS `jenis_denda`;
CREATE TABLE `jenis_denda`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `jenis_denda_createby`(`CreateBy`) USING BTREE,
  INDEX `jenis_denda_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for jenis_kelamin
-- ----------------------------
DROP TABLE IF EXISTS `jenis_kelamin`;
CREATE TABLE `jenis_kelamin`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `sort` int NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `active` int NOT NULL DEFAULT 1,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `jenis_kelamin_createby`(`CreateBy`) USING BTREE,
  INDEX `jenis_kelamin_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for jenis_pelanggaran
-- ----------------------------
DROP TABLE IF EXISTS `jenis_pelanggaran`;
CREATE TABLE `jenis_pelanggaran`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `JenisPelanggaran` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Keterangan` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `sort` int NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `active` int NOT NULL DEFAULT 1,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `jenis_pelanggaran_createby`(`CreateBy`) USING BTREE,
  INDEX `jenis_pelanggaran_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for jenis_permohonan
-- ----------------------------
DROP TABLE IF EXISTS `jenis_permohonan`;
CREATE TABLE `jenis_permohonan`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `jenis_permohonan_createby`(`CreateBy`) USING BTREE,
  INDEX `jenis_permohonan_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for jenis_perpustakaan
-- ----------------------------
DROP TABLE IF EXISTS `jenis_perpustakaan`;
CREATE TABLE `jenis_perpustakaan`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `sort` int NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `active` int NOT NULL DEFAULT 1,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `jenis_perpustakaan_createby`(`CreateBy`) USING BTREE,
  INDEX `jenis_perpustakaan_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for judul_koleksi
-- ----------------------------
DROP TABLE IF EXISTS `judul_koleksi`;
CREATE TABLE `judul_koleksi`  (
  `no` int NOT NULL,
  `judul_pernyataan` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ed_cet` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `kota` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `penerbit` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `tahun` int NULL DEFAULT NULL,
  `no_induk` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `no_class` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `no_panggil` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `pengarang` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `kolasi` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `catatan` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `bibliografi` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `indeks` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `isbn` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `subjek1` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `subjek2` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `subjek3` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `subjek4` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `tet1` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `tet2` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `tet3` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  INDEX `judul_koleksi_createby`(`CreateBy`) USING BTREE,
  INDEX `judul_koleksi_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for kabupaten
-- ----------------------------
DROP TABLE IF EXISTS `kabupaten`;
CREATE TABLE `kabupaten`  (
  `ID` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `NamaKab` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `PropinsiID` int NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `kabupaten_nama`(`NamaKab`) USING BTREE,
  INDEX `kabupaten_propinsi`(`PropinsiID`) USING BTREE,
  INDEX `kabupaten_createby`(`CreateBy`) USING BTREE,
  INDEX `kabupaten_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_kabupaten_propinsiid` FOREIGN KEY (`PropinsiID`) REFERENCES `propinsi` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 499 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for kata_sandang
-- ----------------------------
DROP TABLE IF EXISTS `kata_sandang`;
CREATE TABLE `kata_sandang`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Tag` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Name` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `JumlahKarakter` int NULL DEFAULT 1,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `kata_sandang_tag`(`Tag`) USING BTREE,
  INDEX `kata_sandang_name`(`Name`) USING BTREE,
  INDEX `kata_sandang_createby`(`CreateBy`) USING BTREE,
  INDEX `kata_sandang_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for kelas_siswa
-- ----------------------------
DROP TABLE IF EXISTS `kelas_siswa`;
CREATE TABLE `kelas_siswa`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `namakelassiswa` varchar(50) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `kelas_siswa_createby`(`CreateBy`) USING BTREE,
  INDEX `kelas_siswa_updateby`(`UpdateBy`) USING BTREE,
  INDEX `kelas_siswa_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `kelas_siswa_createdate`(`CreateDate`) USING BTREE,
  INDEX `kelas_siswa_updatedate`(`UpdateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for kelompok_pelanggaran
-- ----------------------------
DROP TABLE IF EXISTS `kelompok_pelanggaran`;
CREATE TABLE `kelompok_pelanggaran`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Jumlah` int NULL DEFAULT 0 COMMENT 'JumlahPelanggaran',
  `Warna` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `SuspendMember` tinyint UNSIGNED NULL DEFAULT 0,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `kelompok_pelanggaran_createby`(`CreateBy`) USING BTREE,
  INDEX `kelompok_pelanggaran_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for kriteria_koleksi
-- ----------------------------
DROP TABLE IF EXISTS `kriteria_koleksi`;
CREATE TABLE `kriteria_koleksi`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `jns_kriteria` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `catalog_id` int NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `author` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `alamat_image` varchar(500) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `PublishYear` varchar(25) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Jumlah` int NULL DEFAULT NULL,
  `worksheet_name` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `isLKD` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `kriteria_koleksi_idx1`(`catalog_id`) USING BTREE,
  INDEX `kriteria_koleksi_createby_idx`(`CreateBy`) USING BTREE,
  INDEX `kriteria_koleksi_updateby_idx`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_kriteria_koleksi_catalog_id` FOREIGN KEY (`catalog_id`) REFERENCES `catalogs` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for layanan_perpustakaan
-- ----------------------------
DROP TABLE IF EXISTS `layanan_perpustakaan`;
CREATE TABLE `layanan_perpustakaan`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama_layanan` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `deskripsi` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `foto` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `location_id` int NULL DEFAULT NULL,
  `urutan` int NULL DEFAULT 0,
  `jam_layanan` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `created_by` int NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_layanan_perpustakaan_location_id`(`location_id`) USING BTREE,
  CONSTRAINT `fk_layanan_perpustakaan_location_id` FOREIGN KEY (`location_id`) REFERENCES `locations` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for library
-- ----------------------------
DROP TABLE IF EXISTS `library`;
CREATE TABLE `library`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NAME` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `URL` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `PORT` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `DATABASENAME` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `RECORDSYNTAX` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `FULLNAME` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `PROTOCOL` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `library_createby`(`CreateBy`) USING BTREE,
  INDEX `library_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for librarysearchcriteria
-- ----------------------------
DROP TABLE IF EXISTS `librarysearchcriteria`;
CREATE TABLE `librarysearchcriteria`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `LIBRARYID` int NOT NULL,
  `CRITERIANAME` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `librarysearchcriteria_library`(`LIBRARYID`) USING BTREE,
  INDEX `librarysearchcriteria_createby`(`CreateBy`) USING BTREE,
  INDEX `librarysearchcriteria_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_librarysearchcriteria_libraryid` FOREIGN KEY (`LIBRARYID`) REFERENCES `library` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for location_library
-- ----------------------------
DROP TABLE IF EXISTS `location_library`;
CREATE TABLE `location_library`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Address` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `location_library_createby`(`CreateBy`) USING BTREE,
  INDEX `location_library_updateby`(`UpdateBy`) USING BTREE,
  INDEX `location_library_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `location_library_createdate`(`CreateDate`) USING BTREE,
  INDEX `location_library_updatedate`(`UpdateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for location_library_default
-- ----------------------------
DROP TABLE IF EXISTS `location_library_default`;
CREATE TABLE `location_library_default`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Location_Library_id` int NULL DEFAULT NULL,
  `JenisAnggota_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTeminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `location_library_default_loc`(`Location_Library_id`) USING BTREE,
  INDEX `location_library_default_jenis_anggota`(`JenisAnggota_id`) USING BTREE,
  INDEX `location_library_default_createby`(`CreateBy`) USING BTREE,
  INDEX `location_library_default_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_location_library_default_jenisanggota_id` FOREIGN KEY (`JenisAnggota_id`) REFERENCES `jenis_anggota` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_location_library_default_location_library_id` FOREIGN KEY (`Location_Library_id`) REFERENCES `location_library` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for locations
-- ----------------------------
DROP TABLE IF EXISTS `locations`;
CREATE TABLE `locations`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Description` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ISPUSTELING` bit(1) NULL DEFAULT b'0',
  `UrlLogo` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `IsPrintBarcode` bit(1) NULL DEFAULT b'0',
  `IsGenerateVisitorNumber` bit(1) NULL DEFAULT b'0',
  `IsInformationSought` bit(1) NULL DEFAULT b'0',
  `IsVisitsDestination` bit(1) NULL DEFAULT b'0',
  `LocationLibrary_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `locations_createby`(`CreateBy`) USING BTREE,
  INDEX `locations_updateby`(`UpdateBy`) USING BTREE,
  INDEX `locations_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `locations_createdate`(`CreateDate`) USING BTREE,
  INDEX `locations_updatedate`(`UpdateDate`) USING BTREE,
  INDEX `locations_loclib_idx`(`LocationLibrary_id`) USING BTREE,
  CONSTRAINT `fk_locations_locationlibrary_id` FOREIGN KEY (`LocationLibrary_id`) REFERENCES `location_library` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 478 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for lockers
-- ----------------------------
DROP TABLE IF EXISTS `lockers`;
CREATE TABLE `lockers`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `No_pinjaman` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `no_member` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `no_identitas` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `jenis_jaminan` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `id_jamin_idt` int NULL DEFAULT NULL,
  `id_jamin_uang` int NULL DEFAULT NULL,
  `loker_id` int NULL DEFAULT NULL,
  `tanggal_pinjam` datetime NULL DEFAULT NULL,
  `tanggal_kembali` datetime NULL DEFAULT NULL,
  `id_pelanggaran_locker` int NULL DEFAULT NULL,
  `denda` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `fk_lockers_master_loker_idx`(`loker_id`) USING BTREE,
  INDEX `lockers_createby_idx`(`CreateBy`) USING BTREE,
  INDEX `lockers_jenisidentitas_idx`(`id_jamin_idt`) USING BTREE,
  INDEX `lockers_jenisjaminan`(`jenis_jaminan`) USING BTREE,
  INDEX `lockers_noidentitas`(`no_identitas`) USING BTREE,
  INDEX `lockers_nopinjama`(`No_pinjaman`) USING BTREE,
  INDEX `lockers_pelanggaran_idx`(`id_pelanggaran_locker`) USING BTREE,
  INDEX `lockers_tglkembali`(`tanggal_kembali`) USING BTREE,
  INDEX `lockers_tglpinjam`(`tanggal_pinjam`) USING BTREE,
  INDEX `lockers_uangjaminan_idx`(`id_jamin_uang`) USING BTREE,
  INDEX `lockers_updateby_idx`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_lockers_loker_id` FOREIGN KEY (`loker_id`) REFERENCES `master_loker` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for logsdownload
-- ----------------------------
DROP TABLE IF EXISTS `logsdownload`;
CREATE TABLE `logsdownload`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `User_id` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ip` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `catalogfilesID` int NULL DEFAULT NULL,
  `isLKD` tinyint(1) NULL DEFAULT 0,
  `waktu` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_logsDownload_1_idx`(`User_id`) USING BTREE,
  INDEX `fk_logsDownload_catalogfiles_idx`(`catalogfilesID`) USING BTREE,
  CONSTRAINT `fk_logsdownload_catalogfilesid` FOREIGN KEY (`catalogfilesID`) REFERENCES `catalogfiles` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_djkn
-- ----------------------------
DROP TABLE IF EXISTS `master_djkn`;
CREATE TABLE `master_djkn`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Option_id` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Option_Name` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Value` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `master_djkn_createby_idx`(`CreateBy`) USING BTREE,
  INDEX `master_djkn_updateby_idx`(`UpdateBy`) USING BTREE,
  INDEX `master_djkn_option`(`Option_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_edisi_serial
-- ----------------------------
DROP TABLE IF EXISTS `master_edisi_serial`;
CREATE TABLE `master_edisi_serial`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `tgl_edisi_serial` date NULL DEFAULT NULL,
  `no_edisi_serial` varchar(111) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Catalog_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` timestamp NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` timestamp NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique`(`no_edisi_serial`) USING BTREE,
  INDEX `edisiSerial_catalog`(`Catalog_id`) USING BTREE,
  CONSTRAINT `fk_master_edisi_serial_catalog_id` FOREIGN KEY (`Catalog_id`) REFERENCES `catalogs` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_fakultas
-- ----------------------------
DROP TABLE IF EXISTS `master_fakultas`;
CREATE TABLE `master_fakultas`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `Nama` varchar(255) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `master_fakultas_createby`(`CreateBy`) USING BTREE,
  INDEX `master_fakultas_updateby`(`UpdateBy`) USING BTREE,
  INDEX `master_fakultas_createdate`(`CreateDate`) USING BTREE,
  INDEX `master_fakultas_updatedate`(`UpdateDate`) USING BTREE,
  INDEX `master_fakultas_kii`(`KIILastUploadDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_jam_buka
-- ----------------------------
DROP TABLE IF EXISTS `master_jam_buka`;
CREATE TABLE `master_jam_buka`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `hari` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT '0',
  `jam_buka` time NULL DEFAULT '00:00:00',
  `jam_tutup` time NULL DEFAULT '00:00:00',
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_jenis_identitas
-- ----------------------------
DROP TABLE IF EXISTS `master_jenis_identitas`;
CREATE TABLE `master_jenis_identitas`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `Nama` varchar(50) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `IsNIK` bit(1) NULL DEFAULT b'0',
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `sort` int NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `active` int NOT NULL DEFAULT 1,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `master_jenis_identitas_createby`(`CreateBy`) USING BTREE,
  INDEX `master_jenis_identitas_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_jenjang_pendidikan
-- ----------------------------
DROP TABLE IF EXISTS `master_jenjang_pendidikan`;
CREATE TABLE `master_jenjang_pendidikan`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `jenjang_pendidikan` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` date NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `masjer_jenjang_pendidikan_create_by`(`CreateBy`) USING BTREE,
  INDEX `masjer_jenjang_pendidikan_create_date`(`CreateDate`) USING BTREE,
  INDEX `masjer_jenjang_pendidikan_update_by`(`UpdateBy`) USING BTREE,
  INDEX `masjer_jenjang_pendidikan_update_date`(`UpdateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_jurusan
-- ----------------------------
DROP TABLE IF EXISTS `master_jurusan`;
CREATE TABLE `master_jurusan`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_fakultas` int NULL DEFAULT NULL,
  `Nama` varchar(255) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `master_jurusan_fakultas`(`id_fakultas`) USING BTREE,
  INDEX `master_jurusan_createby`(`CreateBy`) USING BTREE,
  INDEX `master_jurusan_updateby`(`UpdateBy`) USING BTREE,
  INDEX `master_jurusan_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `master_jurusan_createdate`(`CreateDate`) USING BTREE,
  INDEX `master_jurusan_updatedate`(`UpdateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_kelas_besar
-- ----------------------------
DROP TABLE IF EXISTS `master_kelas_besar`;
CREATE TABLE `master_kelas_besar`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `kdKelas` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `namakelas` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `warna` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NOT NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `master_kelas_besar_createby`(`CreateBy`) USING BTREE,
  INDEX `master_kelas_besar_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_kependudukan
-- ----------------------------
DROP TABLE IF EXISTS `master_kependudukan`;
CREATE TABLE `master_kependudukan`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `nomorkk` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `nik` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `namalengkap` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `nama_ibu` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `al1` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `rt` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `rw` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `kodekec` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `kodekel` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `nama_kec` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `nama_kel` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `nama_kab` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `nama_prov` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `alamat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `lhrtempat` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `lhrtanggal` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ttl` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `umur` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `jk` int NULL DEFAULT NULL,
  `jenis` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `status` int NULL DEFAULT NULL,
  `sts` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL COMMENT 'Status Kawin',
  `hub` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `agama` int NULL DEFAULT NULL,
  `agm` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `pendidikan` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `pekerjaan` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `klain_fisik` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `aktalhr` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `aktakawin` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `aktacerai` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `nocacat` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `master_kependudukan_createby`(`CreateBy`) USING BTREE,
  INDEX `master_kependudukan_updateby`(`UpdateBy`) USING BTREE,
  INDEX `master_kependudukan_nik`(`nik`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_loker
-- ----------------------------
DROP TABLE IF EXISTS `master_loker`;
CREATE TABLE `master_loker`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `No` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `locations_id` int NULL DEFAULT NULL,
  `status` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `master_loker_createby_idx`(`CreateBy`) USING BTREE,
  INDEX `master_loker_location_idx`(`locations_id`) USING BTREE,
  INDEX `master_loker_updateby_idx`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_pekerjaan
-- ----------------------------
DROP TABLE IF EXISTS `master_pekerjaan`;
CREATE TABLE `master_pekerjaan`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `Pekerjaan` varchar(50) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `active` int NOT NULL DEFAULT 1,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `master_pekerjaan_createby`(`CreateBy`) USING BTREE,
  INDEX `master_pekerjaan_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_pelanggaran_locker
-- ----------------------------
DROP TABLE IF EXISTS `master_pelanggaran_locker`;
CREATE TABLE `master_pelanggaran_locker`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `jenis_pelanggaran` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `denda` decimal(10, 0) NULL DEFAULT NULL,
  `deskripsi` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `CreateBy` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_pendidikan
-- ----------------------------
DROP TABLE IF EXISTS `master_pendidikan`;
CREATE TABLE `master_pendidikan`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `Nama` varchar(50) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `master_pendidikan_createby`(`CreateBy`) USING BTREE,
  INDEX `master_pendidikan_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_program_studi
-- ----------------------------
DROP TABLE IF EXISTS `master_program_studi`;
CREATE TABLE `master_program_studi`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_jurusan` int NULL DEFAULT NULL,
  `Nama` varchar(255) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `master_program_studi_createby`(`CreateBy`) USING BTREE,
  INDEX `master_program_studi_updateby`(`UpdateBy`) USING BTREE,
  INDEX `master_program_studi_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `master_program_studi_jurusan_idx`(`id_jurusan`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_range_umur
-- ----------------------------
DROP TABLE IF EXISTS `master_range_umur`;
CREATE TABLE `master_range_umur`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `umur1` int NOT NULL,
  `umur2` int NOT NULL,
  `Keterangan` varchar(255) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `NoUrut` int NULL DEFAULT 99,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `master_range_umur_createby`(`CreateBy`) USING BTREE,
  INDEX `master_range_umur_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for master_status_perkawinan
-- ----------------------------
DROP TABLE IF EXISTS `master_status_perkawinan`;
CREATE TABLE `master_status_perkawinan`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `Nama` varchar(30) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `master_status_perkawinan_createby`(`CreateBy`) USING BTREE,
  INDEX `master_status_perkawinan_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for member_fields
-- ----------------------------
DROP TABLE IF EXISTS `member_fields`;
CREATE TABLE `member_fields`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `mandatory` bit(1) NULL DEFAULT b'0',
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `active` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `member_fields_mandatory`(`mandatory`) USING BTREE,
  INDEX `member_fields_createby`(`CreateBy`) USING BTREE,
  INDEX `member_fields_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for member_perpanjangan
-- ----------------------------
DROP TABLE IF EXISTS `member_perpanjangan`;
CREATE TABLE `member_perpanjangan`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Member_id` int NULL DEFAULT NULL,
  `Tanggal` datetime NOT NULL,
  `Biaya` decimal(10, 0) NULL DEFAULT 0,
  `IsLunas` bit(1) NULL DEFAULT b'0',
  `Keterangan` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `member_perpanjangan_member`(`Member_id`) USING BTREE,
  INDEX `member_perpanjangan_createby`(`CreateBy`) USING BTREE,
  INDEX `member_perpanjangan_updateby`(`UpdateBy`) USING BTREE,
  INDEX `member_perpanjangan_createdate`(`CreateDate`) USING BTREE,
  INDEX `member_perpanjangan_tanggal`(`Tanggal`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for memberguesses
-- ----------------------------
DROP TABLE IF EXISTS `memberguesses`;
CREATE TABLE `memberguesses`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NoAnggota` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Nama` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Status_id` int NULL DEFAULT NULL,
  `MasaBerlaku_id` int NULL DEFAULT NULL,
  `Profesi_id` int NULL DEFAULT NULL,
  `PendidikanTerakhir_id` int NULL DEFAULT NULL,
  `JenisKelamin_id` int NULL DEFAULT NULL,
  `Alamat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Deskripsi` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `LOCATIONLOANS_ID` int NULL DEFAULT NULL,
  `Location_Id` int NULL DEFAULT NULL,
  `TujuanKunjungan_Id` int NULL DEFAULT NULL,
  `Information` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `NoPengunjung` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `HP` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Email` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `memberguesses_locationloans`(`LOCATIONLOANS_ID`) USING BTREE,
  INDEX `memberguesses_location_id`(`Location_Id`) USING BTREE,
  INDEX `memberguesses_TujuanKunjungan_Id`(`TujuanKunjungan_Id`) USING BTREE,
  INDEX `Membergueeses_NoPengunjung`(`NoPengunjung`) USING BTREE,
  INDEX `memberguesses_status`(`Status_id`) USING BTREE,
  INDEX `memberguesses_pekerjaan`(`Profesi_id`) USING BTREE,
  INDEX `memberguesses_pendidikan`(`PendidikanTerakhir_id`) USING BTREE,
  INDEX `memberguesses_jeniskelamin`(`JenisKelamin_id`) USING BTREE,
  INDEX `memberguesses_masaberlaku`(`MasaBerlaku_id`) USING BTREE,
  INDEX `memberguesses_createby`(`CreateBy`) USING BTREE,
  INDEX `memberguesses_updateby`(`UpdateBy`) USING BTREE,
  INDEX `memberguesses_nama`(`Nama`) USING BTREE,
  INDEX `memberguesses_createdate`(`CreateDate`) USING BTREE,
  INDEX `memberguesses_noanggota`(`NoAnggota`) USING BTREE,
  CONSTRAINT `fk_memberguesses_jeniskelamin_id` FOREIGN KEY (`JenisKelamin_id`) REFERENCES `jenis_kelamin` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_memberguesses_location_id` FOREIGN KEY (`Location_Id`) REFERENCES `locations` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_memberguesses_locationloans_id` FOREIGN KEY (`LOCATIONLOANS_ID`) REFERENCES `location_library` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_memberguesses_pendidikanterakhir_id` FOREIGN KEY (`PendidikanTerakhir_id`) REFERENCES `master_pendidikan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_memberguesses_profesi_id` FOREIGN KEY (`Profesi_id`) REFERENCES `master_pekerjaan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_memberguesses_status_id` FOREIGN KEY (`Status_id`) REFERENCES `status_anggota` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_memberguesses_tujuankunjungan_id` FOREIGN KEY (`TujuanKunjungan_Id`) REFERENCES `tujuan_kunjungan` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 4463 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for memberloanauthorizecategory
-- ----------------------------
DROP TABLE IF EXISTS `memberloanauthorizecategory`;
CREATE TABLE `memberloanauthorizecategory`  (
  `DataID` bigint NOT NULL AUTO_INCREMENT,
  `Member_id` int NOT NULL,
  `CategoryLoan_id` int NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`DataID`) USING BTREE,
  INDEX `CategoryLoan_id`(`CategoryLoan_id`) USING BTREE,
  INDEX `Member_id`(`Member_id`) USING BTREE,
  INDEX `memberloanauthorizecategory_createby`(`CreateBy`) USING BTREE,
  INDEX `memberloanauthorizecategory_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_memberloanauthorizecategory_categoryloan_id` FOREIGN KEY (`CategoryLoan_id`) REFERENCES `collectioncategorys` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 6259 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for memberloanauthorizelocation
-- ----------------------------
DROP TABLE IF EXISTS `memberloanauthorizelocation`;
CREATE TABLE `memberloanauthorizelocation`  (
  `DataID` bigint NOT NULL AUTO_INCREMENT,
  `Member_id` int NOT NULL,
  `LocationLoan_id` int NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`DataID`) USING BTREE,
  INDEX `memberloanauthorizelocation_createby`(`CreateBy`) USING BTREE,
  INDEX `memberloanauthorizelocation_updateby`(`UpdateBy`) USING BTREE,
  INDEX `memberloanauthorizelocation_loc_idx`(`LocationLoan_id`) USING BTREE,
  INDEX `memberloanauthorizelocation_member_idx`(`Member_id`) USING BTREE,
  CONSTRAINT `fk_memberloanauthorizelocation_locationloan_id` FOREIGN KEY (`LocationLoan_id`) REFERENCES `location_library` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 4501 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for memberrules
-- ----------------------------
DROP TABLE IF EXISTS `memberrules`;
CREATE TABLE `memberrules`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NameCategory` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Contents` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `isPublish` bit(1) NULL DEFAULT b'1',
  `SortNum` int NULL DEFAULT 0,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `memberrules_createby`(`CreateBy`) USING BTREE,
  INDEX `memberrules_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for members
-- ----------------------------
DROP TABLE IF EXISTS `members`;
CREATE TABLE `members`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `MemberNo` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Fullname` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `PlaceOfBirth` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `DateOfBirth` datetime NULL DEFAULT NULL,
  `Address` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `AddressNow` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Phone` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `InstitutionName` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `InstitutionAddress` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `InstitutionPhone` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `IdentityType_id` int NULL DEFAULT NULL,
  `IdentityNo` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `EducationLevel_id` int NULL DEFAULT NULL,
  `Sex_id` int NULL DEFAULT NULL,
  `MaritalStatus_id` int NULL DEFAULT NULL,
  `Job_id` int NULL DEFAULT NULL,
  `RegisterDate` datetime NULL DEFAULT NULL,
  `EndDate` datetime NULL DEFAULT NULL,
  `MotherMaidenName` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Email` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `JenisPermohonan_id` int NULL DEFAULT NULL,
  `JenisAnggota_id` int NULL DEFAULT NULL,
  `StatusAnggota_id` int NULL DEFAULT NULL,
  `LoanReturnLateCount` int NULL DEFAULT 0,
  `Branch_id` int NULL DEFAULT NULL,
  `PhotoUrl` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `NoHp` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `NamaDarurat` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `TelpDarurat` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `AlamatDarurat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `StatusHubunganDarurat` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `City` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Province` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CityNow` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ProvinceNow` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Kecamatan` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Kelurahan` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `RT` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `RW` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KecamatanNow` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KelurahanNow` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `RTNow` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `RWNow` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Kelas_id` int NULL DEFAULT NULL,
  `TahunAjaran` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Agama_id` int NULL DEFAULT NULL,
  `Fakultas_id` int NULL DEFAULT NULL,
  `Jurusan_id` int NULL DEFAULT NULL,
  `ProgramStudi_id` int NULL DEFAULT NULL,
  `JenjangPendidikan_id` int NULL DEFAULT NULL,
  `UnitKerja_id` int NULL DEFAULT NULL,
  `KeteranganLain` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `IsLunasBiayaPendaftaran` bit(1) NULL DEFAULT b'0',
  `BiayaPendaftaran` decimal(10, 0) NULL DEFAULT 0,
  `TanggalBebasPustaka` datetime NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `IsKeranjang` int NOT NULL DEFAULT 0,
  `active` int NULL DEFAULT 1,
  `IsOnlineActive` int NULL DEFAULT 0,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `Branch_id`(`Branch_id`) USING BTREE,
  INDEX `MemberNo`(`MemberNo`) USING BTREE,
  INDEX `member_job`(`Job_id`) USING BTREE,
  INDEX `member_sex`(`Sex_id`) USING BTREE,
  INDEX `member_agama`(`Agama_id`) USING BTREE,
  INDEX `member_unit_kerja`(`UnitKerja_id`) USING BTREE,
  INDEX `members_status_perkawinan`(`MaritalStatus_id`) USING BTREE,
  INDEX `members_jenispermohonan`(`JenisPermohonan_id`) USING BTREE,
  INDEX `members_statusanggota`(`StatusAnggota_id`) USING BTREE,
  INDEX `members_education`(`EducationLevel_id`) USING BTREE,
  INDEX `members_jenis_anggota`(`JenisAnggota_id`) USING BTREE,
  INDEX `members_identitytype`(`IdentityType_id`) USING BTREE,
  INDEX `members_kelassiswa`(`Kelas_id`) USING BTREE,
  INDEX `members_fakultas`(`Fakultas_id`) USING BTREE,
  INDEX `members_jurusan`(`Jurusan_id`) USING BTREE,
  INDEX `members_createby`(`CreateBy`) USING BTREE,
  INDEX `members_updateby`(`UpdateBy`) USING BTREE,
  INDEX `members_dateofbirth`(`DateOfBirth`) USING BTREE,
  INDEX `members_createdate`(`CreateDate`) USING BTREE,
  INDEX `members_updatedate`(`UpdateDate`) USING BTREE,
  INDEX `members_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `members_registerdate`(`RegisterDate`) USING BTREE,
  INDEX `members_programstudi_idx`(`ProgramStudi_id`) USING BTREE,
  INDEX `members_jenjang_pendidikan`(`JenjangPendidikan_id`) USING BTREE,
  CONSTRAINT `fk_members_agama_id` FOREIGN KEY (`Agama_id`) REFERENCES `agama` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_members_educationlevel_id` FOREIGN KEY (`EducationLevel_id`) REFERENCES `master_pendidikan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_members_fakultas_id` FOREIGN KEY (`Fakultas_id`) REFERENCES `master_fakultas` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_members_jenisanggota_id` FOREIGN KEY (`JenisAnggota_id`) REFERENCES `jenis_anggota` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_members_jenispermohonan_id` FOREIGN KEY (`JenisPermohonan_id`) REFERENCES `jenis_permohonan` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_members_job_id` FOREIGN KEY (`Job_id`) REFERENCES `master_pekerjaan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_members_jurusan_id` FOREIGN KEY (`Jurusan_id`) REFERENCES `master_jurusan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_members_maritalstatus_id` FOREIGN KEY (`MaritalStatus_id`) REFERENCES `master_status_perkawinan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_members_programstudi_id` FOREIGN KEY (`ProgramStudi_id`) REFERENCES `master_program_studi` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_members_sex_id` FOREIGN KEY (`Sex_id`) REFERENCES `jenis_kelamin` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_members_statusanggota_id` FOREIGN KEY (`StatusAnggota_id`) REFERENCES `status_anggota` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_members_unitkerja_id` FOREIGN KEY (`UnitKerja_id`) REFERENCES `departments` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for members_form
-- ----------------------------
DROP TABLE IF EXISTS `members_form`;
CREATE TABLE `members_form`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Member_Field_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Jenis_Perpustakaan_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `members_form_field`(`Member_Field_id`) USING BTREE,
  INDEX `members_form_perpus`(`Jenis_Perpustakaan_id`) USING BTREE,
  INDEX `members_form_createby`(`CreateBy`) USING BTREE,
  INDEX `members_form_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 953 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for members_form_list
-- ----------------------------
DROP TABLE IF EXISTS `members_form_list`;
CREATE TABLE `members_form_list`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Member_Field_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Jenis_Perpustakaan_id` int NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `members_form_list_field`(`Member_Field_id`) USING BTREE,
  INDEX `members_form_list_perpus`(`Jenis_Perpustakaan_id`) USING BTREE,
  INDEX `members_form_list_createby`(`CreateBy`) USING BTREE,
  INDEX `members_form_list_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 195 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for members_info_form
-- ----------------------------
DROP TABLE IF EXISTS `members_info_form`;
CREATE TABLE `members_info_form`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Member_Field_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Jenis_Perpustakaan_id` int NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `members_info_form_field`(`Member_Field_id`) USING BTREE,
  INDEX `members_info_form_perpus`(`Jenis_Perpustakaan_id`) USING BTREE,
  INDEX `members_info_form_createby`(`CreateBy`) USING BTREE,
  INDEX `members_info_form_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 107 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for members_loan_form
-- ----------------------------
DROP TABLE IF EXISTS `members_loan_form`;
CREATE TABLE `members_loan_form`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Member_Field_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Jenis_Perpustakaan_id` int NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `members_loan_form_field`(`Member_Field_id`) USING BTREE,
  INDEX `members_loan_form_perpus`(`Jenis_Perpustakaan_id`) USING BTREE,
  INDEX `members_loan_form_createby`(`CreateBy`) USING BTREE,
  INDEX `members_loan_form_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 94 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for members_loanreturn_form
-- ----------------------------
DROP TABLE IF EXISTS `members_loanreturn_form`;
CREATE TABLE `members_loanreturn_form`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Member_Field_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Jenis_Perpustakaan_id` int NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `members_loanreturn_form_field`(`Member_Field_id`) USING BTREE,
  INDEX `members_loanreturn_form_perpus`(`Jenis_Perpustakaan_id`) USING BTREE,
  INDEX `members_loanreturn_form_createby`(`CreateBy`) USING BTREE,
  INDEX `members_loanreturn_form_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 70 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for members_online_form
-- ----------------------------
DROP TABLE IF EXISTS `members_online_form`;
CREATE TABLE `members_online_form`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Member_Field_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Jenis_Perpustakaan_id` int NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `members_online_form_field`(`Member_Field_id`) USING BTREE,
  INDEX `members_online_form_perpus`(`Jenis_Perpustakaan_id`) USING BTREE,
  INDEX `members_online_form_createby`(`CreateBy`) USING BTREE,
  INDEX `members_online_form_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 520 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for members_online_form_edit
-- ----------------------------
DROP TABLE IF EXISTS `members_online_form_edit`;
CREATE TABLE `members_online_form_edit`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Member_Field_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Jenis_Perpustakaan_id` int NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `members_online_form_edit_field`(`Member_Field_id`) USING BTREE,
  INDEX `members_online_form_edit_perpus`(`Jenis_Perpustakaan_id`) USING BTREE,
  INDEX `members_online_form_edit_createby`(`CreateBy`) USING BTREE,
  INDEX `members_online_form_edit_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 75 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for membersonline
-- ----------------------------
DROP TABLE IF EXISTS `membersonline`;
CREATE TABLE `membersonline`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NoAnggota` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `NickName` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Password` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Email` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `BranchId` int NULL DEFAULT NULL,
  `LocationLoanId` int NULL DEFAULT NULL,
  `Status` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Activation_Code` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `auth_key` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `BranchId`(`BranchId`) USING BTREE,
  INDEX `LocationLoanId`(`LocationLoanId`) USING BTREE,
  INDEX `NoAnggota`(`NoAnggota`) USING BTREE,
  INDEX `membersonline_createby`(`CreateBy`) USING BTREE,
  INDEX `membersonline_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_membersonline_locationloanid` FOREIGN KEY (`LocationLoanId`) REFERENCES `location_library` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1553 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for menu
-- ----------------------------
DROP TABLE IF EXISTS `menu`;
CREATE TABLE `menu`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `parent` int NULL DEFAULT NULL,
  `route` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `order` int NULL DEFAULT NULL,
  `data` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `parent`(`parent`) USING BTREE,
  INDEX `menu_createby`(`CreateBy`) USING BTREE,
  INDEX `menu_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 231 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for migration
-- ----------------------------
DROP TABLE IF EXISTS `migration`;
CREATE TABLE `migration`  (
  `version` varchar(180) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `apply_time` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`version`) USING BTREE,
  INDEX `migration_createby`(`CreateBy`) USING BTREE,
  INDEX `migration_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for migrations
-- ----------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `version` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `class` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `group` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `namespace` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `time` int NOT NULL,
  `batch` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for opaclogs
-- ----------------------------
DROP TABLE IF EXISTS `opaclogs`;
CREATE TABLE `opaclogs`  (
  `ID` bigint NOT NULL AUTO_INCREMENT,
  `waktu` datetime NOT NULL,
  `User_id` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ip` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `jenis_pencarian` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `keyword` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `jenis_bahan` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `url` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `waktu`(`waktu`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for partners
-- ----------------------------
DROP TABLE IF EXISTS `partners`;
CREATE TABLE `partners`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Address` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Phone` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Fax` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Province` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `City` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `KIILastUploadDate` datetime NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `Partners_Name`(`Name`) USING BTREE,
  INDEX `partners_createby`(`CreateBy`) USING BTREE,
  INDEX `partners_updateby`(`UpdateBy`) USING BTREE,
  INDEX `partners_kii`(`KIILastUploadDate`) USING BTREE,
  INDEX `partners_createdate`(`CreateDate`) USING BTREE,
  INDEX `partners_updatedate`(`UpdateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1534 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for pelanggaran
-- ----------------------------
DROP TABLE IF EXISTS `pelanggaran`;
CREATE TABLE `pelanggaran`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `CollectionLoan_id` bigint NULL DEFAULT NULL,
  `CollectionLoanItem_id` int NULL DEFAULT NULL,
  `JenisPelanggaran_id` int NULL DEFAULT NULL,
  `JenisDenda_id` int NULL DEFAULT NULL,
  `JumlahDenda` decimal(10, 0) NULL DEFAULT 0,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `JumlahSuspend` int NULL DEFAULT 0,
  `Paid` bit(1) NULL DEFAULT b'0',
  `Member_id` int NULL DEFAULT NULL,
  `Collection_id` int UNSIGNED NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `Pelanggaran_JumlahDenda`(`JumlahDenda`) USING BTREE,
  INDEX `Pelanggaran_JenisPelanggaran`(`JenisPelanggaran_id`) USING BTREE,
  INDEX `Pelanggaran_JenisDenda`(`JenisDenda_id`) USING BTREE,
  INDEX `pelanggaran_createby`(`CreateBy`) USING BTREE,
  INDEX `pelanggaran_updateby`(`UpdateBy`) USING BTREE,
  INDEX `pelanggaran_member`(`Member_id`) USING BTREE,
  INDEX `pelanggaran_collection`(`Collection_id`) USING BTREE,
  INDEX `pelanggaran_cli`(`CollectionLoanItem_id`) USING BTREE,
  INDEX `pelanggaran_collectionloan`(`CollectionLoan_id`) USING BTREE,
  CONSTRAINT `fk_pelanggaran_collection_id` FOREIGN KEY (`Collection_id`) REFERENCES `collections` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_pelanggaran_collectionloan_id` FOREIGN KEY (`CollectionLoan_id`) REFERENCES `collectionloans` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_pelanggaran_collectionloanitem_id` FOREIGN KEY (`CollectionLoanItem_id`) REFERENCES `collectionloanitems` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_pelanggaran_jenisdenda_id` FOREIGN KEY (`JenisDenda_id`) REFERENCES `jenis_denda` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_pelanggaran_jenispelanggaran_id` FOREIGN KEY (`JenisPelanggaran_id`) REFERENCES `jenis_pelanggaran` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_pelanggaran_member_id` FOREIGN KEY (`Member_id`) REFERENCES `members` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1213 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for pengiriman
-- ----------------------------
DROP TABLE IF EXISTS `pengiriman`;
CREATE TABLE `pengiriman`  (
  `ID` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `TanggalKirim` date NOT NULL,
  `Collection_ID` int UNSIGNED NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `TanggalKirim`(`TanggalKirim`) USING BTREE,
  INDEX `pengiriman_collection`(`Collection_ID`) USING BTREE,
  INDEX `pengiriman_createby`(`CreateBy`) USING BTREE,
  INDEX `pengiriman_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_pengiriman_collection_id` FOREIGN KEY (`Collection_ID`) REFERENCES `collections` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for peraturan_peminjaman_hari
-- ----------------------------
DROP TABLE IF EXISTS `peraturan_peminjaman_hari`;
CREATE TABLE `peraturan_peminjaman_hari`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `DayIndex` int NULL DEFAULT 0,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `MaxPinjamKoleksi` int NULL DEFAULT 0,
  `MaxLoanDays` int NULL DEFAULT 0,
  `DendaType` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT 'Konstan',
  `DendaTenorJumlah` int NULL DEFAULT NULL,
  `DendaTenorSatuan` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT 'Hari',
  `DendaPerTenor` decimal(10, 0) NULL DEFAULT NULL,
  `DendaTenorMultiply` int NULL DEFAULT NULL,
  `SuspendMember` bit(1) NULL DEFAULT b'0',
  `WarningLoanDueDay` int NULL DEFAULT 0,
  `SuspendType` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT 'Konstan',
  `SuspendTenorJumlah` int NULL DEFAULT NULL,
  `SuspendTenorSatuan` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT 'Hari',
  `DaySuspend` int NULL DEFAULT 0,
  `SuspendTenorMultiply` int NULL DEFAULT 1,
  `DayPerpanjang` int NULL DEFAULT 0,
  `CountPerpanjang` int NULL DEFAULT 0,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `pp_hari_createby`(`CreateBy`) USING BTREE,
  INDEX `pp_hari_updateby`(`UpdateBy`) USING BTREE,
  INDEX `pp_hari_createdate`(`CreateDate`) USING BTREE,
  INDEX `pp_hari_updatedate`(`UpdateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for peraturan_peminjaman_tanggal
-- ----------------------------
DROP TABLE IF EXISTS `peraturan_peminjaman_tanggal`;
CREATE TABLE `peraturan_peminjaman_tanggal`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TanggalAwal` datetime NULL DEFAULT NULL,
  `TanggalAkhir` datetime NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `MaxPinjamKoleksi` int NULL DEFAULT 0,
  `MaxLoanDays` int NULL DEFAULT 0,
  `DendaType` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT 'Konstan',
  `DendaTenorJumlah` int NULL DEFAULT NULL,
  `DendaTenorSatuan` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT 'Hari',
  `DendaPerTenor` decimal(10, 0) NULL DEFAULT NULL,
  `DendaTenorMultiply` int NULL DEFAULT NULL,
  `SuspendMember` bit(1) NULL DEFAULT b'0',
  `WarningLoanDueDay` int NULL DEFAULT 0,
  `SuspendType` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT 'Konstan',
  `SuspendTenorJumlah` int NULL DEFAULT NULL,
  `SuspendTenorSatuan` varchar(45) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT 'Hari',
  `DaySuspend` int NULL DEFAULT 0,
  `SuspendTenorMultiply` int NULL DEFAULT 1,
  `DayPerpanjang` int NULL DEFAULT 0,
  `CountPerpanjang` int NULL DEFAULT 0,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `pp_tanggal_createby`(`CreateBy`) USING BTREE,
  INDEX `pp_tanggal_updateby`(`UpdateBy`) USING BTREE,
  INDEX `pp_tanggal_createdate`(`CreateDate`) USING BTREE,
  INDEX `pp_tanggal_updatedate`(`UpdateDate`) USING BTREE,
  INDEX `pp_tanggalawal`(`TanggalAwal`) USING BTREE,
  INDEX `pp_tanggalakhir`(`TanggalAkhir`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for perpus_keliling_dokumentasi
-- ----------------------------
DROP TABLE IF EXISTS `perpus_keliling_dokumentasi`;
CREATE TABLE `perpus_keliling_dokumentasi`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `jadwal_id` int UNSIGNED NOT NULL,
  `file` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `created_by` int UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `jadwal_id`(`jadwal_id`) USING BTREE,
  CONSTRAINT `perpus_keliling_dokumentasi_jadwal_id_foreign` FOREIGN KEY (`jadwal_id`) REFERENCES `perpus_keliling_jadwal` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for perpus_keliling_jadwal
-- ----------------------------
DROP TABLE IF EXISTS `perpus_keliling_jadwal`;
CREATE TABLE `perpus_keliling_jadwal`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `slug` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `unit_id` int UNSIGNED NOT NULL,
  `lokasi_id` int UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `keterangan` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `status` enum('aktif','dibatalkan') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT 'aktif',
  `alasan_batal` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `dibatalkan_by` int UNSIGNED NULL DEFAULT NULL,
  `dibatalkan_at` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `created_by` int UNSIGNED NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `updated_by` int UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `slug`(`slug`) USING BTREE,
  INDEX `tanggal_status`(`tanggal`, `status`) USING BTREE,
  INDEX `unit_id_tanggal`(`unit_id`, `tanggal`) USING BTREE,
  INDEX `lokasi_id`(`lokasi_id`) USING BTREE,
  CONSTRAINT `perpus_keliling_jadwal_lokasi_id_foreign` FOREIGN KEY (`lokasi_id`) REFERENCES `perpus_keliling_lokasi` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `perpus_keliling_jadwal_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `perpus_keliling_unit` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for perpus_keliling_jadwal_petugas
-- ----------------------------
DROP TABLE IF EXISTS `perpus_keliling_jadwal_petugas`;
CREATE TABLE `perpus_keliling_jadwal_petugas`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `jadwal_id` int UNSIGNED NOT NULL,
  `petugas_id` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `jadwal_id_petugas_id`(`jadwal_id`, `petugas_id`) USING BTREE,
  INDEX `petugas_id`(`petugas_id`) USING BTREE,
  CONSTRAINT `perpus_keliling_jadwal_petugas_jadwal_id_foreign` FOREIGN KEY (`jadwal_id`) REFERENCES `perpus_keliling_jadwal` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `perpus_keliling_jadwal_petugas_petugas_id_foreign` FOREIGN KEY (`petugas_id`) REFERENCES `perpus_keliling_petugas` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for perpus_keliling_lokasi
-- ----------------------------
DROP TABLE IF EXISTS `perpus_keliling_lokasi`;
CREATE TABLE `perpus_keliling_lokasi`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama_lokasi` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `alamat` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `latitude` decimal(10, 7) NOT NULL,
  `longitude` decimal(10, 7) NOT NULL,
  `keterangan` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `status` enum('aktif','nonaktif') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT 'aktif',
  `created_at` datetime NULL DEFAULT NULL,
  `created_by` int UNSIGNED NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `updated_by` int UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for perpus_keliling_petugas
-- ----------------------------
DROP TABLE IF EXISTS `perpus_keliling_petugas`;
CREATE TABLE `perpus_keliling_petugas`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `tampilkan_email` tinyint(1) NOT NULL DEFAULT 0,
  `tampilkan_hp` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('aktif','nonaktif') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT 'aktif',
  `created_at` datetime NULL DEFAULT NULL,
  `created_by` int UNSIGNED NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `updated_by` int UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id`) USING BTREE,
  INDEX `status`(`status`) USING BTREE,
  CONSTRAINT `fk_perpus_keliling_petugas_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for perpus_keliling_unit
-- ----------------------------
DROP TABLE IF EXISTS `perpus_keliling_unit`;
CREATE TABLE `perpus_keliling_unit`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama_unit` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `nomor_kendaraan` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `deskripsi` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `status` enum('aktif','nonaktif') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT 'aktif',
  `created_at` datetime NULL DEFAULT NULL,
  `created_by` int UNSIGNED NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `updated_by` int UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `nomor_kendaraan`(`nomor_kendaraan`) USING BTREE,
  INDEX `status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for perpus_keliling_unit_foto
-- ----------------------------
DROP TABLE IF EXISTS `perpus_keliling_unit_foto`;
CREATE TABLE `perpus_keliling_unit_foto`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `unit_id` int UNSIGNED NOT NULL,
  `file` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `urutan` smallint UNSIGNED NOT NULL DEFAULT 0,
  `is_utama` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NULL DEFAULT NULL,
  `created_by` int UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `unit_id_urutan`(`unit_id`, `urutan`) USING BTREE,
  CONSTRAINT `perpus_keliling_unit_foto_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `perpus_keliling_unit` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for phones
-- ----------------------------
DROP TABLE IF EXISTS `phones`;
CREATE TABLE `phones`  (
  `ID` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `UpdatedInDB` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `InsertIntoDB` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `TimeOut` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Send` enum('yes','no') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT 'no',
  `Receive` enum('yes','no') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT 'no',
  `IMEI` varchar(35) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Client` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Battery` int NOT NULL DEFAULT -1,
  `Signal` int NOT NULL DEFAULT -1,
  `Sent` int NOT NULL DEFAULT 0,
  `Received` int NOT NULL DEFAULT 0,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`IMEI`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for profil_perpustakaan
-- ----------------------------
DROP TABLE IF EXISTS `profil_perpustakaan`;
CREATE TABLE `profil_perpustakaan`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `deskripsi` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `created_by` int NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for propinsi
-- ----------------------------
DROP TABLE IF EXISTS `propinsi`;
CREATE TABLE `propinsi`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NamaPropinsi` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `propinsi_nama`(`NamaPropinsi`) USING BTREE,
  INDEX `propinsi_createby`(`CreateBy`) USING BTREE,
  INDEX `propinsi_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for publishers
-- ----------------------------
DROP TABLE IF EXISTS `publishers`;
CREATE TABLE `publishers`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `publishers_createby`(`CreateBy`) USING BTREE,
  INDEX `publishers_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for readinlocation
-- ----------------------------
DROP TABLE IF EXISTS `readinlocation`;
CREATE TABLE `readinlocation`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `MemberNo` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `Nama` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `Profesi` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `Pendidikan` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `JenisKelamin` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `Alamat` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `TypeIdCard` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `NoIdCard` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `NoBarcode` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `Title` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Author` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `Publisher` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ControlNumber` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `LocationId` int NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `readinlocation_location`(`LocationId`) USING BTREE,
  INDEX `readinlocation_createby`(`CreateBy`) USING BTREE,
  INDEX `readinlocation_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_readinlocation_locationid` FOREIGN KEY (`LocationId`) REFERENCES `locations` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for refferenceitems
-- ----------------------------
DROP TABLE IF EXISTS `refferenceitems`;
CREATE TABLE `refferenceitems`  (
  `RefferenceItemsID` int NOT NULL AUTO_INCREMENT,
  `Refference_id` int NOT NULL,
  `Code` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`RefferenceItemsID`) USING BTREE,
  INDEX `Refference_id`(`Refference_id`) USING BTREE,
  INDEX `refferenceitems_code`(`Code`) USING BTREE,
  INDEX `refferenceitems_createby`(`CreateBy`) USING BTREE,
  INDEX `refferenceitems_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_refferenceitems_refference_id` FOREIGN KEY (`Refference_id`) REFERENCES `refferences` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1421 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for refferences
-- ----------------------------
DROP TABLE IF EXISTS `refferences`;
CREATE TABLE `refferences`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Format_id` int NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `refferences_format`(`Format_id`) USING BTREE,
  INDEX `refferences_createby`(`CreateBy`) USING BTREE,
  INDEX `refferences_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_refferences_format_id` FOREIGN KEY (`Format_id`) REFERENCES `formats` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 151 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for requestcatalog
-- ----------------------------
DROP TABLE IF EXISTS `requestcatalog`;
CREATE TABLE `requestcatalog`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Type` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Title` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Subject` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Author` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `PublishLocation` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `PublishYear` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Publisher` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Comments` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `MemberID` int NULL DEFAULT NULL,
  `CallNumber` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ControlNumber` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `DateRequest` datetime NULL DEFAULT NULL,
  `Status` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `WorksheetID` int NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `requestcatalog_createby`(`CreateBy`) USING BTREE,
  INDEX `requestcatalog_updateby`(`UpdateBy`) USING BTREE,
  INDEX `requestcatalog_daterequest`(`DateRequest`) USING BTREE,
  INDEX `requestcatalog_member_idx`(`MemberID`) USING BTREE,
  INDEX `requestcatalog_Title`(`Title`) USING BTREE,
  INDEX `requestcatalog_PublishLocation`(`PublishLocation`) USING BTREE,
  INDEX `requestcatalog_PublishYear`(`PublishYear`) USING BTREE,
  INDEX `requestcatalog_Publisher`(`Publisher`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 122 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for rfid_temp
-- ----------------------------
DROP TABLE IF EXISTS `rfid_temp`;
CREATE TABLE `rfid_temp`  (
  `rfid_no` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ip` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `status_alarm` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL COMMENT 'diset null jika dari service rfid lalu jika dari website.',
  `serial_number` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `item_type` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  INDEX `rfid_temp_createby`(`CreateBy`) USING BTREE,
  INDEX `rfid_temp_updateby`(`UpdateBy`) USING BTREE,
  INDEX `rfid_temp_ip`(`ip`) USING BTREE,
  INDEX `rfid_temp_rfidno`(`rfid_no`) USING BTREE,
  INDEX `rfid_temp_statusalarm`(`status_alarm`) USING BTREE,
  INDEX `rfid_temp_serialnumber`(`serial_number`) USING BTREE,
  INDEX `rfid_temp_itemtype`(`item_type`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for serial_articlefiles
-- ----------------------------
DROP TABLE IF EXISTS `serial_articlefiles`;
CREATE TABLE `serial_articlefiles`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Articles_id` int NOT NULL,
  `FileURL` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `FileFlash` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `sizeFile` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `IsPublish` tinyint NULL DEFAULT 1,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `IsFromMember` bit(1) NULL DEFAULT b'0',
  `Member_id` int NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `Articles_id`(`Articles_id`) USING BTREE,
  CONSTRAINT `fk_serial_articlefiles_articles_id` FOREIGN KEY (`Articles_id`) REFERENCES `serial_articles` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for serial_articles
-- ----------------------------
DROP TABLE IF EXISTS `serial_articles`;
CREATE TABLE `serial_articles`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `Article_type` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Title` varchar(700) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Content` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `Creator` varchar(700) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Contributor` varchar(700) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `StartPage` int NULL DEFAULT NULL,
  `Pages` int NULL DEFAULT NULL,
  `Subject` varchar(700) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `DDC` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Call_Number` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `EDISISERIAL` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `TANGGAL_TERBIT_EDISI_SERIAL` date NULL DEFAULT NULL,
  `Catalog_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ISOPAC` bit(1) NULL DEFAULT b'0',
  `Abstract` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_title`(`Title`) USING BTREE,
  INDEX `articles_catalog`(`Catalog_id`) USING BTREE,
  INDEX `articles_createby`(`CreateBy`) USING BTREE,
  INDEX `articles_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_serial_articles_catalog_id` FOREIGN KEY (`Catalog_id`) REFERENCES `catalogs` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for serial_articles_repeatable
-- ----------------------------
DROP TABLE IF EXISTS `serial_articles_repeatable`;
CREATE TABLE `serial_articles_repeatable`  (
  `ID` bigint NOT NULL AUTO_INCREMENT,
  `serial_article_ID` int NOT NULL,
  `article_field` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `value` varchar(111) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `SERIAL_ARTICLE_ID`(`serial_article_ID`) USING BTREE,
  INDEX `CREATE_USER`(`CreateBy`) USING BTREE,
  INDEX `UPDATE_USER`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_serial_articles_repeatable_serial_article_id` FOREIGN KEY (`serial_article_ID`) REFERENCES `serial_articles` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for settingcatalogdetail
-- ----------------------------
DROP TABLE IF EXISTS `settingcatalogdetail`;
CREATE TABLE `settingcatalogdetail`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Field_id` int NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `settingcatalogdetail_Field`(`Field_id`) USING BTREE,
  INDEX `settingcatalogdetail_createby`(`CreateBy`) USING BTREE,
  INDEX `settingcatalogdetail_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_settingcatalogdetail_field_id` FOREIGN KEY (`Field_id`) REFERENCES `fields` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 256 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for settingparameters
-- ----------------------------
DROP TABLE IF EXISTS `settingparameters`;
CREATE TABLE `settingparameters`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Value` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `settingparameters_name`(`Name`) USING BTREE,
  INDEX `settingparameters_createby`(`CreateBy`) USING BTREE,
  INDEX `settingparameters_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 145 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for settings
-- ----------------------------
DROP TABLE IF EXISTS `settings`;
CREATE TABLE `settings`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `class` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `key` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `value` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `type` varchar(31) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT 'string',
  `context` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `category` enum('App','Email','Template') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT 'App',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for smslogs
-- ----------------------------
DROP TABLE IF EXISTS `smslogs`;
CREATE TABLE `smslogs`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `recieverID` int NULL DEFAULT NULL,
  `phoneNumber` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Text` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `recieverID_IDX`(`recieverID`) USING BTREE,
  INDEX `phoneNumber_IDX`(`phoneNumber`) USING BTREE,
  INDEX `updateby`(`CreateBy`) USING BTREE,
  INDEX `createby`(`UpdateBy`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for status_anggota
-- ----------------------------
DROP TABLE IF EXISTS `status_anggota`;
CREATE TABLE `status_anggota`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `Nama` varchar(30) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `status_anggota_createby`(`CreateBy`) USING BTREE,
  INDEX `status_anggota_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = latin1 COLLATE = latin1_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for stockopname
-- ----------------------------
DROP TABLE IF EXISTS `stockopname`;
CREATE TABLE `stockopname`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ProjectName` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `TglMulai` datetime NULL DEFAULT NULL,
  `Tahun` int NOT NULL,
  `Koordinator` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Keterangan` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `stockopname_createby`(`CreateBy`) USING BTREE,
  INDEX `stockopname_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for stockopnamedetail
-- ----------------------------
DROP TABLE IF EXISTS `stockopnamedetail`;
CREATE TABLE `stockopnamedetail`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `StockOpnameID` int NOT NULL,
  `CollectionID` int UNSIGNED NOT NULL,
  `PrevLocationID` int NULL DEFAULT NULL,
  `CurrentLocationID` int NULL DEFAULT NULL,
  `PrevStatusID` int NULL DEFAULT NULL,
  `CurrentStatusID` int NULL DEFAULT NULL,
  `PrevCollectionRuleID` int NULL DEFAULT NULL,
  `CurrentCollectionRuleID` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `stockopnamedetail_stockopname`(`StockOpnameID`) USING BTREE,
  INDEX `stockopnamedetail_collection`(`CollectionID`) USING BTREE,
  INDEX `stockopnamedetail_location1`(`PrevLocationID`) USING BTREE,
  INDEX `stockopnamedetail_location2`(`CurrentLocationID`) USING BTREE,
  INDEX `stockopnamedetail_collectionrule1`(`PrevCollectionRuleID`) USING BTREE,
  INDEX `stockopnamedetail_collectionrule2`(`CurrentCollectionRuleID`) USING BTREE,
  INDEX `stockopnamedetail_colstatus1`(`PrevStatusID`) USING BTREE,
  INDEX `stockopnamedetail_colstatus2`(`CurrentStatusID`) USING BTREE,
  INDEX `stockopnamedetail_createby`(`CreateBy`) USING BTREE,
  INDEX `stockopnamedetail_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_stockopnamedetail_collectionid` FOREIGN KEY (`CollectionID`) REFERENCES `collections` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_stockopnamedetail_currentcollectionruleid` FOREIGN KEY (`CurrentCollectionRuleID`) REFERENCES `collectionrules` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_stockopnamedetail_currentlocationid` FOREIGN KEY (`CurrentLocationID`) REFERENCES `locations` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_stockopnamedetail_currentstatusid` FOREIGN KEY (`CurrentStatusID`) REFERENCES `collectionstatus` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_stockopnamedetail_prevcollectionruleid` FOREIGN KEY (`PrevCollectionRuleID`) REFERENCES `collectionrules` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_stockopnamedetail_prevlocationid` FOREIGN KEY (`PrevLocationID`) REFERENCES `locations` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_stockopnamedetail_prevstatusid` FOREIGN KEY (`PrevStatusID`) REFERENCES `collectionstatus` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_stockopnamedetail_stockopnameid` FOREIGN KEY (`StockOpnameID`) REFERENCES `stockopname` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 19763 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for sumbangan
-- ----------------------------
DROP TABLE IF EXISTS `sumbangan`;
CREATE TABLE `sumbangan`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Member_id` int NULL DEFAULT NULL,
  `Jumlah` decimal(10, 0) NULL DEFAULT 0,
  `Keterangan` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `sumbangan_member`(`Member_id`) USING BTREE,
  INDEX `sumbangan_createby`(`CreateBy`) USING BTREE,
  INDEX `sumbangan_updateby`(`UpdateBy`) USING BTREE,
  INDEX `sumbangan_createdate`(`CreateDate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for sumbangan_koleksi
-- ----------------------------
DROP TABLE IF EXISTS `sumbangan_koleksi`;
CREATE TABLE `sumbangan_koleksi`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Sumbangan_id` int NULL DEFAULT NULL,
  `Collection_id` int UNSIGNED NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `sumbangan_koleksi_collection_idx`(`Collection_id`) USING BTREE,
  INDEX `sumbangan_koleksi_sumbangan_idx`(`Sumbangan_id`) USING BTREE,
  INDEX `sumbangan_koleksi_createby`(`CreateBy`) USING BTREE,
  INDEX `sumbangan_koleksi_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_sumbangan_koleksi_collection_id` FOREIGN KEY (`Collection_id`) REFERENCES `collections` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_sumbangan_koleksi_sumbangan_id` FOREIGN KEY (`Sumbangan_id`) REFERENCES `sumbangan` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for survey
-- ----------------------------
DROP TABLE IF EXISTS `survey`;
CREATE TABLE `survey`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NamaSurvey` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `TanggalMulai` datetime NOT NULL,
  `TanggalSelesai` datetime NOT NULL,
  `IsActive` bit(1) NULL DEFAULT b'0',
  `NomorUrut` int NULL DEFAULT 99,
  `TargetSurvey` int NULL DEFAULT 0 COMMENT '0: Semua, 1: Anggota',
  `HasilSurveyShow` int NULL DEFAULT 0 COMMENT '0: Back Office dan Modul Survey, 1: Back Office',
  `RedaksiAwal` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `RedaksiAkhir` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `Keterangan` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `survey_createby_idx`(`CreateBy`) USING BTREE,
  INDEX `survey_updateby_idx`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for survey_isian
-- ----------------------------
DROP TABLE IF EXISTS `survey_isian`;
CREATE TABLE `survey_isian`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Survey_Pertanyaan_id` int NULL DEFAULT NULL,
  `Sesi` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `MemberNo` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Isian` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `survey_isian_pertanyaan_idx`(`Survey_Pertanyaan_id`) USING BTREE,
  INDEX `survey_isian_sesi`(`Sesi`) USING BTREE,
  CONSTRAINT `fk_survey_isian_survey_pertanyaan_id` FOREIGN KEY (`Survey_Pertanyaan_id`) REFERENCES `survey_pertanyaan` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for survey_pertanyaan
-- ----------------------------
DROP TABLE IF EXISTS `survey_pertanyaan`;
CREATE TABLE `survey_pertanyaan`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Survey_id` int NULL DEFAULT NULL,
  `Pertanyaan` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `JenisPertanyaan` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT 'Pilihan' COMMENT 'Pilihan/isian',
  `Orientation` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT 'Vertikal' COMMENT 'Vertikal/Horisontal',
  `IsMandatory` bit(1) NULL DEFAULT b'1',
  `IsCanMultipleAnswer` bit(1) NULL DEFAULT b'0',
  `NoUrut` int NULL DEFAULT 1,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `survey_pertanyaan_survey_idx`(`Survey_id`) USING BTREE,
  INDEX `survey_pertanyaan_createby_idx`(`CreateBy`) USING BTREE,
  INDEX `survey_pertanyaan_updateby_idx`(`UpdateBy`) USING BTREE,
  INDEX `survey_pertanyaan_nourut`(`NoUrut`) USING BTREE,
  INDEX `survey_pertanyaan_jenis`(`JenisPertanyaan`) USING BTREE,
  CONSTRAINT `fk_survey_pertanyaan_survey_id` FOREIGN KEY (`Survey_id`) REFERENCES `survey` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for survey_pilihan
-- ----------------------------
DROP TABLE IF EXISTS `survey_pilihan`;
CREATE TABLE `survey_pilihan`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Survey_Pertanyaan_id` int NULL DEFAULT NULL,
  `Pilihan` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `ChoosenCount` int NULL DEFAULT 0,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `survey_pilihan_survey_pertanyaan_idx`(`Survey_Pertanyaan_id`) USING BTREE,
  INDEX `survey_pilihan_createby_idx`(`CreateBy`) USING BTREE,
  INDEX `survey_pilihan_updateby_idx`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_survey_pilihan_survey_pertanyaan_id` FOREIGN KEY (`Survey_Pertanyaan_id`) REFERENCES `survey_pertanyaan` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for survey_pilihan_sesi
-- ----------------------------
DROP TABLE IF EXISTS `survey_pilihan_sesi`;
CREATE TABLE `survey_pilihan_sesi`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Survey_Pilihan_id` int NULL DEFAULT NULL,
  `MemberNo` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Sesi` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `survey_pilihan_sesi_pilihan_idx`(`Survey_Pilihan_id`) USING BTREE,
  INDEX `survey_pilihan_sesi`(`Sesi`) USING BTREE,
  CONSTRAINT `fk_survey_pilihan_sesi_survey_pilihan_id` FOREIGN KEY (`Survey_Pilihan_id`) REFERENCES `survey_pilihan` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for t_banner
-- ----------------------------
DROP TABLE IF EXISTS `t_banner`;
CREATE TABLE `t_banner`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `file_cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `sort` int NULL DEFAULT 1,
  `active` tinyint(1) NULL DEFAULT 1,
  `category` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_by` int NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `slug`(`slug`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for t_berita
-- ----------------------------
DROP TABLE IF EXISTS `t_berita`;
CREATE TABLE `t_berita`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `content` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `file_image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `viewers` int NOT NULL DEFAULT 0,
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `sort` int NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `category` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `category_sub` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `created_by` int NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `file_cover` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for t_region
-- ----------------------------
DROP TABLE IF EXISTS `t_region`;
CREATE TABLE `t_region`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(13) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `level` tinyint(1) NOT NULL DEFAULT 1,
  `npp` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 189695 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for t_template
-- ----------------------------
DROP TABLE IF EXISTS `t_template`;
CREATE TABLE `t_template`  (
  `id` mediumint UNSIGNED NOT NULL AUTO_INCREMENT,
  `branch_id` int NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `sort` mediumint NULL DEFAULT NULL,
  `category` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `category_sub` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `layout` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `file_image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `file_size` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `active` tinyint UNSIGNED NOT NULL DEFAULT 1,
  `created_by` int NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for tempnoinduk
-- ----------------------------
DROP TABLE IF EXISTS `tempnoinduk`;
CREATE TABLE `tempnoinduk`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NoInduk` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `tempnoinduk_createby`(`CreateBy`) USING BTREE,
  INDEX `tempnoinduk_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2090 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for tujuan_kunjungan
-- ----------------------------
DROP TABLE IF EXISTS `tujuan_kunjungan`;
CREATE TABLE `tujuan_kunjungan`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `TujuanKunjungan` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Member` tinyint(1) NULL DEFAULT NULL,
  `NonMember` tinyint(1) NULL DEFAULT NULL,
  `Rombongan` tinyint(1) NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `Code`(`Code`) USING BTREE,
  INDEX `tujuan_kunjungan_createby`(`CreateBy`) USING BTREE,
  INDEX `tujuan_kunjungan_updateby`(`UpdateBy`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `email` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `username` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `first_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `last_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `phone` varchar(15) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `avatar` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `reset_hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `reset_at` datetime NULL DEFAULT NULL,
  `reset_expires` datetime NULL DEFAULT NULL,
  `activate_hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `status_message` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 0,
  `force_pass_reset` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `deleted_at` datetime NULL DEFAULT NULL,
  `section` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `department` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `division` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `unit` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `company` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `coordinate` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `category` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `member_id` int NULL DEFAULT NULL,
  `branch_id` int NULL DEFAULT NULL,
  `location_ids` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `role` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `npp_provinsi_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `npp_kabkota_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `npp_kecamatan_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `npp_kelurahan_id` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `admin` tinyint(1) NULL DEFAULT 0,
  `sa_pus` tinyint(1) NULL DEFAULT 0,
  `sa_prov` tinyint(1) NULL DEFAULT 0,
  `sa_kabkot` tinyint(1) NULL DEFAULT 0,
  `sa_pkpt` tinyint(1) NULL DEFAULT 0,
  `sa_psm` tinyint(1) NULL DEFAULT 0,
  `operator` tinyint(1) NULL DEFAULT 0,
  `anggota` tinyint(1) NULL DEFAULT 0,
  `is_branch` int NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `email`(`email`) USING BTREE,
  UNIQUE INDEX `username`(`username`) USING BTREE,
  INDEX `fk_users_member_id`(`member_id`) USING BTREE,
  CONSTRAINT `fk_users_member_id` FOREIGN KEY (`member_id`) REFERENCES `members` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 298 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for worksheetfielditems
-- ----------------------------
DROP TABLE IF EXISTS `worksheetfielditems`;
CREATE TABLE `worksheetfielditems`  (
  `WorksheetField_id` int NOT NULL,
  `Name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `RefferenceMode` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `StartPosition` int NULL DEFAULT NULL,
  `Length` int NULL DEFAULT NULL,
  `DefaultValue` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `IdemTag` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `IdemStartPosition` int NULL DEFAULT NULL,
  `Refference_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  INDEX `Refference_id`(`Refference_id`) USING BTREE,
  INDEX `WorksheetField_id`(`WorksheetField_id`) USING BTREE,
  INDEX `WFItems_StartPosition`(`StartPosition`) USING BTREE,
  INDEX `worksheetfielditems_createby`(`CreateBy`) USING BTREE,
  INDEX `worksheetfielditems_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_worksheetfielditems_refference_id` FOREIGN KEY (`Refference_id`) REFERENCES `refferences` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_worksheetfielditems_worksheetfield_id` FOREIGN KEY (`WorksheetField_id`) REFERENCES `worksheetfields` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for worksheetfields
-- ----------------------------
DROP TABLE IF EXISTS `worksheetfields`;
CREATE TABLE `worksheetfields`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Field_id` int NULL DEFAULT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `Worksheet_id` int NULL DEFAULT NULL,
  `IsAkuisisi` bit(1) NULL DEFAULT b'0',
  `ISDEPOSIT` bit(1) NULL DEFAULT b'0',
  `ISDETAILKOLEKSI_PENGOLAHAN` bit(1) NULL DEFAULT b'0',
  `ISDETAILKOLEKSI_AKUISISI` bit(1) NULL DEFAULT b'0',
  `Branch_id` int NULL DEFAULT NULL,
  `active` int NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `Field_id`(`Field_id`) USING BTREE,
  INDEX `Worksheet_id`(`Worksheet_id`) USING BTREE,
  INDEX `worksheetfields_createby`(`CreateBy`) USING BTREE,
  INDEX `worksheetfields_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_worksheetfields_field_id` FOREIGN KEY (`Field_id`) REFERENCES `fields` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_worksheetfields_worksheet_id` FOREIGN KEY (`Worksheet_id`) REFERENCES `worksheets` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1361 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

-- ----------------------------
-- Table structure for worksheets
-- ----------------------------
DROP TABLE IF EXISTS `worksheets`;
CREATE TABLE `worksheets`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Format_id` int NOT NULL,
  `CreateBy` int NULL DEFAULT NULL,
  `CreateDate` datetime NULL DEFAULT NULL,
  `CreateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `UpdateBy` int NULL DEFAULT NULL,
  `UpdateDate` datetime NULL DEFAULT NULL,
  `UpdateTerminal` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `NoUrut` int NULL DEFAULT 99,
  `DEPOSITFORMAT_CODE` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `ISSERIAL` tinyint(1) NULL DEFAULT 0,
  `ISMUSIK` bit(1) NULL DEFAULT b'0',
  `ISKARTOGRAFI` bit(1) NULL DEFAULT b'0',
  `CODE` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Keterangan` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `MaxPinjamKoleksi` int NULL DEFAULT 0,
  `MaxLoanDays` int NULL DEFAULT 0,
  `DendaType` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT 'Konstan',
  `DendaTenorJumlah` decimal(10, 0) NULL DEFAULT 0,
  `DendaTenorSatuan` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT 'Hari',
  `DendaPerTenor` decimal(10, 0) NULL DEFAULT 0,
  `DendaTenorMultiply` int NULL DEFAULT 1,
  `SuspendMember` bit(1) NULL DEFAULT b'0',
  `WarningLoanDueDay` int NULL DEFAULT 0,
  `SuspendType` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT 'Konstan',
  `SuspendTenorJumlah` int NULL DEFAULT NULL,
  `SuspendTenorSatuan` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT 'Hari',
  `DaySuspend` int NULL DEFAULT 0,
  `SuspendTenorMultiply` int NULL DEFAULT 1,
  `DayPerpanjang` int NULL DEFAULT 0,
  `CountPerpanjang` int NULL DEFAULT 0,
  `sort` int NULL DEFAULT NULL,
  `active` int NOT NULL DEFAULT 1,
  `Branch_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `Name`(`Name`) USING BTREE,
  INDEX `Format_id`(`Format_id`) USING BTREE,
  INDEX `worksheets_createby`(`CreateBy`) USING BTREE,
  INDEX `worksheets_updateby`(`UpdateBy`) USING BTREE,
  CONSTRAINT `fk_worksheets_format_id` FOREIGN KEY (`Format_id`) REFERENCES `formats` (`ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 73 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- ----------------------------

