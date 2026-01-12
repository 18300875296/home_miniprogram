-- AlterTable: 在 Article 表添加 cleaningStatus 和 featureExtractionStatus 字段
ALTER TABLE `articles` ADD COLUMN `cleaningStatus` VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    ADD COLUMN `featureExtractionStatus` VARCHAR(20) NULL;

-- 迁移数据：从 article_contents.cleaningStatus 复制到 articles.cleaningStatus
UPDATE `articles` a
INNER JOIN `article_contents` ac ON a.contentId = ac.id
SET a.cleaningStatus = ac.cleaningStatus
WHERE ac.cleaningStatus IS NOT NULL;

-- 创建索引
CREATE INDEX `articles_cleaningStatus_idx` ON `articles`(`cleaningStatus`);
CREATE INDEX `articles_featureExtractionStatus_idx` ON `articles`(`featureExtractionStatus`);

-- 删除旧的索引（如果存在）- MySQL 需要先检查索引是否存在
SET @exist := (SELECT COUNT(*) FROM information_schema.statistics 
               WHERE table_schema = DATABASE() 
               AND table_name = 'article_contents' 
               AND index_name = 'article_contents_cleaningStatus_idx');
SET @sqlstmt := IF(@exist > 0, 'DROP INDEX `article_contents_cleaningStatus_idx` ON `article_contents`', 'SELECT ''Index does not exist''');
PREPARE stmt FROM @sqlstmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- AlterTable: 从 ArticleContent 表移除 cleaningStatus 字段
ALTER TABLE `article_contents` DROP COLUMN `cleaningStatus`;

