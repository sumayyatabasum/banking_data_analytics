# 🏦 Banking Data Analytics

An end-to-end Banking Data Analytics project that demonstrates relational database design, SQL querying, data validation, exploratory data analysis (EDA), and business insight generation using PostgreSQL and Python.

---

## 📌 Project Overview

This project simulates a real-world banking environment by creating a normalized PostgreSQL database containing customer, account, and transaction information. The dataset is analyzed using SQL and Python to uncover meaningful business insights through data validation, aggregation, and visualization.

---

## 🎯 Objectives

- Design a normalized relational database.
- Generate realistic banking data.
- Validate data quality and integrity.
- Analyze customer and transaction behavior.
- Produce business insights using SQL and Python.
- Create visualizations to support decision-making.

---

## 🛠️ Tech Stack

| Technology       | Purpose                             |
| ---------------- | ----------------------------------- |
| PostgreSQL       | Database Design & SQL Queries       |
| SQL              | Data Extraction & Business Analysis |
| Python           | Data Validation & Analysis          |
| Pandas           | Data Cleaning & Manipulation        |
| NumPy            | Numerical Operations                |
| Matplotlib       | Data Visualization                  |
| Jupyter Notebook | Interactive Analysis                |
| VS Code          | Development Environment             |

---

## 📂 Project Structure

```text
Banking-Data-Analytics/
│
├── data/
│   ├── customers.csv
│   ├── accounts.csv
│   └── transactions.csv
│
├── images/
│   ├── customer_distribution_city.png
│   ├── account_type_distribution.png
│   ├── credit_vs_debit.png
│   ├── yearly_transaction_trend.png
│   ├── top_10_customers.png
│   ├── city_transaction_volume.png
│   └── most_common_services.png
│
├── notebooks/
│   ├── 01_data_validation.ipynb
│   └── 02_business_analysis.ipynb
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_customers.sql
│   ├── 03_insert_accounts.sql
│   ├── 04_insert_transactions.sql
│   └── 05_business_queries.sql
│
├── README.md
└── requirements.txt
```

---

## 🗄️ Database Schema

The project contains three relational tables:

### Customers

Stores customer demographic information.

- Customer ID
- First Name
- Last Name
- Gender
- Date of Birth
- Signup Date
- City

### Accounts

Stores banking account information.

- Account ID
- Customer ID (Foreign Key)
- Account Number
- Account Type
- Open Date
- Balance

### Transactions

Stores banking transaction history.

- Transaction ID
- Account ID (Foreign Key)
- Transaction Type
- Amount
- Transaction Date
- Description

---

## 📊 Business Questions Answered

- Customer distribution across cities
- Distribution of account types
- Credit vs Debit transaction analysis
- Yearly transaction trends
- Top spending customers
- Average transaction amount by account type
- City-wise transaction volume
- Most frequently used banking services
- Most active accounts
- Dormant customers

---

## 📈 Key Business Insights

- Customer distribution varies across cities, indicating differences in regional market presence.
- Current accounts are the most commonly used account type in the generated dataset.
- Debit transactions occur slightly more frequently than credit transactions.
- Transaction activity has increased over time, showing higher banking engagement.
- A small group of customers contributes a significant share of total spending.
- Transaction volume differs by city, highlighting potential high-value markets.
- Banking services such as cheque deposits, transfers, and salary credits are among the most frequently used.
- Dormant customers can be targeted through customer retention campaigns.

---

## 📷 Visualizations

This repository contains multiple business dashboards and charts.

**To view all generated visualizations, please visit the `images/` folder.**

The repository includes visualizations such as:

- Customer Distribution by City
- Account Type Distribution
- Credit vs Debit Transactions
- Yearly Transaction Trend
- Top 10 Customers by Total Spending
- City-wise Transaction Volume
- Most Frequently Used Banking Services

---

## ▶️ How to Run

### 1. Clone the repository

```bash
git clone https://github.com/yourusername/Banking-Data-Analytics.git
cd Banking-Data-Analytics
```

### 2. Create the PostgreSQL database

```sql
CREATE DATABASE banking_analytics;
```

### 3. Execute SQL scripts in order

```
01_create_tables.sql
02_insert_customers.sql
03_insert_accounts.sql
04_insert_transactions.sql
05_business_queries.sql
```

### 4. Install Python dependencies

```bash
pip install -r requirements.txt
```

### 5. Run the notebooks

Execute the notebooks in the following order:

```
01_data_validation.ipynb
02_business_analysis.ipynb
```

---

## 📌 Project Highlights

- Normalized relational database design
- SQL constraints and indexing
- Synthetic banking dataset generation
- Data validation using Python
- Exploratory Data Analysis (EDA)
- Business-focused SQL queries
- Professional data visualizations
- Actionable business recommendations

---

## 🚀 Skills Demonstrated

- SQL
- PostgreSQL
- Database Design
- Relational Databases
- Data Validation
- Data Cleaning
- Exploratory Data Analysis
- Business Analytics
- Data Visualization
- Python
- Pandas
- NumPy
- Matplotlib
- Jupyter Notebook

---

## 👩‍💻 Author

**Sumayya**

B.Tech – Computer Science & Engineering (Big Data Analytics)

GitHub: https://github.com/sumayyatabasum
Linkedin: https://www.linkedin.com/in/sumayya-tabasum-shaik-68a9582a4/

---

## ⭐ If you found this project useful, consider giving it a star!
