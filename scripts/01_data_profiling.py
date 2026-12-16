
from pathlib import Path
import pandas as pd

# ==========================================
# 1. PATH
# ==========================================

PROJECT_DIR = Path(__file__).resolve().parent.parent

DATA_PATH = PROJECT_DIR / "data" / "raw" / "Sample_Superstore.csv"

# ==========================================
# 2. LOAD DATA
# ==========================================

df = pd.read_csv(DATA_PATH)

print("\n========== DATASET INFORMATION ==========")

# ==========================================
# 3. DIMENSIONS
# ==========================================

print("\nDataset shape:")
print(df.shape)

print("\nNumber of rows:", df.shape[0])
print("Number of columns:", df.shape[1])

# ==========================================
# 4. COLUMN NAMES
# ==========================================

print("\n========== COLUMNS ==========")
print(df.columns.tolist())

# ==========================================
# 5. FIRST ROWS
# ==========================================

print("\n========== FIRST 5 ROWS ==========")
print(df.head())

# ==========================================
# 6. DATA TYPES
# ==========================================

print("\n========== DATA TYPES ==========")
print(df.dtypes)

# ==========================================
# 7. MISSING VALUES
# ==========================================

print("\n========== MISSING VALUES ==========")

missing = df.isnull().sum()

print(missing[missing > 0])

# ==========================================
# 8. DUPLICATES
# ==========================================

print("\n========== DUPLICATES ==========")

print("Duplicate rows:", df.duplicated().sum())

# ==========================================
# 9. STATISTICAL SUMMARY
# ==========================================

print("\n========== STATISTICAL SUMMARY ==========")

print(df.describe(include="all").T)

# ==========================================
# 10. COMPLETED
# ==========================================

print("\nData profiling completed successfully!")
