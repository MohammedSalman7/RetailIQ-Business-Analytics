import pandas as pd
from pathlib import Path
from sqlalchemy import create_engine

# ============================
# MySQL Connection
# ============================

engine = create_engine(
    "mysql+pymysql://root:root123@localhost/retailiq"
)

# ============================
# File Path
# ============================

BASE_DIR = Path(__file__).resolve().parent.parent

file_path = BASE_DIR / "data" / "cleaned" / "superstore_cleaned.csv"

# ============================
# Read Data
# ============================

df = pd.read_csv(file_path)

# ============================
# Dimension Tables
# ============================

dim_customer = (
    df[["customer_id", "customer_name", "segment"]]
    .drop_duplicates(subset=["customer_id"])
)

dim_product = (
    df[
        [
            "product_id",
            "product_name",
            "category",
            "sub_category"
        ]
    ]
    .drop_duplicates(subset=["product_id"])
)

dim_location = (
    df[
        [
            "postal_code",
            "country",
            "city",
            "state",
            "region"
        ]
    ]
    .drop_duplicates(subset=["postal_code"])
)

# ============================
# Fact Table
# ============================

fact_sales = df[
    [
        "row_id",
        "order_id",
        "order_date",
        "ship_date",
        "ship_mode",
        "customer_id",
        "product_id",
        "postal_code",
        "sales",
        "quantity",
        "discount",
        "profit"
    ]
]

# ============================
# Debug Counts
# ============================

print("\nRecords To Load")
print("-" * 30)
print("Customers :", len(dim_customer))
print("Products  :", len(dim_product))
print("Locations :", len(dim_location))
print("Sales Rows:", len(fact_sales))

# ============================
# Load Data
# ============================

dim_customer.to_sql(
    "dim_customer",
    engine,
    if_exists="append",
    index=False
)

print("✓ Customer table loaded")

dim_product.to_sql(
    "dim_product",
    engine,
    if_exists="append",
    index=False
)

print("✓ Product table loaded")

dim_location.to_sql(
    "dim_location",
    engine,
    if_exists="append",
    index=False
)

print("✓ Location table loaded")

fact_sales.to_sql(
    "fact_sales",
    engine,
    if_exists="append",
    index=False
)

print("✓ Fact table loaded")

print("\n================================")
print("Data Loaded Successfully!")
print("================================")