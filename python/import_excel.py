"""Import Little Lemon XLSX data into MySQL.

This script loads all sheets from the provided Excel workbook and writes them into
`little_lemon_db` as staging tables named `stg_<sheet_name>`.
"""

from __future__ import annotations

import os
import re

import mysql.connector
import pandas as pd


EXCEL_PATH = os.getenv(
    "EXCEL_PATH",
    "/Users/mykhailotoporkov/Projects/personal/little-lemon-database/little_lemon_data.xlsx",
)
DB_CONFIG = {
    "host": os.getenv("DB_HOST", "127.0.0.1"),
    "port": int(os.getenv("DB_PORT", "3306")),
    "user": os.getenv("DB_USER", "root"),
    "password": os.getenv("DB_PASSWORD", ""),
    "database": os.getenv("DB_NAME", "little_lemon_db"),
}


def _clean_name(name: str) -> str:
    cleaned = re.sub(r"[^a-zA-Z0-9_]", "_", name.strip().lower())
    cleaned = re.sub(r"_+", "_", cleaned).strip("_")
    return cleaned or "sheet"


def import_workbook() -> None:
    sheets = pd.read_excel(EXCEL_PATH, sheet_name=None)

    connection = mysql.connector.connect(**DB_CONFIG)
    cursor = connection.cursor()

    for sheet_name, df in sheets.items():
        table_name = f"stg_{_clean_name(sheet_name)}"
        df = df.where(pd.notna(df), None)

        cursor.execute(f"DROP TABLE IF EXISTS {table_name}")

        cols = [_clean_name(col) for col in df.columns]
        col_defs = ", ".join([f"`{c}` TEXT" for c in cols])
        cursor.execute(f"CREATE TABLE {table_name} ({col_defs})")

        placeholders = ", ".join(["%s"] * len(cols))
        col_names = ", ".join([f"`{c}`" for c in cols])
        insert_stmt = f"INSERT INTO {table_name} ({col_names}) VALUES ({placeholders})"

        for row in df.itertuples(index=False, name=None):
            cursor.execute(insert_stmt, tuple(row))

        print(f"Imported {len(df)} rows into {table_name}")

    connection.commit()
    cursor.close()
    connection.close()


if __name__ == "__main__":
    import_workbook()
