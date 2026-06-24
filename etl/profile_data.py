import pandas as pd
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

file_path = BASE_DIR / "data" / "raw" / "superstore.csv"

df = pd.read_csv(file_path, encoding="latin1")

print("\n===== DATASET INFO =====")
print(df.info())

print("\n===== MISSING VALUES =====")
print(df.isnull().sum())

print("\n===== DUPLICATES =====")
print(df.duplicated().sum())

print("\n===== NUMERICAL SUMMARY =====")
print(df.describe())

print("\n===== CATEGORICAL SUMMARY =====")
print(df.describe(include='object'))