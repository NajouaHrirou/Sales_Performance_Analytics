
from pathlib import Path
import pandas as pd

# ==========================================
# 1. PATHS
# ==========================================

PROJECT_DIR = Path(__file__).resolve().parent.parent

RAW_PATH = PROJECT_DIR / "data" / "raw" / "Sample_Superstore_Full.csv"
PROCESSED_DIR = PROJECT_DIR / "data" / "processed"

PROCESSED_DIR.mkdir(parents=True, exist_ok=True)

OUTPUT_PATH = PROCESSED_DIR / "sales_cleaned.csv"

# ==========================================
# 2. LOAD DATA
# ==========================================

df = pd.read_csv(RAW_PATH)

print("Original dataset:", df.shape)

# ==========================================
# 3. CLEAN COLUMN NAMES
# ==========================================

df.columns = (
    df.columns
    .str.strip()
    .str.lower()
    .str.replace(" ", "_")
)

# ==========================================
# 4. CONVERT DATA TYPES
# ==========================================

date_columns = ["order_date", "ship_date"]

for column in date_columns:
    df[column] = pd.to_datetime(
        df[column],
        format="mixed",
        errors="raise"
    )

numeric_columns = [
    "row_id",
    "postal_code",
    "sales",
    "quantity",
    "discount",
    "profit"
]

for column in numeric_columns:
    df[column] = pd.to_numeric(
        df[column],
        errors="raise"
    )

# ==========================================
# 5. DATA VALIDATION
# ==========================================

assert df["row_id"].is_unique, "Duplicate Row ID detected"

assert df["order_date"].notna().all(), "Missing Order Date"

assert df["ship_date"].notna().all(), "Missing Ship Date"

assert (df["sales"] >= 0).all(), "Negative Sales detected"

assert (df["quantity"] > 0).all(), "Invalid Quantity detected"

assert df["discount"].between(0, 1).all(), "Invalid Discount detected"

# ==========================================
# 6. CHECK SHIPPING DATES
# ==========================================

invalid_shipping = df["ship_date"] < df["order_date"]

print("Invalid shipping date rows:", invalid_shipping.sum())

assert not invalid_shipping.any(), "Shipping date before order date"

# ==========================================
# 7. SAVE CLEAN DATA
# ==========================================

df.to_csv(
    OUTPUT_PATH,
    index=False,
    date_format="%Y-%m-%d"
)

print("\nCleaning completed successfully!")
print("Final shape:", df.shape)
print("Output file:", OUTPUT_PATH)

print("\nFinal data types:")
print(df.dtypes)

print("\nFirst 5 rows:")
print(df.head())
