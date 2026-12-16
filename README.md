\# 📊 Sales Performance Analytics



\## Business Intelligence \& Data Analytics Project



A complete Business Intelligence project designed to analyze sales performance, profitability, customer behavior, and product performance using \*\*Python, SQL Server, and Microsoft Power BI\*\*.



The project transforms raw sales data into structured business information through data cleaning, data warehousing, SQL analysis, and interactive visualization.



\---



\## 🎯 Project Objectives



\- Analyze overall sales and profitability.

\- Monitor sales performance over time.

\- Identify the most profitable product categories and sub-categories.

\- Analyze sales performance across geographical regions.

\- Understand customer segments and purchasing behavior.

\- Build an interactive executive dashboard to support data-driven decisions.



\---



\## 🛠️ Technologies Used



| Technology | Purpose |

|---|---|

| Python | Data cleaning and preprocessing |

| Pandas | Data manipulation and analysis |

| SQL Server | Database and Data Warehouse |

| SQL | Data transformation and querying |

| Power BI | Interactive dashboards and visualization |

| DAX | Business measures and KPIs |

| Git \& GitHub | Version control and project sharing |



\---



\## 📁 Project Structure



```text

Sales\_Performance\_Analytics/

│

├── data/

│   ├── raw/

│   │   ├── Sample\_Superstore.csv

│   │   └── Sample\_Superstore\_Full.csv

│   └── processed/

│       └── sales\_cleaned.csv

│

├── scripts/

│   ├── 01\_data\_profiling.py

│   ├── 02\_data\_quality\_check.py

│   ├── 03\_verify\_full\_dataset.py

│   ├── 04\_full\_data\_quality.py

│   ├── 05\_data\_cleaning.py

│   ├── 06\_test\_sql\_connection.py

│   └── 07\_import\_to\_sql.py

│

├── sql/

│   ├── 01\_verify\_database.sql

│   ├── 02\_create\_staging\_table.sql

│   ├── 03\_create\_customer\_dimension.sql

│   ├── 04\_create\_product\_dimension.sql

│   ├── 05\_load\_product\_dimension.sql

│   ├── 06\_create\_geography\_dimension.sql

│   ├── 07\_create\_date\_dimension.sql

│   ├── 08\_populate\_date\_dimension.sql

│   ├── 09\_create\_fact\_table.sql

│   └── 10\_load\_fact\_table.sql

│

├── powerbi/

│   └── SALES\_PERFORMANCE\_ANALYTICS.pbix

│

├── documentation/

│

├── .gitignore

└── README.md

```



\---



\## 🔄 Project Workflow



1\. \*\*Data Understanding:\*\* Explore and profile the original dataset.

2\. \*\*Data Cleaning:\*\* Check data quality and prepare the cleaned dataset using Python.

3\. \*\*Data Staging:\*\* Import the cleaned sales data into SQL Server.

4\. \*\*Data Warehousing:\*\* Build a dimensional model using fact and dimension tables.

5\. \*\*Data Integration:\*\* Load sales records into the fact table.

6\. \*\*Data Modeling:\*\* Create relationships between dimensions and the fact table in Power BI.

7\. \*\*Data Analysis:\*\* Develop DAX measures and business KPIs.

8\. \*\*Visualization:\*\* Build an interactive Executive Dashboard.



\---



\## 🏗️ Data Warehouse Architecture



The project uses a \*\*Star Schema\*\* dimensional model.



\### Fact Table



\- `Fact\_Sales`



\### Dimension Tables



\- `Dim\_Customer`

\- `Dim\_Product`

\- `Dim\_Geography`

\- `Dim\_Date`



The fact table contains sales transactions and foreign keys linking it to the dimension tables.



\---



\## 📈 Key Performance Indicators (KPIs)



The dashboard includes the following indicators:



| KPI | Description |

|---|---|

| Total Sales | Total revenue generated |

| Total Profit | Total profit generated |

| Total Orders | Number of distinct orders |

| Total Customers | Number of distinct customers |

| Profit Margin | Profit as a percentage of sales |



Additional DAX measures include Total Quantity, Average Order Value, and Average Discount.



\---



\## 📊 Executive Dashboard



The Power BI dashboard provides an overview of business performance through:



\- Sales Trend Over Time

\- Sales by Region

\- Sales by Category

\- Profit by Sub-Category

\- Interactive filters for Year, Region, Category, and Customer Segment.



\---



\## 📂 Dataset



\*\*Dataset:\*\* Sample Superstore



The full dataset contains:



\- 9,994 sales records

\- 5,009 distinct orders

\- 793 distinct customers

\- 1,894 product records in the product dimension

\- Sales and profit information across different regions and product categories.



\*\*Period covered:\*\* 2014–2017 (Order Date).



\---



\## 🚀 How to Run the Project



\### 1. Clone the repository



```bash

git clone https://github.com/YOUR\_USERNAME/Sales\_Performance\_Analytics.git

cd Sales\_Performance\_Analytics

```



\### 2. Create a Python virtual environment



```bash

python -m venv .venv

```



Activate it on Windows:



```powershell

.venv\\Scripts\\activate

```



\### 3. Install dependencies



```bash

pip install pandas sqlalchemy pyodbc

```



\### 4. Run the Python scripts



Execute the scripts in the appropriate order, starting with data profiling and data quality checks, followed by cleaning and SQL Server import.



\### 5. Set up SQL Server



\- Create the `SalesAnalyticsDB` database.

\- Execute the SQL scripts in the appropriate order.

\- Configure the SQL Server connection according to your environment.



\### 6. Open the Power BI dashboard



Open:



`powerbi/SALES\_PERFORMANCE\_ANALYTICS.pbix`



Configure the SQL Server data source if necessary, then refresh the data.



\---



\## 💡 Business Value



This project demonstrates how raw sales data can be transformed into actionable business insights.



It helps decision-makers monitor performance, identify profitable products, understand regional trends, and evaluate customer segments through an interactive reporting solution.



\---



\## 👩‍💻 Author



\*\*Data Analytics \& Business Intelligence Project\*\*



Developed as a portfolio project to demonstrate practical skills in Python, SQL Server, Data Warehousing, Power BI, and DAX.



