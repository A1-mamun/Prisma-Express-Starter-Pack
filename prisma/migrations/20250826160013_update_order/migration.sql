-- DropForeignKey
ALTER TABLE "orders" DROP CONSTRAINT "orders_brandId_fkey";

-- DropForeignKey
ALTER TABLE "orders" DROP CONSTRAINT "orders_influencerId_fkey";

-- AlterTable
ALTER TABLE "orders" ALTER COLUMN "brandId" DROP NOT NULL,
ALTER COLUMN "influencerId" DROP NOT NULL;

-- AddForeignKey
ALTER TABLE "orders" ADD CONSTRAINT "orders_brandId_fkey" FOREIGN KEY ("brandId") REFERENCES "brand_profiles"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "orders" ADD CONSTRAINT "orders_influencerId_fkey" FOREIGN KEY ("influencerId") REFERENCES "influencer_profiles"("id") ON DELETE SET NULL ON UPDATE CASCADE;
