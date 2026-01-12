-- AlterTable
ALTER TABLE `articles` ADD COLUMN `contentId` VARCHAR(191) NULL,
    MODIFY `contentUrl` VARCHAR(500) NULL;

-- CreateTable
CREATE TABLE `article_contents` (
    `id` VARCHAR(191) NOT NULL,
    `content` LONGTEXT NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateIndex
CREATE INDEX `articles_contentId_idx` ON `articles`(`contentId`);

-- AddForeignKey
ALTER TABLE `articles` ADD CONSTRAINT `articles_contentId_fkey` FOREIGN KEY (`contentId`) REFERENCES `article_contents`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;
