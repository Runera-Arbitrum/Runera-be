-- AlterEnum
-- This migration adds more than one value to an enum.
-- With PostgreSQL versions 11 and earlier, this is not possible
-- in a single migration. This can be worked around by creating
-- multiple migrations, each migration adding only one value to
-- the enum.


ALTER TYPE "RejectReason" ADD VALUE 'ERR_DISTANCE_BELOW_MINIMUM';
ALTER TYPE "RejectReason" ADD VALUE 'ERR_PACE_TOO_SLOW';

-- AlterTable
ALTER TABLE "EventParticipation" ADD COLUMN     "distanceCovered" INTEGER NOT NULL DEFAULT 0;
