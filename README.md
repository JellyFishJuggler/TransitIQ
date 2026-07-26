# TransitIQ 🚍

**TransitIQ** is a Business Intelligence platform designed to analyse urban bus operations using historical transit data. The project transforms raw GTFS data into actionable insights through SQL, Python, and interactive dashboards built with Apache Superset.

---

## 📌 Project Overview

Urban bus systems generate massive amounts of operational data every day, but much of it remains underutilised.

TransitIQ provides a centralized analytics platform to help transit operators answer questions such as:

- Which routes experience the highest delays?
- Which routes carry the most passengers?
- Which buses are underutilised?
- What are the peak travel hours?
- Which depots perform best?
- How can operational efficiency be improved?

---

## 🎯 Objectives

- Design a relational database for transit operations
- Import and model GTFS datasets
- Generate realistic operational data
- Perform SQL and Python-based analysis
- Build an interactive BI dashboard using Apache Superset

---

## 🏗️ Tech Stack

- **Python**
- **Pandas**
- **NumPy**
- **MySQL**
- **Apache Superset**
- **Docker**
- **Matplotlib / Plotly**
- **Figma**
- **Git & GitHub**

---

## 📂 Project Structure

```text
TransitIQ/
│
├── data/
│   ├── GTFS datasets
│
├── database/
│   ├── 01_create_database.sql
│   ├── 02_create_gtfs_tables.sql
│   ├── 03_create_operational_tables.sql
│
├── notebooks/
│   ├── 01_import_gtfs.ipynb
│   ├── 02_generate_operational_data.ipynb
│   ├── 03_sql_analysis.ipynb
│
├── dashboard/
│
├── docs/
│
└── README.md
```

---

## 🗄️ Database Design

### GTFS Tables

- agency
- calendar
- calendar_date
- routes
- shapes
- stops
- trips
- stop_times

### Operational Tables

- depot
- buses
- drivers
- trip_actuals
- passenger_counts
- ticket_sales

---

## 🔄 Data Pipeline

```text
GTFS Data
     │
     ▼
MySQL Database
     │
     ▼
Python (Pandas)
     │
     ▼
Data Cleaning & Analysis
     │
     ▼
Apache Superset Dashboard
```

---

## 📊 Dashboard KPIs

- Total Trips
- Total Passengers
- Revenue
- Average Delay
- Fleet Utilisation
- Route Occupancy
- Peak Travel Hours
- Depot Performance
- Route Performance

---

## 📈 Expected Insights

Examples:

- Identify consistently delayed routes
- Analyse weekday vs weekend demand
- Compare depot performance
- Monitor fleet utilisation
- Discover peak operating hours
- Analyse passenger demand across routes

---

## 📌 Data Sources

- GTFS Transit Feed
- Synthetic Operational Data
- MySQL Relational Database

> GTFS provides the scheduled transit network while operational datasets such as passenger counts, delays and ticket sales are synthetically generated for demonstration purposes.

---

## 🚀 Future Scope

- Live GPS Integration
- Real-Time Dashboard
- Delay Prediction using Machine Learning
- Passenger Demand Forecasting
- Route Optimisation
- Predictive Maintenance
- Weather-aware Operations
