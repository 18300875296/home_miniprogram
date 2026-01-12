/*
  Warnings:

  - You are about to drop the column `hasViewedVocabulary` on the `user_article_progress` table. All the data in the column will be lost.
  - You are about to drop the `article_sentences` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `article_vocabularies` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE `article_sentences` DROP FOREIGN KEY `article_sentences_articleId_fkey`;

-- DropForeignKey
ALTER TABLE `article_sentences` DROP FOREIGN KEY `article_sentences_translationId_fkey`;

-- DropForeignKey
ALTER TABLE `article_vocabularies` DROP FOREIGN KEY `article_vocabularies_articleId_fkey`;

-- AlterTable
ALTER TABLE `user_article_progress` DROP COLUMN `hasViewedVocabulary`;

-- DropTable
DROP TABLE `article_sentences`;

-- DropTable
DROP TABLE `article_vocabularies`;
