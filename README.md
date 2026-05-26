# Customer Insights Dashboard 📊

An advanced Customer Insights Analysis Dashboard built using **MySQL** and **Power BI**.  
This project focuses on customer behavior analysis, sales insights, payment trends, customer segmentation, and interactive business intelligence reporting.

---

# 🚀 Features

- KPI Cards
- Sales Trend Analysis
- Customer Segmentation
- Payment Mode Analysis
- Product Sales Analysis
- City-wise Sales Insights
- Customer Rating Analysis
- Heatmap Visualization
- Interactive Filters & Slicers
- Modern Dark Theme Dashboard

---

# 🛠 Tools & Technologies

- MySQL
- Power BI
- SQL
- CSV Dataset
- DAX Measures

---

# 📂 Project Structure

```bash
Customer-Insights-Dashboard/
│
├── customer_analysis.sql
├── customer_data.csv
├── dashboard.pbix
├── dashboard_screenshot.png
└── README.md
```

---

# 🧹 Data Cleaning

Performed using MySQL:
- Removed null values
- Standardized columns
- Created age groups
- Formatted dates
- Cleaned payment data

---

# 📈 Dashboard Insights

- Top Performing Cities
- Best Selling Products
- Most Preferred Payment Method
- Customer Rating Distribution
- Age Group Purchasing Trends
- Sales Heatmap
- Revenue Analysis

---

# 🔥 Power BI Visuals

- KPI Cards
- Line Charts
- Donut Charts
- Bar Charts
- Maps
- Matrix Heatmap
- Insights Panel

---

# 🗄 SQL Analysis Queries

Examples:
```sql
SELECT City, SUM(Sales_Amount) AS Total_Sales
FROM customer_data
GROUP BY City
ORDER BY Total_Sales DESC;
```

```sql
SELECT Payment_Mode, COUNT(*) AS Transactions
FROM customer_data
GROUP BY Payment_Mode;
```

---

# 📸 Dashboard Preview

(Add dashboard screenshot here)

---

# 📌 Future Improvements

- Real-time Database Connection
- Predictive Analytics
- AI-based Customer Recommendations
- Advanced Forecasting

---

# 👨‍💻 Author

Suhani

---
