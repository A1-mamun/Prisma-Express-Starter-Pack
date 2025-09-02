-- CreateEnum
CREATE TYPE "CampaignStatus" AS ENUM ('PENDING', 'ONGOING', 'COMPLETED', 'CANCELLED');

-- AlterTable
ALTER TABLE "campaigns" ADD COLUMN     "status" "CampaignStatus" NOT NULL DEFAULT 'PENDING';
