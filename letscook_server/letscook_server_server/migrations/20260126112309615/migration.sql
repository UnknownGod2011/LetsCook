BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ai_recipe_requests" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "prompt" text NOT NULL,
    "ingredients" json,
    "dietaryRestrictions" json,
    "cuisine" text,
    "difficulty" text,
    "maxDuration" bigint,
    "servings" bigint,
    "createdAt" timestamp without time zone NOT NULL,
    "status" text NOT NULL,
    "generatedRecipeId" bigint,
    "errorMessage" text
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "comments" (
    "id" bigserial PRIMARY KEY,
    "authorId" bigint NOT NULL,
    "postId" bigint,
    "recipeId" bigint,
    "parentCommentId" bigint,
    "content" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "isActive" boolean NOT NULL,
    "likesCount" bigint NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "community_posts" (
    "id" bigserial PRIMARY KEY,
    "authorId" bigint NOT NULL,
    "recipeId" bigint,
    "title" text NOT NULL,
    "content" text,
    "imageUrl" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "isActive" boolean NOT NULL,
    "likesCount" bigint NOT NULL,
    "commentsCount" bigint NOT NULL,
    "sharesCount" bigint NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "recipes" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "imageUrl" text,
    "ingredients" json NOT NULL,
    "steps" json NOT NULL,
    "nutritionalInfo" json,
    "cuisine" text NOT NULL,
    "difficulty" text NOT NULL,
    "durationMinutes" bigint NOT NULL,
    "servings" bigint NOT NULL,
    "tags" json NOT NULL,
    "rating" double precision NOT NULL,
    "ratingCount" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "source" text NOT NULL,
    "authorId" bigint,
    "authorName" text,
    "isPublic" boolean NOT NULL,
    "isActive" boolean NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_interactions" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "targetId" bigint NOT NULL,
    "targetType" text NOT NULL,
    "type" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "metadata" json
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "users" (
    "id" bigserial PRIMARY KEY,
    "email" text NOT NULL,
    "name" text NOT NULL,
    "profileImageUrl" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "isActive" boolean NOT NULL,
    "preferences" json,
    "subscriptionStatus" text NOT NULL
);


--
-- MIGRATION VERSION FOR letscook_server
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('letscook_server', '20260126112309615', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260126112309615', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20251208110333922-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110333922-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260109031533194', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260109031533194', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20251208110412389-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110412389-v3-0-0', "timestamp" = now();


COMMIT;
