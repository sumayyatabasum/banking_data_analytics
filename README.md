# 🏦 Banking Data Analytics

An end-to-end Banking Data Analytics project that demonstrates relational database design, SQL querying, data validation, exploratory data analysis (EDA), business intelligence, and dashboard development using PostgreSQL, Python, and Power BI.

---

## 📌 Project Overview

This project simulates a real-world banking system by designing a normalized PostgreSQL database containing customers, accounts, and transactions.

The generated banking dataset is validated using Python, analyzed with SQL and Pandas, and visualized through both Python charts and an interactive Power BI dashboard to uncover meaningful business insights.

---

## 🎯 Project Objectives

- Design a normalized relational database
- Generate realistic banking data
- Validate data quality and integrity
- Perform exploratory data analysis
- Identify business insights
- Build an interactive Power BI dashboard

---

## 📊 Dataset Summary

| Dataset      | Records |
| ------------ | ------: |
| Customers    |     200 |
| Accounts     |     291 |
| Transactions |    1000 |

---

## 🛠 Tech Stack

| Technology       | Purpose                      |
| ---------------- | ---------------------------- |
| PostgreSQL       | Database Design              |
| SQL              | Data Manipulation & Analysis |
| Python           | Data Validation & EDA        |
| Pandas           | Data Processing              |
| NumPy            | Numerical Operations         |
| Matplotlib       | Visualization                |
| Jupyter Notebook | Analysis                     |
| Power BI         | Interactive Dashboard        |
| VS Code          | Development Environment      |

---

# 📂 Project Structure

```text
Banking-Data-Analytics/

│
├── Dashboard/
│   └── banking_data_analytics.pbix
│
├── data/
│   ├── customers.csv
│   ├── accounts.csv
│   └── transactions.csv
│
├── images/
│   ├── account_type_distribution.png
│   ├── banking_analysis_dashboard.png
│   ├── city_transaction_volume.png
│   ├── credit_vs_debit.png
│   ├── customer_distribution.png
│   ├── most_common_services.png
│   ├── top_10_customers.png
│   └── yearly_transaction.png
│
├── notebooks/
│   ├── 01_data_validation.ipynb
│   └── 02_business_analysis.ipynb
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_customers.sql
│   ├── 03_insert_accounts.sql
│   └── 04_insert_transactions.sql
│
└── README.md
```

---

# 🗄 Database Schema

The project consists of three normalized tables.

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

Stores account details.

- Account ID
- Customer ID
- Account Number
- Account Type
- Opening Date
- Balance

### Transactions

Stores banking transaction history.

- Transaction ID
- Account ID
- Transaction Type
- Amount
- Transaction Date
- Description

---

# 📈 Business Questions Answered

- Customer distribution across cities
- Account type distribution
- Credit vs Debit transactions
- Monthly transaction trends
- Top customers by average balance
- Transaction amount by city
- Most common banking services
- Dormant customers
- Customer spending behavior

---

# 📊 Power BI Dashboard

The project includes an interactive Power BI dashboard featuring:

- KPI Cards
  - Total Customers
  - Total Accounts
  - Total Transactions
  - Average Transaction Amount
  - Total Transaction Amount

- Customer Distribution by City

- Top Banking Services

- Transaction Amount by City

- Credit vs Debit Distribution

- Monthly Transaction Amount Trend

- Top Customers by Average Balance

Interactive slicers include:

- Transaction Type
- City
- Account Type

![Banking Dashboard](images/banking_analysis_dashboard.png)

Static Python visualizations are available in the **images/** folder.

---

# 📈 Business Insights

- Customer distribution varies across multiple cities, indicating regional differences in customer concentration.
- Current accounts represent the largest share of all account types.
- Debit transactions occur more frequently than credit transactions.
- Monthly transaction activity varies over time, reflecting changing customer activity.
- A small number of customers maintain significantly higher balances than others.
- Certain cities contribute substantially higher transaction volumes.
- Banking services such as Refund Credits, Cheque Deposits, and Salary Credits are among the most frequently used.
- The dashboard enables dynamic filtering by city, account type, and transaction type.

---

# 💼 Skills Demonstrated

- PostgreSQL
- SQL
- Database Design
- Relational Databases
- Data Validation
- Data Cleaning
- Data Analysis
- Business Analytics
- Data Visualization
- Dashboard Development
- Power BI
- Python
- Pandas
- NumPy
- Matplotlib

---

# 👩‍💻 Author

**Sumayya**

B.Tech – Computer Science & Engineering (Big Data Analytics)

- GitHub:- https://github.com/sumayyatabasum

- LinkedIn:- https://www.linkedin.com/in/sumayya-tabasum-shaik-68a9582a4/
