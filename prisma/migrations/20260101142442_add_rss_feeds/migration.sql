-- CreateTable
CREATE TABLE `rss_feeds` (
    `id` VARCHAR(191) NOT NULL,
    `name` VARCHAR(100) NOT NULL,
    `url` VARCHAR(500) NOT NULL,
    `source` VARCHAR(50) NOT NULL,
    `enabled` BOOLEAN NOT NULL DEFAULT true,
    `lastFetchAt` DATETIME(3) NULL,
    `fetchInterval` INTEGER NOT NULL DEFAULT 3600,
    `maxArticles` INTEGER NOT NULL DEFAULT 10,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `rss_feeds_enabled_idx`(`enabled`),
    INDEX `rss_feeds_source_idx`(`source`),
    INDEX `rss_feeds_lastFetchAt_idx`(`lastFetchAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
