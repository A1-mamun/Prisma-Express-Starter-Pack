/*
  Warnings:

  - Added the required column `socialProfileId` to the `SocialProfileOtp` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE "SocialProfileOtp" ADD COLUMN     "socialProfileId" TEXT NOT NULL;

-- AddForeignKey
ALTER TABLE "SocialProfileOtp" ADD CONSTRAINT "SocialProfileOtp_socialProfileId_fkey" FOREIGN KEY ("socialProfileId") REFERENCES "social_profiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;
