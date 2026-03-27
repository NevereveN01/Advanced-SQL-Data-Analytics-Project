# 📊 Advanced SQL Data Analytics Project (PostgreSQL Edition)

![PostgreSQL](https://img.shields.io/badge/database-postgresql-blue?style=for-the-badge&logo=postgresql)
![SQL](https://img.shields.io/badge/language-sql-orange?style=for-the-badge&logo=postgresql)
![License](https://img.shields.io/badge/license-MIT-green?style=for-the-badge)

## 🚀 Overview

This repository features a comprehensive suite of SQL scripts designed for deep data exploration, business intelligence, and advanced reporting. 

**What makes this version special?** I have personally migrated and optimized this entire project from **Microsoft SQL Server (T-SQL)** to **PostgreSQL**. This involved rewriting complex date logic, implementing PostgreSQL-specific window functions, and optimizing data loading processes.

---

## 🛠️ Key Features & Analytics

* **Database Schema Design:** Full DDL scripts to set up a robust Data Warehouse (Gold Schema).
* **Measures & Metrics:** Aggregated KPIs including total sales, average order value, and quantity trends.
* **Customer Intelligence:** Segmentation (RFM-style), age demographics, and lifespan analysis.
* **Product Performance:** Identifying high-performers, low-performers, and subcategory trends.
* **Advanced SQL Techniques:** CTEs, Window Functions (`RANK`, `ROW_NUMBER`), and precise Interval calculations.

---

## 🔧 Technical Migration Highlights (T-SQL ➔ PostgreSQL)

During this project, I handled critical syntax translations to ensure cross-platform compatibility:
* **Date Logic:** Replaced `DATEDIFF` and `GETDATE()` with PostgreSQL's precise `AGE()`, `EXTRACT()`, and `CURRENT_DATE`.
* **Data Types:** Converted `TINYINT` to `SMALLINT` and handled floating-point precision for revenue metrics.
* **Data Loading:** Optimized ingestion from CSV files using the high-performance `\copy` meta-command.
* **Formatting:** Standardized `LIMIT` and `OFFSET` for row filtering instead of `TOP`.

---

## 👤 About Me

I am a Data Analyst passionate about turning raw data into actionable business insights. This project showcases my ability to work with relational databases and bridge the gap between different SQL environments.

**Let's connect!**
* [LinkedIn](https://www.linkedin.com/in/nickverejan/)
* [Github](https://github.com/NevereveN01)

---

## ❤️ Credits & Acknowledgments

This project is inspired by the original SQL Data Analytics course/project by **Baraa Khatib Salkini** ([Data With Baraa](https://www.youtube.com/@datawithbaraa)). 

I have taken the foundational logic and adapted it specifically for the **PostgreSQL ecosystem** to provide a resource for users working outside the Microsoft environment.

---
