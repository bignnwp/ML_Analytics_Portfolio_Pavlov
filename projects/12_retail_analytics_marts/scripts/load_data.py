#!/usr/bin/env python3
"""Load the generated CSV into the raw PostgreSQL schema."""
from __future__ import annotations

import argparse
import csv
import os
import sys
import time
from pathlib import Path

import psycopg

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_CSV = ROOT / "data" / "raw" / "sales_lines.csv"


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
COLUMNS = [
    "order_line_id", "order_id", "order_ts", "customer_id", "customer_name",
    "customer_segment", "customer_city", "store_id", "store_name", "store_city",
    "product_id", "product_name", "category", "subcategory", "quantity",
    "unit_price", "unit_cost", "discount_pct", "payment_method",
]
INSERT_SQL = f"INSERT INTO raw.sales_lines ({', '.join(COLUMNS)}) VALUES ({', '.join(['%s'] * len(COLUMNS))})"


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
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--csv", type=Path, default=DEFAULT_CSV)
    parser.add_argument("--batch-size", type=int, default=1000)
    args = parser.parse_args()
    if not args.csv.exists():
        raise FileNotFoundError(f"CSV not found: {args.csv}. Run scripts/generate_data.py first.")
    if args.batch_size <= 0:
        parser.error("--batch-size must be positive")

    load_local_env()
    conn = connect_with_retry()
    loaded = 0
    try:
        with conn.cursor() as cur:
            cur.execute("TRUNCATE TABLE raw.sales_lines")
            batch = []
            with args.csv.open("r", newline="", encoding="utf-8-sig") as file:
                reader = csv.DictReader(file)
                missing = set(COLUMNS) - set(reader.fieldnames or [])
                if missing:
                    raise ValueError(f"CSV is missing columns: {sorted(missing)}")
                for row in reader:
                    batch.append(tuple(row[column] for column in COLUMNS))
                    if len(batch) >= args.batch_size:
                        cur.executemany(INSERT_SQL, batch)
                        loaded += len(batch)
                        batch.clear()
                if batch:
                    cur.executemany(INSERT_SQL, batch)
                    loaded += len(batch)
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()

    print(f"Loaded {loaded:,} rows into raw.sales_lines")


if __name__ == "__main__":
    main()
