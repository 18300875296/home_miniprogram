-- AlterTable
ALTER TABLE `exam_characteristics` ADD COLUMN `uniqueKey` VARCHAR(200) NULL;

-- CreateIndex
CREATE INDEX `exam_characteristics_uniqueKey_idx` ON `exam_characteristics`(`uniqueKey`);

-- CreateUniqueIndex
-- Note: MySQL allows NULL values in unique constraints, so this is safe even if some records have NULL uniqueKey
CREATE UNIQUE INDEX `exam_characteristics_uniqueKey_key` ON `exam_characteristics`(`uniqueKey`);

