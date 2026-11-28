CREATE SCHEMA IF NOT EXISTS raw;

CREATE TABLE IF NOT EXISTS raw.sales_lines (
    order_line_id   TEXT PRIMARY KEY,
    order_id        TEXT NOT NULL,
    order_ts        TIMESTAMP NOT NULL,
    customer_id     TEXT NOT NULL,
    customer_name   TEXT NOT NULL,
    customer_segment TEXT NOT NULL,
    customer_city   TEXT NOT NULL,
    store_id        TEXT NOT NULL,
    store_name      TEXT NOT NULL,
    store_city      TEXT NOT NULL,
    product_id      TEXT NOT NULL,
    product_name    TEXT NOT NULL,
    category        TEXT NOT NULL,
    subcategory     TEXT NOT NULL,
    quantity        INTEGER NOT NULL CHECK (quantity > 0),
    unit_price      NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    unit_cost       NUMERIC(12, 2) NOT NULL CHECK (unit_cost >= 0),
    discount_pct    NUMERIC(6, 4) NOT NULL DEFAULT 0 CHECK (discount_pct >= 0 AND discount_pct <= 1),
    payment_method  TEXT NOT NULL
);

COMMENT ON TABLE raw.sales_lines IS 'Synthetic source extract. Grain: one row per order line.';
