
from pathlib import Path
import pandas as pd

from sqlalchemy import create_engine, text
from urllib.parse import quote_plus

# ==========================================
# 1. CONFIGURATION
# ==========================================

PROJECT_DIR = Path(__file__).resolve().parent.parent

DATA_PATH = (
    PROJECT_DIR
    / "data"
    / "processed"
    / "sales_cleaned.csv"
)

SERVER = "localhost"
DATABASE = "SalesAnalyticsDB"
DRIVER = "ODBC Driver 17 for SQL Server"

# ==========================================
# 2. SQL SERVER CONNECTION
# ==========================================

connection_string = (
    f"DRIVER={{{DRIVER}}};"
    f"SERVER={SERVER};"
    f"DATABASE={DATABASE};"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)

params = quote_plus(connection_string)

engine = create_engine(
    f"mssql+pyodbc:///?odbc_connect={params}"
)

# ==========================================
# 3. LOAD CLEAN DATA
# ==========================================

print("Loading CSV file...")

df = pd.read_csv(DATA_PATH)

print("Dataset shape:", df.shape)

# SQL column name adjustment
df.columns = df.columns.str.replace("-", "_")

# Convert dates
df["order_date"] = pd.to_datetime(df["order_date"])
df["ship_date"] = pd.to_datetime(df["ship_date"])

# ==========================================
# 4. IMPORT INTO STAGING TABLE
# ==========================================

print("\nImporting data into SQL Server...")

try:
    with engine.begin() as connection:

        df.to_sql(
            name="Staging_Sales",
            con=connection,
            schema="dbo",
            if_exists="append",
            index=False,
            chunksize=500,
            method=None
        )

    print("Import completed successfully!")

except Exception as error:
    print("Import failed!")
    print(error)
    raise

# ==========================================
# 5. VERIFY IMPORT
# ==========================================

with engine.connect() as connection:

    result = connection.execute(
        text("""
            SELECT
                COUNT(*) AS TotalRows,
                COUNT(DISTINCT order_id) AS TotalOrders,
                COUNT(DISTINCT customer_id) AS TotalCustomers,
                COUNT(DISTINCT product_id) AS TotalProducts
            FROM dbo.Staging_Sales
        """)
    )

    row = result.fetchone()

    print("\n========== IMPORT VERIFICATION ==========")
    print("Total rows:", row.TotalRows)
    print("Total orders:", row.TotalOrders)
    print("Total customers:", row.TotalCustomers)
    print("Total products:", row.TotalProducts)

engine.dispose()

print("\nSTEP 9 COMPLETED!")
