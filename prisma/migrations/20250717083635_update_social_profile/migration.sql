/*
  Warnings:

  - You are about to drop the column `followerCount` on the `social_profiles` table. All the data in the column will be lost.
  - You are about to drop the column `platformType` on the `social_profiles` table. All the data in the column will be lost.
  - Added the required column `follower` to the `social_profiles` table without a default value. This is not possible if the table is not empty.
  - Added the required column `platform` to the `social_profiles` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE "social_profiles" DROP COLUMN "followerCount",
DROP COLUMN "platformType",
ADD COLUMN     "follower" INTEGER NOT NULL,
ADD COLUMN     "platform" "PlatformType" NOT NULL;
