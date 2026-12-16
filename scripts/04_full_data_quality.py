
from pathlib import Path
import pandas as pd

# ==========================================
# 1. LOAD DATA
# ==========================================

PROJECT_DIR = Path(__file__).resolve().parent.parent

DATA_PATH = (
    PROJECT_DIR
    / "data"
    / "raw"
    / "Sample_Superstore_Full.csv"
)

df = pd.read_csv(DATA_PATH)

print("=" * 55)
print("SALES PERFORMANCE ANALYTICS - DATA QUALITY")
print("=" * 55)

# ==========================================
# 2. DATASET OVERVIEW
# ==========================================

print("\n1. DATASET OVERVIEW")

print("Number of rows:", df.shape[0])
print("Number of columns:", df.shape[1])

# ==========================================
# 3. MISSING VALUES
# ==========================================

print("\n2. MISSING VALUES")

missing = df.isnull().sum()

if missing.sum() == 0:
    print("No missing values found.")
else:
    print(missing[missing > 0])

# ==========================================
# 4. DUPLICATES
# ==========================================

print("\n3. DUPLICATES")

print("Full duplicate rows:", df.duplicated().sum())

print("Duplicate Row ID:", df["Row ID"].duplicated().sum())

print("Unique Row ID:", df["Row ID"].nunique())

# ==========================================
# 5. IDENTIFIER ANALYSIS
# ==========================================

print("\n4. IDENTIFIER ANALYSIS")

for column in ["Order ID", "Customer ID", "Product ID"]:
    print(
        f"{column}: "
        f"{df[column].nunique()} unique values"
    )

# ==========================================
# 6. DATE VALIDATION
# ==========================================

print("\n5. DATE VALIDATION")

for column in ["Order Date", "Ship Date"]:

    dates = pd.to_datetime(
        df[column],
        format="mixed",
        errors="coerce"
    )

    print(f"\n{column}")
    print("Invalid dates:", dates.isna().sum())
    print("Minimum date:", dates.min())
    print("Maximum date:", dates.max())

# ==========================================
# 7. NUMERICAL VALIDATION
# ==========================================

print("\n6. NUMERICAL VALIDATION")

numeric_columns = [
    "Sales",
    "Quantity",
    "Discount",
    "Profit"
]

print("\nStatistical summary:")
print(df[numeric_columns].describe())

print("\nNegative Sales:", (df["Sales"] < 0).sum())

print("Negative Quantity:", (df["Quantity"] < 0).sum())

print("Zero Quantity:", (df["Quantity"] == 0).sum())

print("Negative Profit:", (df["Profit"] < 0).sum())

print(
    "Invalid Discount:",
    (
        (df["Discount"] < 0)
        | (df["Discount"] > 1)
    ).sum()
)

# ==========================================
# 8. CATEGORICAL VALIDATION
# ==========================================

print("\n7. CATEGORICAL VALIDATION")

categorical_columns = [
    "Ship Mode",
    "Segment",
    "Region",
    "Category",
    "Sub-Category"
]

for column in categorical_columns:

    print(f"\n{column}:")
    print(df[column].value_counts(dropna=False))

# ==========================================
# 9. FINAL SUMMARY
# ==========================================

print("\n" + "=" * 55)
print("DATA QUALITY CHECK COMPLETED")
print("=" * 55)
