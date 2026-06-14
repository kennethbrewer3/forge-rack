BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "asset" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "description" text,
    "categoryId" bigint,
    "primaryFileId" bigint,
    "previewStatus" text NOT NULL,
    "archiveStatus" text NOT NULL,
    "totalSizeBytes" bigint NOT NULL,
    "viewCount" bigint NOT NULL,
    "lastAccessedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "asset_file" (
    "id" bigserial PRIMARY KEY,
    "assetId" bigint NOT NULL,
    "fileName" text NOT NULL,
    "originalFileName" text NOT NULL,
    "relativePath" text NOT NULL,
    "fileExtension" text NOT NULL,
    "mimeType" text,
    "fileSizeBytes" bigint NOT NULL,
    "checksumSha256" text,
    "fileRole" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "asset_keyword" (
    "id" bigserial PRIMARY KEY,
    "assetId" bigint NOT NULL,
    "keywordId" bigint NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "asset_preview" (
    "id" bigserial PRIMARY KEY,
    "assetId" bigint NOT NULL,
    "previewFileId" bigint,
    "smallThumbnailFileId" bigint,
    "mediumThumbnailFileId" bigint,
    "largeThumbnailFileId" bigint,
    "triangleCount" bigint,
    "vertexCount" bigint,
    "dimensionsX" double precision,
    "dimensionsY" double precision,
    "dimensionsZ" double precision,
    "generatedAt" timestamp without time zone,
    "errorMessage" text
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "background_job" (
    "id" bigserial PRIMARY KEY,
    "jobType" text NOT NULL,
    "assetId" bigint,
    "status" text NOT NULL,
    "priority" bigint NOT NULL,
    "attempts" bigint NOT NULL,
    "maxAttempts" bigint NOT NULL,
    "errorMessage" text,
    "createdAt" timestamp without time zone NOT NULL,
    "startedAt" timestamp without time zone,
    "completedAt" timestamp without time zone
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "category" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "parentId" bigint,
    "sortOrder" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "keyword" (
    "id" bigserial PRIMARY KEY,
    "value" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "upload_session" (
    "id" bigserial PRIMARY KEY,
    "assetId" bigint NOT NULL,
    "fileName" text NOT NULL,
    "totalSizeBytes" bigint NOT NULL,
    "uploadedBytes" bigint NOT NULL,
    "tempPath" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "completedAt" timestamp without time zone
);


--
-- MIGRATION VERSION FOR forge_rack
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('forge_rack', '20260614030549874', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260614030549874', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260129180959368', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129180959368', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260213194423028', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260213194423028', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260129181112269', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129181112269', "timestamp" = now();


COMMIT;
