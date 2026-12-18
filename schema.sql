-- SmartStock Pro PostgreSQL Schema (Neon / Supabase compatible)

CREATE TABLE IF NOT EXISTS shops (
    id              SERIAL PRIMARY KEY,
    shop_no         VARCHAR(20) UNIQUE NOT NULL,
    name            VARCHAR(150) NOT NULL,
    location        VARCHAR(200) NOT NULL DEFAULT '',
    phone           VARCHAR(40) NOT NULL DEFAULT '',
    email           VARCHAR(150),
    plan            VARCHAR(20) NOT NULL DEFAULT 'aluminium',
    payment_status  VARCHAR(30) NOT NULL DEFAULT 'pending',
    sales_target    NUMERIC(14,2) DEFAULT 15000000,
    shift_float     NUMERIC(14,2) DEFAULT 100000,
    currency        VARCHAR(10) DEFAULT 'UGX',
    created_at      TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS users (
    id              SERIAL PRIMARY KEY,
    shop_id         INT NOT NULL REFERENCES shops(id) ON DELETE CASCADE,
    name            VARCHAR(120) NOT NULL,
    phone           VARCHAR(40) NOT NULL,
    password_hash   TEXT NOT NULL,
    role            VARCHAR(20) NOT NULL CHECK (role IN ('admin','cashier','supplier')),
    is_active       BOOLEAN DEFAULT TRUE,
    created_at      TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (shop_id, phone)
);

CREATE TABLE IF NOT EXISTS products (
    id              SERIAL PRIMARY KEY,
    shop_id         INT NOT NULL REFERENCES shops(id) ON DELETE CASCADE,
    name            VARCHAR(180) NOT NULL,
    barcode         VARCHAR(80) NOT NULL,
    category        VARCHAR(80) DEFAULT 'Groceries',
    cost_price      NUMERIC(14,2) NOT NULL DEFAULT 0,
    selling_price   NUMERIC(14,2) NOT NULL DEFAULT 0,
    stock           INT NOT NULL DEFAULT 0,
    min_stock       INT NOT NULL DEFAULT 5,
    expiry_date     DATE,
    sold_count      INT NOT NULL DEFAULT 0,
    created_at      TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (shop_id, barcode)
);

CREATE TABLE IF NOT EXISTS product_aliases (
    id              SERIAL PRIMARY KEY,
    shop_id         INT NOT NULL REFERENCES shops(id) ON DELETE CASCADE,
    product_id      INT NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    alias_barcode   VARCHAR(80) NOT NULL,
    UNIQUE (shop_id, alias_barcode)
);

CREATE TABLE IF NOT EXISTS transactions (
    id              SERIAL PRIMARY KEY,
    shop_id         INT NOT NULL REFERENCES shops(id) ON DELETE CASCADE,
    tx_code         VARCHAR(40) NOT NULL,
    cashier_id      INT REFERENCES users(id),
    payment_method  VARCHAR(40) DEFAULT 'Cash',
    discount_pct    NUMERIC(5,2) DEFAULT 0,
    vat_amount      NUMERIC(14,2) DEFAULT 0,
    total_amount    NUMERIC(14,2) NOT NULL,
    profit_amount   NUMERIC(14,2) NOT NULL,
    items_json      JSONB NOT NULL,
    created_at      TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS expenditures (
    id              SERIAL PRIMARY KEY,
    shop_id         INT NOT NULL REFERENCES shops(id) ON DELETE CASCADE,
    category        VARCHAR(80) NOT NULL,
    reason          TEXT NOT NULL,
    amount          NUMERIC(14,2) NOT NULL,
    created_at      TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS suppliers (
    id              SERIAL PRIMARY KEY,
    shop_id         INT NOT NULL REFERENCES shops(id) ON DELETE CASCADE,
    name            VARCHAR(150) NOT NULL,
    contact         VARCHAR(100) NOT NULL,
    item_supplied   VARCHAR(200) NOT NULL,
    created_at      TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS customers (
    id              SERIAL PRIMARY KEY,
    shop_id         INT NOT NULL REFERENCES shops(id) ON DELETE CASCADE,
    name            VARCHAR(150) NOT NULL,
    phone           VARCHAR(40) NOT NULL,
    points          INT DEFAULT 0,
    credit_debt     NUMERIC(14,2) DEFAULT 0,
    created_at      TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS messages (
    id              SERIAL PRIMARY KEY,
    shop_id         INT NOT NULL REFERENCES shops(id) ON DELETE CASCADE,
    sender_name     VARCHAR(120) NOT NULL,
    sender_role     VARCHAR(20) NOT NULL,
    body            TEXT NOT NULL,
    created_at      TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS payments (
    id              SERIAL PRIMARY KEY,
    shop_id         INT REFERENCES shops(id) ON DELETE SET NULL,
    provider_ref    VARCHAR(120) UNIQUE NOT NULL,
    plan            VARCHAR(20) NOT NULL,
    amount          NUMERIC(14,2) NOT NULL,
    status          VARCHAR(30) NOT NULL,
    raw_payload     JSONB,
    created_at      TIMESTAMPTZ DEFAULT NOW()
);
