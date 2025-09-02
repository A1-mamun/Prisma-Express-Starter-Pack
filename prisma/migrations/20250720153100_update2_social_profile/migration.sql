/*
  Warnings:

  - A unique constraint covering the columns `[platform]` on the table `social_profiles` will be added. If there are existing duplicate values, this will fail.

*/
-- CreateIndex
CREATE UNIQUE INDEX "social_profiles_platform_key" ON "social_profiles"("platform");
