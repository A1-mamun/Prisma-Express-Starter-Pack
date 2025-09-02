/*
  Warnings:

  - The values [BANK_ACCOUNT,MOBILE_FINANCIAL_SERVICE] on the enum `ProfileSetupStep` will be removed. If these variants are still used in the database, this will fail.

*/
-- AlterEnum
BEGIN;
CREATE TYPE "ProfileSetupStep_new" AS ENUM ('ADDITIONAL_INFO', 'SOCIAL_PROFILES', 'TALENTS', 'PAYMENT_METHODS', 'VERIFY_SOCIAL_PROFILES', 'COMPLETE');
ALTER TABLE "users" ALTER COLUMN "profileSetupStep" DROP DEFAULT;
ALTER TABLE "users" ALTER COLUMN "profileSetupStep" TYPE "ProfileSetupStep_new" USING ("profileSetupStep"::text::"ProfileSetupStep_new");
ALTER TYPE "ProfileSetupStep" RENAME TO "ProfileSetupStep_old";
ALTER TYPE "ProfileSetupStep_new" RENAME TO "ProfileSetupStep";
DROP TYPE "ProfileSetupStep_old";
ALTER TABLE "users" ALTER COLUMN "profileSetupStep" SET DEFAULT 'ADDITIONAL_INFO';
COMMIT;
