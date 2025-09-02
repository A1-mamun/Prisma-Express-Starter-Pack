-- AlterTable
ALTER TABLE "message_attachments" ADD COLUMN     "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
ADD COLUMN     "downloadLink" TEXT,
ADD COLUMN     "fileName" TEXT,
ADD COLUMN     "fileSize" INTEGER,
ADD COLUMN     "googleDriveFileId" TEXT;

-- CreateIndex
CREATE INDEX "message_attachments_googleDriveFileId_idx" ON "message_attachments"("googleDriveFileId");
