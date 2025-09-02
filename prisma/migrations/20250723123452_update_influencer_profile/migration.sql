-- AlterTable
ALTER TABLE "influencer_profiles" ADD COLUMN     "completedOrder" INTEGER NOT NULL DEFAULT 0,
ADD COLUMN     "totalEarnings" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
ADD COLUMN     "totalOrder" INTEGER NOT NULL DEFAULT 0;
