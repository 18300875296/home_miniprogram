-- AlterTable
ALTER TABLE `article_contents` ADD COLUMN `cleaningRetryCount` INTEGER NOT NULL DEFAULT 0,
    ADD COLUMN `cleaningStatus` VARCHAR(20) NULL;

-- CreateIndex
CREATE INDEX `article_contents_cleaningStatus_idx` ON `article_contents`(`cleaningStatus`);

-- CreateIndex
CREATE INDEX `article_contents_cleaningRetryCount_idx` ON `article_contents`(`cleaningRetryCount`);
