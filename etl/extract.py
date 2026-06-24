import pandas as pd
from pathlib import Path

# Project root
BASE_DIR = Path(__file__).resolve().parent.parent

# Dataset path
file_path = BASE_DIR / "data" / "raw" / "superstore.csv"

print("Looking for file at:")
print(file_path)

df = pd.read_csv(file_path, encoding="latin1")

print("\nDataset Loaded Successfully!")
print(f"Rows: {df.shape[0]}")
print(f"Columns: {df.shape[1]}")

print("\nColumns:")
print(df.columns.tolist())