"""Python client for Little Lemon database procedures."""

from __future__ import annotations

import os
from contextlib import closing
from typing import Any

import mysql.connector


DB_CONFIG = {
    "host": os.getenv("DB_HOST", "127.0.0.1"),
    "port": int(os.getenv("DB_PORT", "3306")),
    "user": os.getenv("DB_USER", "root"),
    "password": os.getenv("DB_PASSWORD", ""),
    "database": os.getenv("DB_NAME", "little_lemon_db"),
}


def execute_procedure(proc_name: str, args: tuple[Any, ...] = ()) -> list[tuple[Any, ...]]:
    """Execute a stored procedure and return all result rows."""
    with closing(mysql.connector.connect(**DB_CONFIG)) as connection:
        with closing(connection.cursor()) as cursor:
            cursor.callproc(proc_name, args)
            result_rows: list[tuple[Any, ...]] = []
            for result in cursor.stored_results():
                result_rows.extend(result.fetchall())
            connection.commit()
            return result_rows


def main() -> None:
    print("GetMaxQuantity() ->", execute_procedure("GetMaxQuantity"))

    print(
        "ManageBooking() ->",
        execute_procedure("ManageBooking", (10, 1, "2026-04-20", 6)),
    )

    print(
        "AddBooking() ->",
        execute_procedure("AddBooking", (11, 2, "2026-04-21", 8)),
    )

    print(
        "UpdateBooking() ->",
        execute_procedure("UpdateBooking", (11, "2026-04-22")),
    )

    print("CancelBooking() ->", execute_procedure("CancelBooking", (11,)))


if __name__ == "__main__":
    main()
