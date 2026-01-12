/*
  Warnings:

  - Made the column `cleaningStatus` on table `article_contents` required. This step will fail if there are existing NULL values in that column.

*/
-- 第一步：更新所有 NULL 值为 'PENDING'
UPDATE `article_contents` SET `cleaningStatus` = 'PENDING' WHERE `cleaningStatus` IS NULL;

-- 第二步：修改字段为非空，并设置默认值为 'PENDING'
ALTER TABLE `article_contents` MODIFY `cleaningStatus` VARCHAR(20) NOT NULL DEFAULT 'PENDING';
