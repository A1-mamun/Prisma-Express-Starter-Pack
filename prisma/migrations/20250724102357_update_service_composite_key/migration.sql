/*
  Warnings:

  - A unique constraint covering the columns `[profileId,serviceType,duration,description]` on the table `services` will be added. If there are existing duplicate values, this will fail.

*/
-- CreateIndex
CREATE UNIQUE INDEX "services_profileId_serviceType_duration_description_key" ON "services"("profileId", "serviceType", "duration", "description");
