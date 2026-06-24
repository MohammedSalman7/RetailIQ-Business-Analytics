import pandas as pd
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

input_file = BASE_DIR / "data" / "raw" / "Superstore.csv"
output_file = BASE_DIR / "data" / "cleaned" / "superstore_cleaned.csv"

# Load Data
df = pd.read_csv(input_file, encoding="latin1")

# Convert Dates
df['Order Date'] = pd.to_datetime(df['Order Date'])
df['Ship Date'] = pd.to_datetime(df['Ship Date'])

# Standardize Column Names
df.columns = (
    df.columns
      .str.lower()
      .str.replace(" ", "_")
      .str.replace("-", "_")
)

# Save Cleaned Data
df.to_csv(output_file, index=False)

print("Data cleaning completed successfully.")
print("Cleaned file saved to:")
print(output_file)

print("\nData Types:")
print(df.dtypes)