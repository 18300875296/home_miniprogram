/*
  Warnings:

  - You are about to drop the column `content` on the `article_contents` table. All the data in the column will be lost.
  - You are about to drop the column `content` on the `questions` table. All the data in the column will be lost.
  - Added the required column `originalContent` to the `article_contents` table without a default value. This is not possible if the table is not empty.
  - Added the required column `title` to the `questions` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE `article_contents` 
    CHANGE COLUMN `content` `originalContent` LONGTEXT NOT NULL;

-- AlterTable
ALTER TABLE `questions` DROP COLUMN `content`,
    ADD COLUMN `options` JSON NULL,
    ADD COLUMN `title` TEXT NOT NULL;

-- AlterTable
ALTER TABLE `translations` ADD COLUMN `fullText` LONGTEXT NULL,
    MODIFY `contentUrl` VARCHAR(500) NULL;

-- CreateTable
CREATE TABLE `article_sentences` (
    `id` VARCHAR(191) NOT NULL,
    `articleId` VARCHAR(191) NOT NULL,
    `translationId` VARCHAR(191) NULL,
    `sentenceIndex` INTEGER NOT NULL,
    `originalText` TEXT NOT NULL,
    `translatedText` TEXT NULL,
    `isLongSentence` BOOLEAN NOT NULL DEFAULT false,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `article_sentences_articleId_idx`(`articleId`),
    INDEX `article_sentences_translationId_idx`(`translationId`),
    INDEX `article_sentences_articleId_sentenceIndex_idx`(`articleId`, `sentenceIndex`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `article_vocabularies` (
    `id` VARCHAR(191) NOT NULL,
    `articleId` VARCHAR(191) NOT NULL,
    `word` VARCHAR(200) NOT NULL,
    `phonetic` VARCHAR(100) NULL,
    `partOfSpeech` VARCHAR(50) NULL,
    `commonMeaning` TEXT NULL,
    `contextMeaning` TEXT NOT NULL,
    `exampleSentence` TEXT NULL,
    `isUncommon` BOOLEAN NOT NULL DEFAULT false,
    `isIdiomatic` BOOLEAN NOT NULL DEFAULT false,
    `frequency` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `article_vocabularies_articleId_idx`(`articleId`),
    INDEX `article_vocabularies_word_idx`(`word`),
    INDEX `article_vocabularies_articleId_word_idx`(`articleId`, `word`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `user_article_progress` (
    `id` VARCHAR(191) NOT NULL,
    `userId` VARCHAR(191) NOT NULL,
    `articleId` VARCHAR(191) NOT NULL,
    `hasCompletedQuestions` BOOLEAN NOT NULL DEFAULT false,
    `hasViewedTranslation` BOOLEAN NOT NULL DEFAULT false,
    `hasViewedVocabulary` BOOLEAN NOT NULL DEFAULT false,
    `completedAt` DATETIME(3) NULL,
    `lastStudyAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `user_article_progress_userId_idx`(`userId`),
    INDEX `user_article_progress_articleId_idx`(`articleId`),
    INDEX `user_article_progress_userId_lastStudyAt_idx`(`userId`, `lastStudyAt`),
    UNIQUE INDEX `user_article_progress_userId_articleId_key`(`userId`, `articleId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `article_sentences` ADD CONSTRAINT `article_sentences_articleId_fkey` FOREIGN KEY (`articleId`) REFERENCES `articles`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `article_sentences` ADD CONSTRAINT `article_sentences_translationId_fkey` FOREIGN KEY (`translationId`) REFERENCES `translations`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `article_vocabularies` ADD CONSTRAINT `article_vocabularies_articleId_fkey` FOREIGN KEY (`articleId`) REFERENCES `articles`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `user_article_progress` ADD CONSTRAINT `user_article_progress_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `user_article_progress` ADD CONSTRAINT `user_article_progress_articleId_fkey` FOREIGN KEY (`articleId`) REFERENCES `articles`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;
