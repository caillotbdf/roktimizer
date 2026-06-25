-- CreateTable
CREATE TABLE "User" (
    "id" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Commander" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "rarity" TEXT NOT NULL,
    "troopTypes" TEXT[],
    "roles" TEXT[],

    CONSTRAINT "Commander_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Equipment" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slot" TEXT NOT NULL,
    "rarity" TEXT NOT NULL,

    CONSTRAINT "Equipment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Accessory" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "rarity" TEXT NOT NULL,

    CONSTRAINT "Accessory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Gear" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "rarity" TEXT NOT NULL,
    "bonuses" JSONB NOT NULL,
    "conflictsWith" TEXT[],

    CONSTRAINT "Gear_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UserCommander" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "commanderId" TEXT NOT NULL,
    "unlocked" BOOLEAN NOT NULL DEFAULT false,
    "level" INTEGER NOT NULL DEFAULT 1,
    "stars" INTEGER NOT NULL DEFAULT 0,
    "skills" JSONB NOT NULL,

    CONSTRAINT "UserCommander_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UserEquipment" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "equipmentId" TEXT NOT NULL,
    "upgradeLevel" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "UserEquipment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UserAccessory" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "accessoryId" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "UserAccessory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UserGear" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "gearId" TEXT NOT NULL,

    CONSTRAINT "UserGear_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "March" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "slot" INTEGER NOT NULL,

    CONSTRAINT "March_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MarchAssignment" (
    "id" TEXT NOT NULL,
    "marchId" TEXT NOT NULL,
    "userCommanderId" TEXT,
    "userEquipmentId" TEXT,
    "userAccessoryId" TEXT,
    "userGearId" TEXT,
    "position" INTEGER NOT NULL,

    CONSTRAINT "MarchAssignment_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Commander_name_key" ON "Commander"("name");

-- CreateIndex
CREATE UNIQUE INDEX "Equipment_name_key" ON "Equipment"("name");

-- CreateIndex
CREATE UNIQUE INDEX "Accessory_name_key" ON "Accessory"("name");

-- CreateIndex
CREATE UNIQUE INDEX "Gear_name_key" ON "Gear"("name");

-- CreateIndex
CREATE UNIQUE INDEX "UserCommander_userId_commanderId_key" ON "UserCommander"("userId", "commanderId");

-- CreateIndex
CREATE UNIQUE INDEX "UserEquipment_userId_equipmentId_key" ON "UserEquipment"("userId", "equipmentId");

-- CreateIndex
CREATE UNIQUE INDEX "UserAccessory_userId_accessoryId_key" ON "UserAccessory"("userId", "accessoryId");

-- CreateIndex
CREATE UNIQUE INDEX "UserGear_userId_gearId_key" ON "UserGear"("userId", "gearId");

-- CreateIndex
CREATE UNIQUE INDEX "March_userId_slot_key" ON "March"("userId", "slot");

-- AddForeignKey
ALTER TABLE "UserCommander" ADD CONSTRAINT "UserCommander_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserCommander" ADD CONSTRAINT "UserCommander_commanderId_fkey" FOREIGN KEY ("commanderId") REFERENCES "Commander"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserEquipment" ADD CONSTRAINT "UserEquipment_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserEquipment" ADD CONSTRAINT "UserEquipment_equipmentId_fkey" FOREIGN KEY ("equipmentId") REFERENCES "Equipment"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserAccessory" ADD CONSTRAINT "UserAccessory_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserAccessory" ADD CONSTRAINT "UserAccessory_accessoryId_fkey" FOREIGN KEY ("accessoryId") REFERENCES "Accessory"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserGear" ADD CONSTRAINT "UserGear_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserGear" ADD CONSTRAINT "UserGear_gearId_fkey" FOREIGN KEY ("gearId") REFERENCES "Gear"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "March" ADD CONSTRAINT "March_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MarchAssignment" ADD CONSTRAINT "MarchAssignment_marchId_fkey" FOREIGN KEY ("marchId") REFERENCES "March"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MarchAssignment" ADD CONSTRAINT "MarchAssignment_userCommanderId_fkey" FOREIGN KEY ("userCommanderId") REFERENCES "UserCommander"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MarchAssignment" ADD CONSTRAINT "MarchAssignment_userEquipmentId_fkey" FOREIGN KEY ("userEquipmentId") REFERENCES "UserEquipment"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MarchAssignment" ADD CONSTRAINT "MarchAssignment_userAccessoryId_fkey" FOREIGN KEY ("userAccessoryId") REFERENCES "UserAccessory"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MarchAssignment" ADD CONSTRAINT "MarchAssignment_userGearId_fkey" FOREIGN KEY ("userGearId") REFERENCES "UserGear"("id") ON DELETE SET NULL ON UPDATE CASCADE;
