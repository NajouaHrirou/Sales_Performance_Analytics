
import pyodbc
from sqlalchemy import create_engine, text
from urllib.parse import quote_plus

# SQL Server configuration
SERVER = "localhost"
DATABASE = "SalesAnalyticsDB"
DRIVER = "ODBC Driver 17 for SQL Server"

# Windows Authentication
connection_string = (
    f"DRIVER={{{DRIVER}}};"
    f"SERVER={SERVER};"
    f"DATABASE={DATABASE};"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)

# Encode connection string
params = quote_plus(connection_string)

# Create SQLAlchemy engine
engine = create_engine(
    f"mssql+pyodbc:///?odbc_connect={params}"
)

# Test connection
try:
    with engine.connect() as connection:

        result = connection.execute(
            text("""
                SELECT
                    DB_NAME() AS DatabaseName,
                    @@SERVERNAME AS ServerName
            """)
        )

        row = result.fetchone()

        print("Connection successful!")
        print("Server:", row.ServerName)
        print("Database:", row.DatabaseName)

except Exception as error:
    print("Connection failed!")
    print(error)
