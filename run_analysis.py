import sqlite3
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
DB_PATH = BASE_DIR / "olist.db"
SQL_PATH = BASE_DIR / "analysis.sql"

if not DB_PATH.is_file():
    raise FileNotFoundError("Run setup_database.py first.")

with sqlite3.connect(DB_PATH) as conn:
    sql = SQL_PATH.read_text(encoding="utf-8-sig")
    statement = ""
    query_number = 0

    for line in sql.splitlines(keepends=True):
        statement += line

        if sqlite3.complete_statement(statement):
            cursor = conn.execute(statement)
            query_number += 1

            print(f"\n{'=' * 60}")
            print(f"Statement {query_number}")
            print("=" * 60)

            if cursor.description:
                columns = [col[0] for col in cursor.description]
                rows = cursor.fetchall()

                print(" | ".join(columns))
                print("-" * 60)

                for row in rows[:30]:
                    print(" | ".join(str(v) for v in row))

                print(f"\nTotal result rows: {len(rows)}")

            statement = ""

    print("\nAnalysis completed successfully.")
