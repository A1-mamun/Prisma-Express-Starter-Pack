-- CreateTable
CREATE TABLE "SocialProfileOtp" (
    "id" TEXT NOT NULL,
    "influencerId" TEXT NOT NULL,
    "platform" "PlatformType" NOT NULL,
    "otp" TEXT NOT NULL,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "SocialProfileOtp_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "SocialProfileOtp_influencerId_platform_key" ON "SocialProfileOtp"("influencerId", "platform");

-- AddForeignKey
ALTER TABLE "SocialProfileOtp" ADD CONSTRAINT "SocialProfileOtp_influencerId_fkey" FOREIGN KEY ("influencerId") REFERENCES "influencer_profiles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
