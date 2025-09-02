-- AlterTable
ALTER TABLE "social_profiles" ALTER COLUMN "handle" DROP NOT NULL,
ALTER COLUMN "follower" SET DEFAULT 0;
