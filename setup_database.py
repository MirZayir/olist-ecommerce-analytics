import csv
import sqlite3
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
DATA_DIR = BASE_DIR / "data"
DB_PATH = BASE_DIR / "olist.db"

TABLES = {
    "olist_orders_dataset.csv": "orders",
    "olist_order_items_dataset.csv": "order_items",
    "olist_order_reviews_dataset.csv": "order_reviews",
    "olist_customers_dataset.csv": "customers",
    "olist_products_dataset.csv": "products",
    "olist_order_payments_dataset.csv": "order_payments",
    "product_category_name_translation.csv": "category_translation",
    "olist_geolocation_dataset.csv": "geolocation",
    "olist_sellers_dataset.csv": "sellers",
}

NUMERIC_TYPES = {
    "price": "REAL",
    "freight_value": "REAL",
    "payment_value": "REAL",
    "review_score": "INTEGER",
    "order_item_id": "INTEGER",
    "payment_sequential": "INTEGER",
    "payment_installments": "INTEGER",
    "geolocation_lat": "REAL",
    "geolocation_lng": "REAL",
}


def import_csv(conn, filename, table_name):
    path = DATA_DIR / filename

    with path.open(encoding="utf-8-sig", newline="") as file:
        reader = csv.reader(file)
        columns = next(reader)

        schema = ", ".join(
            f'"{col}" {NUMERIC_TYPES.get(col, "TEXT")}'
            for col in columns
        )

        conn.execute(f'DROP TABLE IF EXISTS "{table_name}"')
        conn.execute(f'CREATE TABLE "{table_name}" ({schema})')

        placeholders = ", ".join("?" for _ in columns)

        rows = (
            tuple(None if value == "" else value for value in row)
            for row in reader
        )

        conn.executemany(
            f'INSERT INTO "{table_name}" VALUES ({placeholders})',
            rows,
        )

        count = conn.execute(
            f'SELECT COUNT(*) FROM "{table_name}"'
        ).fetchone()[0]

        print(f"Imported {table_name}: {count:,} rows")


def main():
    missing = [
        name for name in TABLES
        if not (DATA_DIR / name).is_file()
    ]

    if missing:
        raise FileNotFoundError(f"Missing CSV files: {missing}")

    if DB_PATH.exists():
        raise FileExistsError(
            "olist.db already exists. Rename or back it up first."
        )

    conn = sqlite3.connect(DB_PATH)

    try:
        conn.execute("BEGIN")

        for filename, table_name in TABLES.items():
            import_csv(conn, filename, table_name)

        conn.commit()

    except Exception:
        conn.rollback()
        conn.close()
        DB_PATH.unlink(missing_ok=True)
        raise

    finally:
        conn.close()

    print(f"\nDatabase created successfully: {DB_PATH}")


if __name__ == "__main__":
    main()
