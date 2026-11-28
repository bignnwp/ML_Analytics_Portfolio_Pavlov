#!/usr/bin/env python3
"""Create the raw schema and source table (idempotent)."""
from __future__ import annotations

import os
import time
import sys
from pathlib import Path

import psycopg

ROOT = Path(__file__).resolve().parents[1]


def load_local_env() -> None:
    """Read a simple KEY=VALUE .env file without extra dependencies."""
    env_path = ROOT / ".env"
    if not env_path.exists():
        return
    for raw_line in env_path.read_text(encoding="utf-8").splitlines():
        line = raw_line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        os.environ.setdefault(key.strip(), value.strip().strip("'\""))


def connect_with_retry():
    config = {
        "host": os.getenv("PGHOST", "localhost"),
        "port": int(os.getenv("PGPORT", "5432")),
        "dbname": os.getenv("POSTGRES_DB", "retail_analytics"),
        "user": os.getenv("POSTGRES_USER", "retail_user"),
        "password": os.getenv("POSTGRES_PASSWORD", "retail_local_only"),
        "connect_timeout": 3,
    }
    last_error = None
    for attempt in range(1, 31):
        try:
            return psycopg.connect(**config)
        except psycopg.OperationalError as exc:
            last_error = exc
            print(f"Waiting for PostgreSQL ({attempt}/30)...", file=sys.stderr)
            time.sleep(2)
    raise RuntimeError(f"Could not connect to PostgreSQL: {last_error}")


def main() -> None:
    load_local_env()
    conn = connect_with_retry()
    try:
        with conn.cursor() as cur:
            cur.execute("CREATE SCHEMA IF NOT EXISTS raw")
            cur.execute("""
                CREATE TABLE IF NOT EXISTS raw.sales_lines (
                    order_line_id TEXT PRIMARY KEY,
                    order_id TEXT NOT NULL,
                    order_ts TIMESTAMP NOT NULL,
                    customer_id TEXT NOT NULL,
                    customer_name TEXT NOT NULL,
                    customer_segment TEXT NOT NULL,
                    customer_city TEXT NOT NULL,
                    store_id TEXT NOT NULL,
                    store_name TEXT NOT NULL,
                    store_city TEXT NOT NULL,
                    product_id TEXT NOT NULL,
                    product_name TEXT NOT NULL,
                    category TEXT NOT NULL,
                    subcategory TEXT NOT NULL,
                    quantity INTEGER NOT NULL CHECK (quantity > 0),
                    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
                    unit_cost NUMERIC(12, 2) NOT NULL CHECK (unit_cost >= 0),
                    discount_pct NUMERIC(6, 4) NOT NULL DEFAULT 0 CHECK (discount_pct >= 0 AND discount_pct <= 1),
                    payment_method TEXT NOT NULL
                )
            """)
            cur.execute("COMMENT ON TABLE raw.sales_lines IS 'Synthetic source extract. Grain: one row per order line.'")
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()
    print("Raw schema is ready: raw.sales_lines")


if __name__ == "__main__":
    main()
