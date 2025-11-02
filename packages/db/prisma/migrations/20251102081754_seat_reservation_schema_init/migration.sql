-- CreateTable
CREATE TABLE "Trip" (
    "id" TEXT NOT NULL,

    CONSTRAINT "Trip_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CarInstance" (
    "id" TEXT NOT NULL,
    "number" INTEGER NOT NULL,
    "typeId" TEXT NOT NULL,
    "tripId" TEXT NOT NULL,

    CONSTRAINT "CarInstance_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Seat" (
    "id" TEXT NOT NULL,
    "floor" SMALLINT NOT NULL,
    "row" SMALLINT NOT NULL,
    "column" SMALLINT NOT NULL,
    "rotation" SMALLINT NOT NULL,
    "carId" TEXT NOT NULL,

    CONSTRAINT "Seat_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SeatReservation" (
    "id" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "seatId" TEXT NOT NULL,
    "groupId" TEXT NOT NULL,
    "boardingStopId" TEXT NOT NULL,
    "alightingStopId" TEXT NOT NULL,

    CONSTRAINT "SeatReservation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SeatReservationGroup" (
    "id" TEXT NOT NULL,

    CONSTRAINT "SeatReservationGroup_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CarType" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "CarType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Station" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "location" TEXT NOT NULL,

    CONSTRAINT "Station_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Stop" (
    "id" TEXT NOT NULL,
    "order" SMALLINT NOT NULL,
    "arrivesAt" TIMESTAMPTZ NOT NULL,
    "departuresAt" TIMESTAMPTZ NOT NULL,
    "tripId" TEXT NOT NULL,
    "stationId" TEXT NOT NULL,

    CONSTRAINT "Stop_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "CarInstance_tripId_number_key" ON "CarInstance"("tripId", "number");

-- CreateIndex
CREATE UNIQUE INDEX "Seat_carId_floor_row_column_key" ON "Seat"("carId", "floor", "row", "column");

-- CreateIndex
CREATE UNIQUE INDEX "SeatReservation_boardingStopId_alightingStopId_seatId_key" ON "SeatReservation"("boardingStopId", "alightingStopId", "seatId");

-- AddForeignKey
ALTER TABLE "CarInstance" ADD CONSTRAINT "CarInstance_typeId_fkey" FOREIGN KEY ("typeId") REFERENCES "CarType"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CarInstance" ADD CONSTRAINT "CarInstance_tripId_fkey" FOREIGN KEY ("tripId") REFERENCES "Trip"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Seat" ADD CONSTRAINT "Seat_carId_fkey" FOREIGN KEY ("carId") REFERENCES "CarInstance"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SeatReservation" ADD CONSTRAINT "SeatReservation_seatId_fkey" FOREIGN KEY ("seatId") REFERENCES "Seat"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SeatReservation" ADD CONSTRAINT "SeatReservation_groupId_fkey" FOREIGN KEY ("groupId") REFERENCES "SeatReservationGroup"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SeatReservation" ADD CONSTRAINT "SeatReservation_boardingStopId_fkey" FOREIGN KEY ("boardingStopId") REFERENCES "Stop"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SeatReservation" ADD CONSTRAINT "SeatReservation_alightingStopId_fkey" FOREIGN KEY ("alightingStopId") REFERENCES "Stop"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Stop" ADD CONSTRAINT "Stop_tripId_fkey" FOREIGN KEY ("tripId") REFERENCES "Trip"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Stop" ADD CONSTRAINT "Stop_stationId_fkey" FOREIGN KEY ("stationId") REFERENCES "Station"("id") ON DELETE CASCADE ON UPDATE CASCADE;
