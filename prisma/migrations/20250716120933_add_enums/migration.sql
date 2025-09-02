/*
  Warnings:

  - The values [MODERATOR] on the enum `Role` will be removed. If these variants are still used in the database, this will fail.

*/
-- CreateEnum
CREATE TYPE "Status" AS ENUM ('ACTIVE', 'BLOCKED', 'INACTIVE');

-- CreateEnum
CREATE TYPE "PlatformType" AS ENUM ('FACEBOOK', 'INSTAGRAM', 'YOUTUBE', 'TIKTOK', 'SNAPCHAT');

-- CreateEnum
CREATE TYPE "ServiceType" AS ENUM ('POST', 'STORY', 'VIDEO', 'REEL', 'TEMPORARY_POST');

-- CreateEnum
CREATE TYPE "ServiceDuration" AS ENUM ('PERMANENT', 'FIXED_TIME');

-- CreateEnum
CREATE TYPE "OrderStatus" AS ENUM ('PENDING', 'ACCEPTED', 'ONGOING', 'COMPLETED', 'CANCELLED', 'DISPUTED', 'APPROVED');

-- AlterEnum
BEGIN;
CREATE TYPE "Role_new" AS ENUM ('INFLUENCER', 'BRAND', 'ADMIN');
ALTER TABLE "users" ALTER COLUMN "role" DROP DEFAULT;
ALTER TABLE "users" ALTER COLUMN "role" TYPE "Role_new" USING ("role"::text::"Role_new");
ALTER TYPE "Role" RENAME TO "Role_old";
ALTER TYPE "Role_new" RENAME TO "Role";
DROP TYPE "Role_old";
ALTER TABLE "users" ALTER COLUMN "role" SET DEFAULT 'INFLUENCER';
COMMIT;
