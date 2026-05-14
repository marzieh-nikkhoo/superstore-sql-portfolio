
import sqlite3
import csv
import os

CSV_FILE = 'data/superstore.csv'
DB_FILE = 'superstore.db'


def create_table(cursor):
    cursor.execute('DROP TABLE IF EXISTS orders')

    cursor.execute('''
        CREATE TABLE orders (
            row_id INTEGER,
            order_id TEXT,
            order_date TEXT,
            ship_date TEXT,
            ship_mode TEXT,
            customer_id TEXT,
            customer_name TEXT,
            segment TEXT,
            country TEXT,
            city TEXT,
            state TEXT,
            postal_code TEXT,
            region TEXT,
            product_id TEXT,
            category TEXT,
            sub_category TEXT,
            product_name TEXT,
            sales REAL,
            quantity INTEGER,
            discount REAL,
            profit REAL
        )
    ''')


def import_csv(cursor, csv_path):
    rows_inserted = 0

    with open(csv_path, newline='', encoding='utf-8-sig') as file:
        reader = csv.DictReader(file)

        for row in reader:
            cursor.execute('''
                INSERT INTO orders VALUES (
                    ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,
                    ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
                )
            ''', (
                int(row.get('Row ID', 0)),
                row.get('Order ID', ''),
                row.get('Order Date', ''),
                row.get('Ship Date', ''),
                row.get('Ship Mode', ''),
                row.get('Customer ID', ''),
                row.get('Customer Name', ''),
                row.get('Segment', ''),
                row.get('Country', ''),
                row.get('City', ''),
                row.get('State', ''),
                str(row.get('Postal Code', '')),
                row.get('Region', ''),
                row.get('Product ID', ''),
                row.get('Category', ''),
                row.get('Sub-Category', ''),
                row.get('Product Name', ''),
                float(row.get('Sales', 0)),
                int(row.get('Quantity', 0)),
                float(row.get('Discount', 0)),
                float(row.get('Profit', 0))
            ))

            rows_inserted += 1

    return rows_inserted


def main():
    if not os.path.exists(CSV_FILE):
        print(f'CSV file not found: {CSV_FILE}')
        return

    conn = sqlite3.connect(DB_FILE)
    cursor = conn.cursor()

    create_table(cursor)

    rows = import_csv(cursor, CSV_FILE)

    conn.commit()
    conn.close()

    print(f'{rows:,} rows imported into {DB_FILE}')


if __name__ == '__main__':
    main()

