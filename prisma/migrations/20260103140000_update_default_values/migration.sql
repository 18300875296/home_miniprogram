-- 更新现有数据的默认值
-- 注意：ALTER TABLE 的 DEFAULT 只影响新插入的行，需要显式更新现有数据

-- 1. 更新 cleaningStatus：如果值为 NULL 或无效，设置为默认值 'PENDING'
UPDATE `articles` 
SET `cleaningStatus` = 'PENDING' 
WHERE `cleaningStatus` IS NULL 
   OR `cleaningStatus` NOT IN ('PENDING', 'CLEANED', 'FAILED', 'SKIPPED');

-- 2. 更新 featureExtractionStatus：如果值为 NULL，设置为默认值 'PENDING'
UPDATE `articles` 
SET `featureExtractionStatus` = 'PENDING' 
WHERE `featureExtractionStatus` IS NULL;

-- 3. 更新 cleaningRetryCount：如果值为 NULL，设置为默认值 0
UPDATE `articles` 
SET `cleaningRetryCount` = 0 
WHERE `cleaningRetryCount` IS NULL;

-- 注意：matchStatus 的默认值是 NULL（表示未进入匹配阶段），所以不需要更新

