-- AlterTable
ALTER TABLE "influencer_profiles" ADD COLUMN     "ongoingOrder" INTEGER NOT NULL DEFAULT 0,
ADD COLUMN     "rating" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
ADD COLUMN     "socialPlatforms" "PlatformType"[],
ADD COLUMN     "socialProfileCount" INTEGER NOT NULL DEFAULT 0;
