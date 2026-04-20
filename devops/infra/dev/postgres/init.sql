-- Procura dev database initialisation
-- Single database, schema per service
-- Run once on first container start

-- ── Schemas ──────────────────────────────────────────────────
CREATE SCHEMA IF NOT EXISTS catalogue;
CREATE SCHEMA IF NOT EXISTS inventory;
CREATE SCHEMA IF NOT EXISTS orders;
CREATE SCHEMA IF NOT EXISTS reservation;
CREATE SCHEMA IF NOT EXISTS supplier;
CREATE SCHEMA IF NOT EXISTS fulfilment;

-- ── Service users ─────────────────────────────────────────────
-- Each service gets its own user scoped to its schema only

CREATE USER catalogue_user WITH PASSWORD 'catalogue_dev';
GRANT CONNECT ON DATABASE procuradb TO catalogue_user;
GRANT USAGE, CREATE ON SCHEMA catalogue TO catalogue_user;
ALTER USER catalogue_user SET search_path = catalogue;

CREATE USER inventory_user WITH PASSWORD 'inventory_dev';
GRANT CONNECT ON DATABASE procuradb TO inventory_user;
GRANT USAGE, CREATE ON SCHEMA inventory TO inventory_user;
ALTER USER inventory_user SET search_path = inventory;

CREATE USER orders_user WITH PASSWORD 'orders_dev';
GRANT CONNECT ON DATABASE procuradb TO orders_user;
GRANT USAGE, CREATE ON SCHEMA orders TO orders_user;
ALTER USER orders_user SET search_path = orders;

CREATE USER reservation_user WITH PASSWORD 'reservation_dev';
GRANT CONNECT ON DATABASE procuradb TO reservation_user;
GRANT USAGE, CREATE ON SCHEMA reservation TO reservation_user;
ALTER USER reservation_user SET search_path = reservation;

CREATE USER supplier_user WITH PASSWORD 'supplier_dev';
GRANT CONNECT ON DATABASE procuradb TO supplier_user;
GRANT USAGE, CREATE ON SCHEMA supplier TO supplier_user;
ALTER USER supplier_user SET search_path = supplier;

CREATE USER fulfilment_user WITH PASSWORD 'fulfilment_dev';
GRANT CONNECT ON DATABASE procuradb TO fulfilment_user;
GRANT USAGE, CREATE ON SCHEMA fulfilment TO fulfilment_user;
ALTER USER fulfilment_user SET search_path = fulfilment;