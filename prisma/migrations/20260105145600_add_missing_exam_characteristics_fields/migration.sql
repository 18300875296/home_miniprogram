/*
  Warnings:

  - You are about to drop the column `sentenceComplexity` on the `exam_characteristics` table. All the data in the column will be lost.
  - You are about to drop the column `topicDistribution` on the `exam_characteristics` table. All the data in the column will be lost.
  - You are about to drop the column `vocabularyLevel` on the `exam_characteristics` table. All the data in the column will be lost.

*/
-- AlterTable
ALTER TABLE `exam_characteristics` DROP COLUMN `sentenceComplexity`,
    DROP COLUMN `topicDistribution`,
    DROP COLUMN `vocabularyLevel`,
    ADD COLUMN `argumentStructure` JSON NULL,
    ADD COLUMN `cognitiveLevel` JSON NULL,
    ADD COLUMN `culturalContext` JSON NULL,
    ADD COLUMN `emotionalTone` JSON NULL,
    ADD COLUMN `writingStyle` JSON NULL;
