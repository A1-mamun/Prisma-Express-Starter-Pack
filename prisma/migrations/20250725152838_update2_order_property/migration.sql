/*
  Warnings:

  - You are about to drop the column `amount` on the `OrderService` table. All the data in the column will be lost.
  - Added the required column `totalAmount` to the `OrderService` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE "OrderService" DROP COLUMN "amount",
ADD COLUMN     "totalAmount" DOUBLE PRECISION NOT NULL;
