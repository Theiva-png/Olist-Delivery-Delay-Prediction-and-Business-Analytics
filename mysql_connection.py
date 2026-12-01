
import pandas as pd
from sqlalchemy import create_engine, URL
from getpass import getpass

# Get MySQL password securely
password = getpass("Enter MySQL password: ")

# Create MySQL connection
connection_url = URL.create(
    drivername="mysql+mysqlconnector",
    username="root",
    password=password,
    host="localhost",
    database="olist_delivery"
)

engine = create_engine(connection_url)

print("\nMySQL connection successful!")

# Load complete dataset
query = """
SELECT *
FROM olist_orders;
"""

df = pd.read_sql(query, engine)

print("\nComplete dataset loaded successfully!")
print("Dataset shape:", df.shape)

print("\nFirst 5 records:")
print(df.head())

print("\nColumn names:")
print(df.columns.tolist())

engine.dispose()
print("\nMySQL connection closed.")
