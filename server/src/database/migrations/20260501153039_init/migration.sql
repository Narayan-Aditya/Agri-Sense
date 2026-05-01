-- CreateTable
CREATE TABLE "User" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "phone_number" TEXT NOT NULL,
    "email" TEXT,
    "password_hash" TEXT,
    "name" TEXT,
    "language_preference" TEXT NOT NULL DEFAULT 'en',
    "created_at" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "pin_code" TEXT,
    "city" TEXT,
    "state" TEXT,
    "constituency" TEXT,
    "gram_panchayat" TEXT,
    "otp_code" TEXT,
    "otp_expires_at" DATETIME
);

-- CreateTable
CREATE TABLE "Farm" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "user_id" INTEGER NOT NULL,
    "farm_name" TEXT,
    "area_acres" REAL DEFAULT 0,
    "area_unit" TEXT NOT NULL DEFAULT 'acres',
    "village" TEXT,
    "district" TEXT,
    "state" TEXT,
    "location_lat" REAL NOT NULL DEFAULT 0,
    "location_lon" REAL NOT NULL DEFAULT 0,
    "soil_type" TEXT,
    "soil_ph" REAL DEFAULT 0,
    "organic_carbon" REAL DEFAULT 0,
    "n_level" REAL DEFAULT 0,
    "p_level" REAL DEFAULT 0,
    "k_level" REAL DEFAULT 0,
    "drainage_condition" TEXT,
    "soil_test_report_url" TEXT,
    "irrigation_source" TEXT,
    "irrigation_system" TEXT,
    "water_availability" TEXT,
    "previous_crops" TEXT DEFAULT '[]',
    "rotation_pattern" TEXT,
    "primary_goal" TEXT,
    "challenges" TEXT,
    "preferred_language" TEXT,
    "photos" TEXT DEFAULT '[]',
    "livestock" TEXT DEFAULT '[]',
    "equipment" TEXT DEFAULT '[]',
    CONSTRAINT "Farm_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "User" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "CropCycle" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "farm_id" INTEGER NOT NULL,
    "crop_name" TEXT NOT NULL,
    "variety" TEXT,
    "stage" TEXT,
    "sowing_date" DATETIME NOT NULL,
    "expected_harvest_date" DATETIME,
    "seed_source" TEXT,
    "status" TEXT NOT NULL DEFAULT 'active',
    "created_at" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "CropCycle_farm_id_fkey" FOREIGN KEY ("farm_id") REFERENCES "Farm" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Activity" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "crop_cycle_id" INTEGER NOT NULL,
    "activity_type" TEXT NOT NULL,
    "date" DATETIME NOT NULL,
    "notes" TEXT,
    "data" TEXT DEFAULT '{}',
    CONSTRAINT "Activity_crop_cycle_id_fkey" FOREIGN KEY ("crop_cycle_id") REFERENCES "CropCycle" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Task" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "farm_id" INTEGER NOT NULL,
    "title" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "due_date" DATETIME,
    "created_at" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completed_at" DATETIME,
    CONSTRAINT "Task_farm_id_fkey" FOREIGN KEY ("farm_id") REFERENCES "Farm" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "FarmMetrics" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "farm_id" INTEGER NOT NULL,
    "yield_forecast" INTEGER,
    "pest_risk" TEXT,
    "water_requirement" TEXT,
    "updated_at" DATETIME NOT NULL,
    CONSTRAINT "FarmMetrics_farm_id_fkey" FOREIGN KEY ("farm_id") REFERENCES "Farm" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "AdvisoryRule" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "crop_name" TEXT,
    "trigger_event" TEXT NOT NULL,
    "conditions" TEXT NOT NULL DEFAULT '{}',
    "recommendation_key" TEXT NOT NULL,
    "priority" INTEGER NOT NULL DEFAULT 0
);

-- CreateTable
CREATE TABLE "Alert" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "user_id" INTEGER NOT NULL,
    "alert_type" TEXT NOT NULL,
    "content_key" TEXT NOT NULL,
    "content_text" TEXT,
    "is_read" BOOLEAN NOT NULL DEFAULT false,
    "created_at" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "Alert_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "User" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Admin" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "email" TEXT NOT NULL,
    "username" TEXT,
    "name" TEXT,
    "password_hash" TEXT NOT NULL,
    "role" TEXT NOT NULL DEFAULT 'admin',
    "created_at" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- CreateTable
CREATE TABLE "Scheme" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "eligibility" TEXT,
    "link" TEXT,
    "image_url" TEXT,
    "target_state" TEXT,
    "target_city" TEXT,
    "target_constituency" TEXT,
    "start_date" DATETIME,
    "end_date" DATETIME,
    "active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- CreateTable
CREATE TABLE "Grievance" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "user_id" INTEGER NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "category" TEXT,
    "status" TEXT NOT NULL DEFAULT 'open',
    "created_at" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" DATETIME NOT NULL,
    CONSTRAINT "Grievance_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "User" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateIndex
CREATE UNIQUE INDEX "User_phone_number_key" ON "User"("phone_number");

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE INDEX "User_pin_code_idx" ON "User"("pin_code");

-- CreateIndex
CREATE INDEX "User_city_idx" ON "User"("city");

-- CreateIndex
CREATE INDEX "User_state_idx" ON "User"("state");

-- CreateIndex
CREATE INDEX "User_constituency_idx" ON "User"("constituency");

-- CreateIndex
CREATE INDEX "Farm_user_id_idx" ON "Farm"("user_id");

-- CreateIndex
CREATE INDEX "Task_farm_id_idx" ON "Task"("farm_id");

-- CreateIndex
CREATE INDEX "Task_status_idx" ON "Task"("status");

-- CreateIndex
CREATE UNIQUE INDEX "FarmMetrics_farm_id_key" ON "FarmMetrics"("farm_id");

-- CreateIndex
CREATE UNIQUE INDEX "Admin_email_key" ON "Admin"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Admin_username_key" ON "Admin"("username");

-- CreateIndex
CREATE INDEX "Grievance_user_id_idx" ON "Grievance"("user_id");

-- CreateIndex
CREATE INDEX "Grievance_status_idx" ON "Grievance"("status");
