BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus_signal" (
    "id" bigserial PRIMARY KEY,
    "zoneId" bigint NOT NULL,
    "zoneName" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "category" text NOT NULL,
    "authorUserId" uuid,
    "authorName" text NOT NULL,
    "boostCount" bigint NOT NULL DEFAULT 0,
    "rsvpCount" bigint NOT NULL DEFAULT 0,
    "spotsLeft" bigint,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "isActive" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE INDEX "campus_signal_zone_idx" ON "campus_signal" USING btree ("zoneId");
CREATE INDEX "campus_signal_active_idx" ON "campus_signal" USING btree ("isActive");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "campus_zone" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "buildingCode" text NOT NULL,
    "category" text NOT NULL,
    "crowdLevel" bigint NOT NULL,
    "noiseLevel" text NOT NULL,
    "seatsAvailable" bigint NOT NULL,
    "powerOutlets" boolean NOT NULL,
    "activeCheckIns" bigint NOT NULL DEFAULT 0,
    "vibeSummary" text NOT NULL,
    "latitudeOffset" double precision NOT NULL,
    "longitudeOffset" double precision NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "campus_zone_code_idx" ON "campus_zone" USING btree ("buildingCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "signal_reaction" (
    "id" bigserial PRIMARY KEY,
    "signalId" bigint NOT NULL,
    "actorKey" text NOT NULL,
    "reactionType" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "signal_reaction_unique_idx" ON "signal_reaction" USING btree ("signalId", "actorKey", "reactionType");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "zone_checkin" (
    "id" bigserial PRIMARY KEY,
    "zoneId" bigint NOT NULL,
    "userId" uuid,
    "userName" text NOT NULL,
    "crowdEstimate" bigint NOT NULL,
    "noiseLevel" text NOT NULL,
    "note" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "zone_checkin_zone_idx" ON "zone_checkin" USING btree ("zoneId");
CREATE INDEX "zone_checkin_created_idx" ON "zone_checkin" USING btree ("createdAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "campus_signal"
    ADD CONSTRAINT "campus_signal_fk_0"
    FOREIGN KEY("zoneId")
    REFERENCES "campus_zone"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "signal_reaction"
    ADD CONSTRAINT "signal_reaction_fk_0"
    FOREIGN KEY("signalId")
    REFERENCES "campus_signal"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "zone_checkin"
    ADD CONSTRAINT "zone_checkin_fk_0"
    FOREIGN KEY("zoneId")
    REFERENCES "campus_zone"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR campus_pulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('campus_pulse', '20261216165534807-campus-pulse-models', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216165534807-campus-pulse-models', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
