-- AlterTable
ALTER TABLE `exam_characteristics` ADD COLUMN `needsReview` BOOLEAN NOT NULL DEFAULT false,
    ADD COLUMN `rawResponse` LONGTEXT NULL,
    ADD COLUMN `reviewStatus` VARCHAR(20) NULL;

-- CreateIndex
CREATE INDEX `exam_characteristics_needsReview_idx` ON `exam_characteristics`(`needsReview`);

-- CreateIndex
CREATE INDEX `exam_characteristics_reviewStatus_idx` ON `exam_characteristics`(`reviewStatus`);
