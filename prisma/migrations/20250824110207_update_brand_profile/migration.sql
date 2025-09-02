-- AlterTable
ALTER TABLE "SocialProfileOtp" ADD COLUMN     "brandId" TEXT,
ALTER COLUMN "influencerId" DROP NOT NULL;

-- AlterTable
ALTER TABLE "brand_profiles" ADD COLUMN     "description" TEXT,
ADD COLUMN     "logoUrl" TEXT,
ADD COLUMN     "tagLine" TEXT,
ADD COLUMN     "targetAudienceType" TEXT,
ADD COLUMN     "website" TEXT;

-- AlterTable
ALTER TABLE "social_profiles" ADD COLUMN     "brandId" TEXT,
ALTER COLUMN "influencerId" DROP NOT NULL;

-- AddForeignKey
ALTER TABLE "social_profiles" ADD CONSTRAINT "social_profiles_brandId_fkey" FOREIGN KEY ("brandId") REFERENCES "brand_profiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SocialProfileOtp" ADD CONSTRAINT "SocialProfileOtp_brandId_fkey" FOREIGN KEY ("brandId") REFERENCES "brand_profiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;
