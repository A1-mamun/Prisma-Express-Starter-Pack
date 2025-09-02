-- DropIndex
DROP INDEX "social_profiles_platform_key";

-- AlterTable
ALTER TABLE "brand_profiles" ADD COLUMN     "socialPlatforms" "PlatformType"[],
ADD COLUMN     "socialProfileCount" INTEGER NOT NULL DEFAULT 0;
