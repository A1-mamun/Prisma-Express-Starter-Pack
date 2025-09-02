-- DropForeignKey
ALTER TABLE "SocialProfileOtp" DROP CONSTRAINT "SocialProfileOtp_influencerId_fkey";

-- AddForeignKey
ALTER TABLE "SocialProfileOtp" ADD CONSTRAINT "SocialProfileOtp_influencerId_fkey" FOREIGN KEY ("influencerId") REFERENCES "influencer_profiles"("id") ON DELETE CASCADE ON UPDATE CASCADE;
