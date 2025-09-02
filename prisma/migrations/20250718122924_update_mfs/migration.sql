/*
  Warnings:

  - You are about to drop the `MobileFinancialService` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE "MobileFinancialService" DROP CONSTRAINT "MobileFinancialService_userId_fkey";

-- DropTable
DROP TABLE "MobileFinancialService";

-- CreateTable
CREATE TABLE "mf_services" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "platform" "MFSPlatform" NOT NULL,
    "accountNumber" TEXT NOT NULL,

    CONSTRAINT "mf_services_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "mf_services_userId_idx" ON "mf_services"("userId");

-- AddForeignKey
ALTER TABLE "mf_services" ADD CONSTRAINT "mf_services_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;
