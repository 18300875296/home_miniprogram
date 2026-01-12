-- AlterTable
ALTER TABLE `article_contents` ADD COLUMN `embedding` JSON NULL,
    ADD COLUMN `embeddingModel` VARCHAR(100) NULL,
    ADD COLUMN `features` JSON NULL,
    ADD COLUMN `featuresExtractedAt` DATETIME(3) NULL;

-- CreateIndex
CREATE INDEX `article_contents_featuresExtractedAt_idx` ON `article_contents`(`featuresExtractedAt`);
