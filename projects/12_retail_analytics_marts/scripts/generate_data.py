#!/usr/bin/env python3
"""Generate deterministic synthetic retail order-line data for the portfolio demo."""
from __future__ import annotations

import argparse
import csv
import random
from datetime import date, datetime, time, timedelta
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_OUTPUT = ROOT / "data" / "raw" / "sales_lines.csv"
RNG_SEED = 20261116

CITIES = ["Москва", "Санкт-Петербург", "Казань", "Нижний Новгород"]
STORES = [
    ("S001", "Центральный", "Москва"),
    ("S002", "Северный", "Москва"),
    ("S003", "Невский", "Санкт-Петербург"),
    ("S004", "Петроградский", "Санкт-Петербург"),
    ("S005", "Казанский", "Казань"),
    ("S006", "Приволжский", "Казань"),
    ("S007", "Волжский", "Нижний Новгород"),
    ("S008", "Нагорный", "Нижний Новгород"),
]
FIRST_NAMES = ["Александр", "Михаил", "Артём", "Иван", "Дмитрий", "Максим", "Анна", "Мария", "Елена", "Ольга", "Ирина", "София", "Полина", "Дарья"]
LAST_NAMES = ["Иванов", "Петров", "Смирнов", "Кузнецов", "Попов", "Соколов", "Морозова", "Волкова", "Лебедева", "Новикова", "Фёдорова", "Павлова"]
CATEGORIES = {
    "Бакалея": {"Крупы": (45, 110), "Макароны": (55, 130), "Консервы": (70, 190)},
    "Молочные продукты": {"Молоко": (75, 120), "Сыры": (180, 520), "Йогурты": (45, 130)},
    "Овощи и фрукты": {"Овощи": (50, 180), "Фрукты": (80, 260), "Ягоды": (140, 420)},
    "Напитки": {"Вода": (35, 90), "Соки": (70, 180), "Кофе и чай": (120, 480)},
    "Бытовая химия": {"Стирка": (180, 650), "Уборка": (90, 320), "Для посуды": (70, 250)},
    "Косметика": {"Уход": (130, 520), "Гигиена": (60, 240), "Волосы": (110, 390)},
    "Мясо и рыба": {"Птица": (220, 520), "Мясо": (280, 780), "Рыба": (260, 920)},
    "Заморозка": {"Овощные смеси": (90, 240), "Полуфабрикаты": (150, 450), "Мороженое": (90, 260)},
}
PAYMENT_METHODS = ["Банковская карта", "СБП", "Наличные", "Онлайн"]
FIELDS = [
    "order_line_id", "order_id", "order_ts", "customer_id", "customer_name",
    "customer_segment", "customer_city", "store_id", "store_name", "store_city",
    "product_id", "product_name", "category", "subcategory", "quantity",
    "unit_price", "unit_cost", "discount_pct", "payment_method",
]


def build_catalog(rng: random.Random, size: int = 120) -> list[dict[str, object]]:
    options: list[tuple[str, str, int, int]] = []
    for category, subcategories in CATEGORIES.items():
        for subcategory, (low, high) in subcategories.items():
            options.append((category, subcategory, low, high))

    catalog = []
    for idx in range(1, size + 1):
        category, subcategory, low, high = options[(idx - 1) % len(options)]
        price = round(rng.uniform(low, high), 2)
        cost = round(price * rng.uniform(0.52, 0.78), 2)
        catalog.append({
            "product_id": f"P{idx:04d}",
            "product_name": f"{subcategory} {idx:03d}",
            "category": category,
            "subcategory": subcategory,
            "base_price": price,
            "unit_cost": cost,
        })
    return catalog


def generate(output: Path, orders_count: int, seed: int) -> int:
    rng = random.Random(seed)
    start = date(2025, 1, 1)
    end = date(2026, 6, 30)
    days = (end - start).days + 1

    customers = []
    segment_weights = [("Стандарт", 0.64), ("Премиум", 0.18), ("Новый", 0.14), ("Корпоративный", 0.04)]
    for idx in range(1, 1201):
        city = rng.choice(CITIES)
        segment = rng.choices([x[0] for x in segment_weights], weights=[x[1] for x in segment_weights], k=1)[0]
        customers.append({
            "customer_id": f"C{idx:05d}",
            "customer_name": f"{rng.choice(FIRST_NAMES)} {rng.choice(LAST_NAMES)}",
            "customer_segment": segment,
            "customer_city": city,
        })

    stores_by_city: dict[str, list[tuple[str, str, str]]] = {}
    for store in STORES:
        stores_by_city.setdefault(store[2], []).append(store)

    catalog = build_catalog(rng)
    rows: list[dict[str, object]] = []
    line_number = 1

    for order_number in range(1, orders_count + 1):
        customer = rng.choice(customers)
        city = str(customer["customer_city"])
        store_id, store_name, store_city = rng.choice(stores_by_city[city])
        order_day = start + timedelta(days=rng.randrange(days))
        order_time = time(hour=rng.randint(8, 21), minute=rng.choice([0, 10, 15, 20, 30, 40, 45, 50]))
        order_ts = datetime.combine(order_day, order_time)
        order_id = f"O{order_number:07d}"
        payment = rng.choices(PAYMENT_METHODS, weights=[0.48, 0.25, 0.12, 0.15], k=1)[0]
        line_count = rng.choices([1, 2, 3, 4, 5], weights=[0.12, 0.28, 0.30, 0.20, 0.10], k=1)[0]
        selected_products = rng.sample(catalog, k=line_count)

        for product in selected_products:
            quantity = rng.choices([1, 2, 3, 4, 5], weights=[0.52, 0.25, 0.13, 0.07, 0.03], k=1)[0]
            price_factor = rng.uniform(0.96, 1.06)
            unit_price = round(float(product["base_price"]) * price_factor, 2)
            segment = str(customer["customer_segment"])
            discount_choices = [0.0, 0.05, 0.10, 0.15, 0.20]
            discount_weights = [0.62, 0.20, 0.11, 0.05, 0.02]
            if segment == "Премиум":
                discount_weights = [0.42, 0.25, 0.18, 0.10, 0.05]
            discount = rng.choices(discount_choices, weights=discount_weights, k=1)[0]

            rows.append({
                "order_line_id": f"L{line_number:09d}",
                "order_id": order_id,
                "order_ts": order_ts.isoformat(sep=" "),
                "customer_id": customer["customer_id"],
                "customer_name": customer["customer_name"],
                "customer_segment": customer["customer_segment"],
                "customer_city": customer["customer_city"],
                "store_id": store_id,
                "store_name": store_name,
                "store_city": store_city,
                "product_id": product["product_id"],
                "product_name": product["product_name"],
                "category": product["category"],
                "subcategory": product["subcategory"],
                "quantity": quantity,
                "unit_price": f"{unit_price:.2f}",
                "unit_cost": f"{float(product['unit_cost']):.2f}",
                "discount_pct": f"{discount:.4f}",
                "payment_method": payment,
            })
            line_number += 1

    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open("w", newline="", encoding="utf-8-sig") as file:
        writer = csv.DictWriter(file, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(rows)

    return len(rows)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=DEFAULT_OUTPUT, help="Path to output CSV")
    parser.add_argument("--orders", type=int, default=8000, help="Number of synthetic orders")
    parser.add_argument("--seed", type=int, default=RNG_SEED, help="Random seed")
    args = parser.parse_args()
    if args.orders <= 0:
        parser.error("--orders must be positive")
    count = generate(args.output, args.orders, args.seed)
    print(f"Generated {count:,} order lines from {args.orders:,} orders: {args.output}")


if __name__ == "__main__":
    main()
