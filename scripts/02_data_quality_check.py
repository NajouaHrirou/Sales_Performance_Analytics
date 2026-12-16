
from pathlib import Path
import pandas as pd

PROJECT_DIR = Path(__file__).resolve().parent.parent
DATA_PATH = PROJECT_DIR / "data/raw/Sample_Superstore.csv"

df = pd.read_csv(DATA_PATH)

print("\n========== DUPLICATE ANALYSIS ==========")

duplicates = df[df.duplicated(keep=False)]

print("Rows involved in duplicates:", len(duplicates))
print(duplicates.sort_values(by=list(df.columns)).head(20))

print("\n========== NEGATIVE VALUES ==========")

print("Negative Sales:", (df["Sales"] < 0).sum())
print("Negative Profit:", (df["Profit"] < 0).sum())
print("Zero Quantity:", (df["Quantity"] == 0).sum())

print("\n========== POSTAL CODE ==========")

print("Unique postal codes:", df["Postal Code"].nunique())
print("Postal code zero:", (df["Postal Code"] == 0).sum())

print("\n========== CATEGORICAL VALUES ==========")

for col in df.select_dtypes(include=["str"]).columns:
    print(f"\n{col}:")
    print(df[col].value_counts().head(10))

print("\n========== NUMERIC RANGES ==========")

print(df[["Sales", "Quantity", "Discount", "Profit"]].describe())

print("\nQuality check completed!")
