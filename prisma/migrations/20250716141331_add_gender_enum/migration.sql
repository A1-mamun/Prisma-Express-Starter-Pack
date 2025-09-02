/*
  Warnings:

  - The `gender` column on the `influencer_profiles` table would be dropped and recreated. This will lead to data loss if there is data in the column.

*/
-- CreateEnum
CREATE TYPE "Gender" AS ENUM ('MALE', 'FEMALE');

-- AlterTable
ALTER TABLE "influencer_profiles" DROP COLUMN "gender",
ADD COLUMN     "gender" "Gender";
