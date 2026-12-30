"""Build the hospital database in memory and print the result of every query."""

import re
import sqlite3
from pathlib import Path

SQL = Path(__file__).parent / "sql"


def build():
    """Create the tables, sample data and views in a new in-memory database."""
    db = sqlite3.connect(":memory:")
    db.execute("PRAGMA foreign_keys = ON")
    for name in ("01_schema.sql", "02_sample_data.sql", "03_views.sql"):
        db.executescript((SQL / name).read_text("utf-8"))
    return db


def statements(name):
    """Return (number, title, sql) for each '-- Qn: title' block in a file."""
    text = (SQL / name).read_text("utf-8")
    blocks = re.findall(r"^-- Q(\d+): (.+)\n((?:(?!^-- Q).*\n?)+)", text, flags=re.M)
    return [(int(number), title, sql.strip()) for number, title, sql in blocks]


def show(db, title, sql):
    cursor = db.execute(sql)
    print(f"\n{title}")
    if cursor.description:
        print("  " + " | ".join(column[0] for column in cursor.description))
        for row in cursor:
            print("  " + " | ".join("" if v is None else str(v) for v in row))
    else:
        print(f"  rows changed: {max(cursor.rowcount, 0)}")


def main():
    db = build()
    views = db.execute("SELECT name FROM sqlite_master WHERE type = 'view'").fetchall()
    for (view,) in views:
        show(db, f"View {view}", f"SELECT * FROM {view}")
    for name in ("04_queries.sql", "05_changes.sql"):
        for number, title, sql in statements(name):
            show(db, f"Q{number}: {title}", sql)


if __name__ == "__main__":
    main()
