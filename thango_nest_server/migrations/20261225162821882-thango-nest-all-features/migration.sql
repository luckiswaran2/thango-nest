BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "canvas_assignment" (
    "id" bigserial PRIMARY KEY,
    "sessionId" bigint NOT NULL,
    "participantId" bigint NOT NULL,
    "sectionIndex" bigint NOT NULL,
    "sectionX" double precision NOT NULL,
    "sectionY" double precision NOT NULL,
    "sectionWidth" double precision NOT NULL,
    "sectionHeight" double precision NOT NULL,
    "isCompleted" boolean NOT NULL DEFAULT false
);

-- Indexes
CREATE UNIQUE INDEX "canvas_assignment__sessionId__participantId__unique_idx" ON "canvas_assignment" USING btree ("sessionId", "participantId");
CREATE INDEX "canvas_assignment_session_idx" ON "canvas_assignment" USING btree ("sessionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "canvas_session" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'active'::text,
    "promptTitle" text NOT NULL DEFAULT 'Shared Masterpiece'::text,
    "canvasWidth" double precision NOT NULL DEFAULT 1000.0,
    "canvasHeight" double precision NOT NULL DEFAULT 1000.0,
    "gridCols" bigint NOT NULL DEFAULT 2,
    "gridRows" bigint NOT NULL DEFAULT 2,
    "revealEnabled" boolean NOT NULL DEFAULT false,
    "version" bigint NOT NULL DEFAULT 1,
    "startedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "canvas_session_room_idx" ON "canvas_session" USING btree ("roomId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "canvas_stroke" (
    "id" bigserial PRIMARY KEY,
    "sessionId" bigint NOT NULL,
    "participantId" bigint NOT NULL,
    "sectionIndex" bigint NOT NULL,
    "pointsJson" text NOT NULL,
    "strokeColor" bigint NOT NULL,
    "strokeWidth" double precision NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "canvas_stroke_session_idx" ON "canvas_stroke" USING btree ("sessionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "concert_event" (
    "id" bigserial PRIMARY KEY,
    "sessionId" bigint NOT NULL,
    "eventType" text NOT NULL,
    "eventPayload" text NOT NULL,
    "scheduledAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "concert_event_session_idx" ON "concert_event" USING btree ("sessionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "concert_session" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'active'::text,
    "activePattern" text NOT NULL DEFAULT 'wave'::text,
    "activeColor" bigint NOT NULL DEFAULT 4294929226,
    "secondaryColor" bigint NOT NULL DEFAULT 4294948941,
    "intensity" double precision NOT NULL DEFAULT 0.8,
    "beatIntervalMs" bigint NOT NULL DEFAULT 600,
    "startAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "currentSequence" bigint NOT NULL DEFAULT 1,
    "version" bigint NOT NULL DEFAULT 1,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "concert_session_room_idx" ON "concert_session" USING btree ("roomId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "participant" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "nickname" text NOT NULL,
    "role" text NOT NULL,
    "sessionTokenHash" text,
    "isConnected" boolean NOT NULL DEFAULT true,
    "isRemoved" boolean NOT NULL DEFAULT false,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastSeenAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "participant__sessionTokenHash__unique_idx" ON "participant" USING btree ("sessionTokenHash");
CREATE INDEX "participant_room_idx" ON "participant" USING btree ("roomId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quest_clue" (
    "id" bigserial PRIMARY KEY,
    "sessionId" bigint NOT NULL,
    "assignedParticipantId" bigint,
    "clueContent" text NOT NULL,
    "clueOrder" bigint NOT NULL,
    "isRevealed" boolean NOT NULL DEFAULT false
);

-- Indexes
CREATE INDEX "quest_clue_session_idx" ON "quest_clue" USING btree ("sessionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quest_guess" (
    "id" bigserial PRIMARY KEY,
    "sessionId" bigint NOT NULL,
    "participantId" bigint NOT NULL,
    "submittedAnswer" text NOT NULL,
    "isCorrect" boolean NOT NULL,
    "submittedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "quest_guess_session_idx" ON "quest_guess" USING btree ("sessionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quest_session" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'waiting'::text,
    "mysteryTitle" text NOT NULL,
    "mysteryDescription" text NOT NULL,
    "answerHash" text,
    "answerReveal" text,
    "guessesRemaining" bigint NOT NULL DEFAULT 5,
    "isSolved" boolean NOT NULL DEFAULT false,
    "winningParticipantId" bigint,
    "version" bigint NOT NULL DEFAULT 1,
    "startedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "quest_session_room_idx" ON "quest_session" USING btree ("roomId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "room" (
    "id" bigserial PRIMARY KEY,
    "roomCode" text NOT NULL,
    "roomName" text NOT NULL,
    "hostParticipantId" bigint,
    "status" text NOT NULL DEFAULT 'waiting'::text,
    "currentActivity" text NOT NULL DEFAULT 'none'::text,
    "version" bigint NOT NULL DEFAULT 1,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "startedAt" timestamp without time zone,
    "endedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "room__roomCode__unique_idx" ON "room" USING btree ("roomCode");
CREATE INDEX "room_status_idx" ON "room" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "spark_session" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'active'::text,
    "currentOwnerId" bigint,
    "pendingTransferId" bigint,
    "transferCount" bigint NOT NULL DEFAULT 0,
    "version" bigint NOT NULL DEFAULT 1,
    "startedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "spark_session_room_idx" ON "spark_session" USING btree ("roomId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "spark_transfer" (
    "id" bigserial PRIMARY KEY,
    "sessionId" bigint NOT NULL,
    "fromParticipantId" bigint NOT NULL,
    "toParticipantId" bigint NOT NULL,
    "transferStatus" text NOT NULL DEFAULT 'pending'::text,
    "edgeDirection" text NOT NULL DEFAULT 'right'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "resolvedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "spark_transfer_session_idx" ON "spark_transfer" USING btree ("sessionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "tug_input" (
    "id" bigserial PRIMARY KEY,
    "sessionId" bigint NOT NULL,
    "participantId" bigint NOT NULL,
    "team" text NOT NULL,
    "inputStrength" double precision NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "tug_input_session_idx" ON "tug_input" USING btree ("sessionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "tug_session" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'active'::text,
    "teamAScore" double precision NOT NULL DEFAULT 0.0,
    "teamBScore" double precision NOT NULL DEFAULT 0.0,
    "ropePosition" double precision NOT NULL DEFAULT 0.0,
    "ropeVelocity" double precision NOT NULL DEFAULT 0.0,
    "winningTeam" text,
    "version" bigint NOT NULL DEFAULT 1,
    "startedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "tug_session_room_idx" ON "tug_session" USING btree ("roomId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "tug_team_member" (
    "id" bigserial PRIMARY KEY,
    "sessionId" bigint NOT NULL,
    "participantId" bigint NOT NULL,
    "team" text NOT NULL,
    "totalPulls" bigint NOT NULL DEFAULT 0,
    "lastInputAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "tug_team_member__sessionId__participantId__unique_idx" ON "tug_team_member" USING btree ("sessionId", "participantId");
CREATE INDEX "tug_team_member_session_idx" ON "tug_team_member" USING btree ("sessionId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "canvas_assignment"
    ADD CONSTRAINT "canvas_assignment_fk_0"
    FOREIGN KEY("sessionId")
    REFERENCES "canvas_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "canvas_session"
    ADD CONSTRAINT "canvas_session_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "canvas_stroke"
    ADD CONSTRAINT "canvas_stroke_fk_0"
    FOREIGN KEY("sessionId")
    REFERENCES "canvas_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "concert_event"
    ADD CONSTRAINT "concert_event_fk_0"
    FOREIGN KEY("sessionId")
    REFERENCES "concert_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "concert_session"
    ADD CONSTRAINT "concert_session_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "participant"
    ADD CONSTRAINT "participant_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "quest_clue"
    ADD CONSTRAINT "quest_clue_fk_0"
    FOREIGN KEY("sessionId")
    REFERENCES "quest_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "quest_guess"
    ADD CONSTRAINT "quest_guess_fk_0"
    FOREIGN KEY("sessionId")
    REFERENCES "quest_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "quest_session"
    ADD CONSTRAINT "quest_session_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "spark_session"
    ADD CONSTRAINT "spark_session_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "spark_transfer"
    ADD CONSTRAINT "spark_transfer_fk_0"
    FOREIGN KEY("sessionId")
    REFERENCES "spark_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "tug_input"
    ADD CONSTRAINT "tug_input_fk_0"
    FOREIGN KEY("sessionId")
    REFERENCES "tug_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "tug_session"
    ADD CONSTRAINT "tug_session_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "tug_team_member"
    ADD CONSTRAINT "tug_team_member_fk_0"
    FOREIGN KEY("sessionId")
    REFERENCES "tug_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR thango_nest
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('thango_nest', '20261225162821882-thango-nest-all-features', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225162821882-thango-nest-all-features', "timestamp" = now();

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
