-- AlterTable
ALTER TABLE `exam_characteristics` ADD COLUMN `analysisType` VARCHAR(20) NOT NULL DEFAULT 'OVERALL',
    ADD COLUMN `batchIndex` INTEGER NULL,
    ADD COLUMN `parentId` VARCHAR(36) NULL;

-- CreateIndex
CREATE INDEX `exam_characteristics_analysisType_idx` ON `exam_characteristics`(`analysisType`);

-- CreateIndex
CREATE INDEX `exam_characteristics_parentId_idx` ON `exam_characteristics`(`parentId`);

-- CreateIndex
CREATE INDEX `exam_characteristics_batchIndex_idx` ON `exam_characteristics`(`batchIndex`);

-- AddForeignKey
ALTER TABLE `exam_characteristics` ADD CONSTRAINT `exam_characteristics_parentId_fkey` FOREIGN KEY (`parentId`) REFERENCES `exam_characteristics`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;
