/*
  Warnings:

  - You are about to drop the column `platformName` on the `MobileFinancialService` table. All the data in the column will be lost.
  - Added the required column `platform` to the `MobileFinancialService` table without a default value. This is not possible if the table is not empty.

*/
-- CreateEnum
CREATE TYPE "MFSPlatform" AS ENUM ('BKASH', 'NAGAD', 'ROCKET', 'UPAY', 'SURECASH');

-- AlterTable
ALTER TABLE "MobileFinancialService" DROP COLUMN "platformName",
ADD COLUMN     "platform" "MFSPlatform" NOT NULL;
