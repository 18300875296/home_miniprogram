-- AlterTable
ALTER TABLE `translations` ADD COLUMN `needsReview` BOOLEAN NOT NULL DEFAULT false,
    ADD COLUMN `structuredData` JSON NULL;
