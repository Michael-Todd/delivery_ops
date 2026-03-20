import os
import pandas as pd
import mysql.connector
from mysql.connector import Error
from dotenv import load_dotenv

load_dotenv()

def get_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST"),
        user=os.getenv("DB_USER"),
        database=os.getenv("DB_NAME"),
        password=os.getenv("DB_PASSWORD")
    )

def load_table(cursor, file_path, table_name):
    df = pd.read_csv(file_path)

    df = df.where(pd.notna(df), None) # Convert pandas NaN values to SQL NULL

    columns = list(df.columns)
    column_list = ", ".join(columns)
    placeholders = ", ".join(["%s"] * len(columns))

    sql = f"""
        INSERT INTO {table_name} ({column_list})
        VALUES ({placeholders})
    """

    rows = df.values.tolist()
    cursor.executemany(sql, rows)

    print(f"Loaded {len(rows)} rows into {table_name}.")


def main():
    conn = None
    cursor = None

    try:
        conn = get_connection()
        cursor = conn.cursor()

        load_table(cursor, "data/customers.csv", "customers")
        load_table(cursor, "data/drivers.csv", "drivers")
        load_table(cursor, "data/deliveries.csv", "deliveries")
        load_table(cursor, "data/delivery_events.csv", "delivery_events")

        conn.commit()
        print("Data loaded successfully.")

    except Exception as e:
        if conn:
            conn.rollback()
        print("Database load failed:", e)
        raise
    
    finally:
        if cursor:
            cursor.close()
        if conn:
            conn.close()


if __name__ == "__main__":
    main()