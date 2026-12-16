
CREATE TABLE "accounts" (
    "id" BIGSERIAL PRIMARY KEY,
    "owner" VARCHAR NOT NULL,
    "balance" BIGINT NOT NULL,
    "currency" VARCHAR NOT NULL,
    "created_at" TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE "entries" (
    "id" BIGSERIAL PRIMARY KEY,
    "account_id" BIGINT NOT NULL,
    "amount" BIGINT NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE "transfers" (
    "id" BIGSERIAL PRIMARY KEY,
    "from_account_id" BIGINT NOT NULL,
    "to_account_id" BIGINT NOT NULL,
    "body" TEXT,
    "amount" BIGINT NOT NULL CHECK ("amount" > 0),
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX ON "accounts" ("owner");

CREATE INDEX ON "entries" ("account_id");

CREATE INDEX ON "transfers" ("from_account_id");

CREATE INDEX ON "transfers" ("to_account_id");

CREATE INDEX ON "transfers" ("from_account_id", "to_account_id");

COMMENT ON COLUMN "entries"."amount"
IS 'Can be negative or positive';

COMMENT ON COLUMN "transfers"."body"
IS 'Content of the transfer';

COMMENT ON COLUMN "transfers"."amount"
IS 'Must be positive';

ALTER TABLE "entries"
ADD FOREIGN KEY ("account_id")
REFERENCES "accounts" ("id")
DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "transfers"
ADD FOREIGN KEY ("from_account_id")
REFERENCES "accounts" ("id")
DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "transfers"
ADD FOREIGN KEY ("to_account_id")
REFERENCES "accounts" ("id")
DEFERRABLE INITIALLY IMMEDIATE;
