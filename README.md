# Wholesale RevOps & Churn Optimizer 

**[► Watch the 2-Minute Executive Walkthrough Here]** *([Loom video](https://www.loom.com/share/7fe175999d574c0a8b2da368127e0afc))*

## 📌 The Business Problem
Wholesale distribution networks lose significant capital to unmanaged account churn and poor inventory visibility. Relying on static ERP spreadsheets delays response times, causing revenue leakage.

## ⚙️ The Solution Architecture
Engineered a cloud-based Revenue Operations pipeline to provide immediate decision support:
1. **Data Warehouse:** Modeled and centralized raw sales data using **Google BigQuery (SQL)**.
2. **Business Logic:** Deployed custom **DAX** to track precise account velocity and inventory concentration.
3. **Visualization:** Built a **Power BI** dashboard to trigger proactive sales interventions.

## 📊 Key Features
* **🔴 The Churn Risk Matrix:** Identifies high-value accounts that have gone cold (60+ days), allowing the sales team to prioritize emergency outreach.
* **📦 The Pareto Treemap:** Visualizes the 20% of 'Class A' products driving 80% of cash flow, allowing supply chain managers to optimize Days on Hand (DOH).

## 🛠️ Technical Stack
* **Google BigQuery:** Joins, Aggregations, Views
* **Power BI:** Data Modeling, DAX (Context Transition, Time Intelligence), Data Visualization

![Dashboard Screenshot](northwind.png)