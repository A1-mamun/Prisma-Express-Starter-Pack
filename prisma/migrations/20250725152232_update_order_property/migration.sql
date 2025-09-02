/*
  Warnings:

  - You are about to drop the column `price` on the `OrderService` table. All the data in the column will be lost.
  - You are about to drop the column `deliveryDate` on the `orders` table. All the data in the column will be lost.
  - You are about to drop the column `price` on the `orders` table. All the data in the column will be lost.
  - You are about to drop the column `cost` on the `services` table. All the data in the column will be lost.
  - Added the required column `amount` to the `OrderService` table without a default value. This is not possible if the table is not empty.
  - Added the required column `amount` to the `orders` table without a default value. This is not possible if the table is not empty.
  - Added the required column `amount` to the `services` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE "OrderService" DROP COLUMN "price",
ADD COLUMN     "amount" DOUBLE PRECISION NOT NULL;

-- AlterTable
ALTER TABLE "orders" DROP COLUMN "deliveryDate",
DROP COLUMN "price",
ADD COLUMN     "amount" DOUBLE PRECISION NOT NULL;

-- AlterTable
ALTER TABLE "services" DROP COLUMN "cost",
ADD COLUMN     "amount" DOUBLE PRECISION NOT NULL;
