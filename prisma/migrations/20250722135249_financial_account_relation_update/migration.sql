/*
  Warnings:

  - You are about to drop the column `userId` on the `bank_accounts` table. All the data in the column will be lost.
  - You are about to drop the column `userId` on the `mf_services` table. All the data in the column will be lost.

*/
-- DropForeignKey
ALTER TABLE "bank_accounts" DROP CONSTRAINT "bank_accounts_userId_fkey";

-- DropForeignKey
ALTER TABLE "mf_services" DROP CONSTRAINT "mf_services_userId_fkey";

-- DropIndex
DROP INDEX "bank_accounts_userId_idx";

-- DropIndex
DROP INDEX "mf_services_userId_idx";

-- DropIndex
DROP INDEX "social_profiles_platform_key";

-- AlterTable
ALTER TABLE "bank_accounts" DROP COLUMN "userId",
ADD COLUMN     "brandId" TEXT,
ADD COLUMN     "influencerId" TEXT;

-- AlterTable
ALTER TABLE "mf_services" DROP COLUMN "userId",
ADD COLUMN     "brandId" TEXT,
ADD COLUMN     "influencerId" TEXT;

-- CreateIndex
CREATE INDEX "bank_accounts_influencerId_idx" ON "bank_accounts"("influencerId");

-- CreateIndex
CREATE INDEX "bank_accounts_brandId_idx" ON "bank_accounts"("brandId");

-- CreateIndex
CREATE INDEX "mf_services_influencerId_idx" ON "mf_services"("influencerId");

-- CreateIndex
CREATE INDEX "mf_services_brandId_idx" ON "mf_services"("brandId");

-- AddForeignKey
ALTER TABLE "bank_accounts" ADD CONSTRAINT "bank_accounts_influencerId_fkey" FOREIGN KEY ("influencerId") REFERENCES "influencer_profiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "bank_accounts" ADD CONSTRAINT "bank_accounts_brandId_fkey" FOREIGN KEY ("brandId") REFERENCES "brand_profiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "mf_services" ADD CONSTRAINT "mf_services_influencerId_fkey" FOREIGN KEY ("influencerId") REFERENCES "influencer_profiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "mf_services" ADD CONSTRAINT "mf_services_brandId_fkey" FOREIGN KEY ("brandId") REFERENCES "brand_profiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;
