-- AlterTable
ALTER TABLE `articles` ADD COLUMN `dailyContentDate` DATETIME(3) NULL,
    ADD COLUMN `isDailyContent` BOOLEAN NOT NULL DEFAULT false,
    ADD COLUMN `matchScore` DOUBLE NULL,
    ADD COLUMN `matchStatus` VARCHAR(20) NULL,
    ADD COLUMN `matchedExamId` VARCHAR(36) NULL;

-- AlterTable
ALTER TABLE `questions` ADD COLUMN `examQuestionId` VARCHAR(36) NULL,
    ADD COLUMN `generatedBy` VARCHAR(50) NULL,
    ADD COLUMN `qualityScore` DOUBLE NULL;

-- CreateTable
CREATE TABLE `exam_questions` (
    `id` VARCHAR(191) NOT NULL,
    `year` INTEGER NOT NULL,
    `examType` VARCHAR(50) NOT NULL,
    `articleText` LONGTEXT NOT NULL,
    `questions` JSON NOT NULL,
    `source` VARCHAR(200) NULL,
    `publishDate` DATETIME(3) NULL,
    `embedding` JSON NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `exam_questions_year_idx`(`year`),
    INDEX `exam_questions_examType_idx`(`examType`),
    INDEX `exam_questions_year_examType_idx`(`year`, `examType`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `exam_characteristics` (
    `id` VARCHAR(191) NOT NULL,
    `examQuestionId` VARCHAR(36) NULL,
    `analysisDate` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `years` JSON NOT NULL,
    `examType` VARCHAR(50) NULL,
    `articleCount` INTEGER NOT NULL,
    `articleFeatures` JSON NOT NULL,
    `questionPatterns` JSON NULL,
    `vocabularyLevel` JSON NULL,
    `sentenceComplexity` JSON NULL,
    `topicDistribution` JSON NULL,
    `embedding` JSON NULL,
    `version` INTEGER NOT NULL DEFAULT 1,

    INDEX `exam_characteristics_analysisDate_idx`(`analysisDate`),
    INDEX `exam_characteristics_version_idx`(`version`),
    INDEX `exam_characteristics_examType_idx`(`examType`),
    INDEX `exam_characteristics_examQuestionId_idx`(`examQuestionId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `article_matches` (
    `id` VARCHAR(191) NOT NULL,
    `articleId` VARCHAR(191) NOT NULL,
    `examQuestionId` VARCHAR(191) NOT NULL,
    `similarityScore` DOUBLE NOT NULL,
    `matchDetails` JSON NOT NULL,
    `reasoning` TEXT NULL,
    `rank` INTEGER NULL,
    `matchType` VARCHAR(20) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `article_matches_articleId_idx`(`articleId`),
    INDEX `article_matches_examQuestionId_idx`(`examQuestionId`),
    INDEX `article_matches_similarityScore_idx`(`similarityScore`),
    INDEX `article_matches_rank_idx`(`rank`),
    INDEX `article_matches_matchType_idx`(`matchType`),
    UNIQUE INDEX `article_matches_articleId_examQuestionId_key`(`articleId`, `examQuestionId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `daily_contents` (
    `id` VARCHAR(191) NOT NULL,
    `publishDate` DATETIME(3) NOT NULL,
    `simulatedArticles` JSON NOT NULL,
    `extraArticles` JSON NOT NULL,
    `status` VARCHAR(20) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `daily_contents_publishDate_key`(`publishDate`),
    INDEX `daily_contents_publishDate_idx`(`publishDate`),
    INDEX `daily_contents_status_idx`(`status`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateIndex
CREATE INDEX `articles_matchStatus_idx` ON `articles`(`matchStatus`);

-- CreateIndex
CREATE INDEX `articles_matchScore_idx` ON `articles`(`matchScore`);

-- CreateIndex
CREATE INDEX `articles_isDailyContent_idx` ON `articles`(`isDailyContent`);

-- CreateIndex
CREATE INDEX `articles_dailyContentDate_idx` ON `articles`(`dailyContentDate`);

-- CreateIndex
CREATE INDEX `questions_examQuestionId_idx` ON `questions`(`examQuestionId`);

-- CreateIndex
CREATE INDEX `questions_qualityScore_idx` ON `questions`(`qualityScore`);

-- AddForeignKey
ALTER TABLE `questions` ADD CONSTRAINT `questions_examQuestionId_fkey` FOREIGN KEY (`examQuestionId`) REFERENCES `exam_questions`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `exam_characteristics` ADD CONSTRAINT `exam_characteristics_examQuestionId_fkey` FOREIGN KEY (`examQuestionId`) REFERENCES `exam_questions`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `article_matches` ADD CONSTRAINT `article_matches_articleId_fkey` FOREIGN KEY (`articleId`) REFERENCES `articles`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `article_matches` ADD CONSTRAINT `article_matches_examQuestionId_fkey` FOREIGN KEY (`examQuestionId`) REFERENCES `exam_questions`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;
