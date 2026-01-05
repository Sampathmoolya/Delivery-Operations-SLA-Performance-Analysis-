# blinkit-delivery-operations-analysis
# Blinkit Delivery Operations Analysis

## 📌 Project Overview
This project analyzes last-mile delivery operations data to identify the **real drivers of SLA breaches**.  
The objective is to move beyond surface-level dashboards and test common assumptions around riders, peak hours, and geographic zones.

## 🎯 Business Problem
Delivery SLAs were frequently breached, but the root cause was unclear.

Common assumptions:
- Rider inefficiency
- Peak-hour congestion
- Zone-level delays

This analysis aims to validate or reject these assumptions using data.

## 📊 Dataset
- ~39,000+ delivery orders
- Order-level delivery metrics
- Time, zone, store, and rider attributes

*(Dataset used for educational and analytical purposes)*

## 🔍 Key Questions Answered
- Are SLA breaches driven by **individual rider performance**?
- Do **peak hours** significantly impact delivery time and SLA?
- Are delays **zone-driven or store-driven**?

## 💡 Key Insights
- ❌ SLA breaches are **not primarily caused by riders**
- ❌ Peak vs non-peak performance shows **minimal difference**
- ✅ SLA breaches are **system-wide and store-driven**
- ✅ Zone-level aggregation is insufficient, indicating **micro-level operational issues** (routing, store readiness, traffic)

## 📈 Dashboards
A 3-page Power BI dashboard covering:
- Overall SLA performance and KPIs
- Zone and store-level comparisons
- Top contributors to SLA breaches
- Drill-down analysis for operational insights

## 🛠 Tools & Technologies
- **SQL** – Data aggregation and KPI calculations  
- **Python** – Data cleaning, EDA, GeoPandas validation  
- **Power BI** – Interactive dashboards and visual analytics  

## 🚧 Limitations
- Traffic and route-level data not available
- Zone-level aggregation may mask route-specific delays

## 🔮 Next Steps
- Distance-based and route-level analysis
- Integration of real-time traffic data
- Store dispatch and routing optimization analysis

## 📁 Project Type
Operations Analytics | Last-Mile Delivery | Business Intelligence
