/*
  Warnings:

  - You are about to drop the column `serviceId` on the `orders` table. All the data in the column will be lost.

*/
-- CreateEnum
CREATE TYPE "PaymentStatus" AS ENUM ('PENDING', 'PAID');

-- DropForeignKey
ALTER TABLE "orders" DROP CONSTRAINT "orders_serviceId_fkey";

-- DropIndex
DROP INDEX "orders_serviceId_idx";

-- AlterTable
ALTER TABLE "influencer_profiles" ALTER COLUMN "name" DROP DEFAULT;

-- AlterTable
ALTER TABLE "orders" DROP COLUMN "serviceId",
ADD COLUMN     "paymentStatus" "PaymentStatus" NOT NULL DEFAULT 'PENDING';

-- CreateTable
CREATE TABLE "OrderService" (
    "id" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "serviceId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL,
    "expiredIn" INTEGER NOT NULL,
    "scheduleDates" TIMESTAMP(3)[],
    "price" DOUBLE PRECISION NOT NULL,
    "title" TEXT,
    "description" TEXT,
    "documentUrl" TEXT[],

    CONSTRAINT "OrderService_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "OrderService" ADD CONSTRAINT "OrderService_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "orders"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrderService" ADD CONSTRAINT "OrderService_serviceId_fkey" FOREIGN KEY ("serviceId") REFERENCES "services"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
