
from pathlib import Path
import pandas as pd

PROJECT_DIR = Path(__file__).resolve().parent.parent

DATA_PATH = (
    PROJECT_DIR
    / "data"
    / "raw"
    / "Sample_Superstore_Full.csv"
)

df = pd.read_csv(DATA_PATH)

print("========== FULL DATASET ==========")

print("\nShape:")
print(df.shape)

print("\nColumns:")
print(df.columns.tolist())

required_columns = [
    "Order ID",
    "Order Date",
    "Customer ID",
    "Product ID",
    "Sales",
    "Profit"
]

print("\n========== REQUIRED COLUMNS ==========")

for col in required_columns:
    status = "OK" if col in df.columns else "MISSING"
    print(f"{col}: {status}")

print("\n========== FIRST 5 ROWS ==========")
print(df.head())

print("\n========== DATE INFORMATION ==========")

if "Order Date" in df.columns:
    dates = pd.to_datetime(
        df["Order Date"],
        format="mixed",
        errors="coerce"
    )

    print("Minimum date:", dates.min())
    print("Maximum date:", dates.max())
    print("Invalid dates:", dates.isna().sum())

print("\nVerification completed!")
