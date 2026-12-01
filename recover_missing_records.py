import pandas as pd
import mysql.connector
from getpass import getpass
# Load original CSV
file_path = r"D:\Olist_ML_Project\data\olist_cleaned.csv"
df = pd.read_csv(file_path)

# Connect to MySQL
password = getpass("Enter MySQL password: ")

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password=password,
    database="olist_delivery"
)
cursor = conn.cursor()

# Get existing order IDs
cursor.execute("SELECT order_id FROM olist_orders")
existing_ids = {row[0] for row in cursor.fetchall()}

# Find missing records
missing_df = df[~df["order_id"].isin(existing_ids)].copy()

print("Missing records:", len(missing_df))

# Insert missing records
columns = df.columns.tolist()

sql = f"""
INSERT INTO olist_orders ({', '.join(f'`{col}`' for col in columns)})
VALUES ({', '.join(['%s'] * len(columns))})
"""

records = [
    tuple(None if pd.isna(value) else value for value in row)
    for row in missing_df.itertuples(index=False, name=None)
]

cursor.executemany(sql, records)
conn.commit()

print("Recovered records:", cursor.rowcount)

# Verify final count
cursor.execute("SELECT COUNT(*) FROM olist_orders")
print("Final MySQL row count:", cursor.fetchone()[0])

cursor.close()
conn.close()