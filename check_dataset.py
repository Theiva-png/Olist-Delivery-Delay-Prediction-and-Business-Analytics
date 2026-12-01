import pandas as pd

file_path = r"D:\Olist_ML_Project\data\olist_analytical.csv"

df = pd.read_csv(file_path)

print("Dataset shape:", df.shape)

print("\nFirst 5 rows:")
print(df.head())

print("\nColumn names:")
print(df.columns.tolist())

print("\nMissing values:")
print(df.isnull().sum())

print("\nTarget column distribution:")
print(df["is_late"].value_counts())