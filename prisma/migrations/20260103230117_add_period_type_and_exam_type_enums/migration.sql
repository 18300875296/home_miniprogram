-- AlterTable: 修改 exam_questions.examType 为 Int 类型（0=英语一, 1=英语二）
ALTER TABLE `exam_questions` MODIFY COLUMN `examType` INT NOT NULL DEFAULT 0 COMMENT '0=英语一, 1=英语二';

-- AlterTable: 修改 exam_characteristics.examType 为 Int 类型，添加 periodType 字段
ALTER TABLE `exam_characteristics` 
  MODIFY COLUMN `examType` INT NULL DEFAULT 0 COMMENT '0=英语一, 1=英语二',
  ADD COLUMN `periodType` ENUM('period1Year', 'period2Years', 'period3Years', 'period5Years', 'period10Years', 'period15Years', 'period20Years') NULL,
  MODIFY COLUMN `analysisType` VARCHAR(20) NOT NULL DEFAULT 'OVERALL';

-- CreateIndex: 为 periodType 创建索引
CREATE INDEX `exam_characteristics_periodType_idx` ON `exam_characteristics`(`periodType`);

-- CreateIndex: 创建复合索引以提高查询效率
CREATE INDEX `exam_characteristics_examType_periodType_analysisType_idx` ON `exam_characteristics`(`examType`, `periodType`, `analysisType`);

