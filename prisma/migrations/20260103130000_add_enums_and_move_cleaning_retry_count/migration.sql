-- 创建枚举类型（MySQL 使用 ENUM）
-- 注意：MySQL 不支持直接创建枚举类型，需要在 ALTER TABLE 时直接使用 ENUM

-- 1. 在 Article 表添加 cleaningRetryCount 字段（从 article_contents 迁移）
ALTER TABLE `articles` ADD COLUMN `cleaningRetryCount` INT NOT NULL DEFAULT 0;

-- 2. 迁移数据：从 article_contents.cleaningRetryCount 复制到 articles.cleaningRetryCount
UPDATE `articles` a
INNER JOIN `article_contents` ac ON a.contentId = ac.id
SET a.cleaningRetryCount = ac.cleaningRetryCount
WHERE ac.cleaningRetryCount IS NOT NULL;

-- 3. 创建索引
CREATE INDEX `articles_cleaningRetryCount_idx` ON `articles`(`cleaningRetryCount`);

-- 4. 修改 cleaningStatus 字段类型为 ENUM（MySQL 会自动转换现有数据）
ALTER TABLE `articles` 
MODIFY COLUMN `cleaningStatus` ENUM('PENDING', 'CLEANED', 'FAILED', 'SKIPPED') NOT NULL DEFAULT 'PENDING';

-- 更新现有数据：如果 cleaningStatus 为空或无效，设置为默认值 'PENDING'
UPDATE `articles` 
SET `cleaningStatus` = 'PENDING' 
WHERE `cleaningStatus` IS NULL OR `cleaningStatus` NOT IN ('PENDING', 'CLEANED', 'FAILED', 'SKIPPED');

-- 5. 修改 featureExtractionStatus 字段类型为 ENUM
ALTER TABLE `articles` 
MODIFY COLUMN `featureExtractionStatus` ENUM('PENDING', 'EXTRACTED', 'FAILED') NULL DEFAULT 'PENDING';

-- 更新现有数据：如果 featureExtractionStatus 为空，设置为默认值 'PENDING'
UPDATE `articles` 
SET `featureExtractionStatus` = 'PENDING' 
WHERE `featureExtractionStatus` IS NULL;

-- 6. 修改 matchStatus 字段类型为 ENUM
ALTER TABLE `articles` 
MODIFY COLUMN `matchStatus` ENUM('PENDING', 'MATCHED', 'REJECTED') NULL;

-- 更新现有数据：如果 matchStatus 为空或无效，保持为 NULL（这是预期的默认行为）
-- 注意：matchStatus 的默认值是 NULL，表示未进入匹配阶段，所以不需要更新

-- 7. 从 ArticleContent 表移除 cleaningRetryCount 字段
-- 先删除索引（如果存在）
SET @exist := (SELECT COUNT(*) FROM information_schema.statistics 
               WHERE table_schema = DATABASE() 
               AND table_name = 'article_contents' 
               AND index_name = 'article_contents_cleaningRetryCount_idx');
SET @sqlstmt := IF(@exist > 0, 'DROP INDEX `article_contents_cleaningRetryCount_idx` ON `article_contents`', 'SELECT ''Index does not exist''');
PREPARE stmt FROM @sqlstmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 删除字段
ALTER TABLE `article_contents` DROP COLUMN `cleaningRetryCount`;

