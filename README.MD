# 📌 Project: End-to-End Demand Forecasting & Inventory Optimization System

## 📍 Context (Why this project?)

Retail and supply-chain businesses constantly struggle with:
- Stock-outs -> lost sales & unhappy customers
- Over-stocking -> high holding costs & wastage

Most forecasting projects stop at "predict demand"
This project goes one step further:
    Forecast demand -> translate it into inventory decisions -> visualize business actions

The system is designed with a real-world data architecture and tools commonly used in European data teams.

## 🎯 Business Objectives

1. Forecast item-level demand across stores
2. Quantify demand uncertainity
3. Define inventory control policies (safety stock & reorder points)
4. Generate actionable reorders alerts
5. Present insights via an executive-ready dashboard

## 🧱 Architecture Overview (Bronze -> Silver -> Gold)

This project follows a Lakehouse-style data architecture:

### 🔹 Bronze Layer - Raw Data
- Raw sales transactions ingested as-is
- No transformations
- Purpose: traceability & reproducibility

### 🔸 Silver Layer - Cleaned & Standardized
- Data cleaning (types, nulls, consistency)
- Business logic applied (daily aggregation)
- Outliers handled

### 🟡 Gold Layer - Business-Ready Tables
- Features for forecasting
- Aggregated metrics for BI tools
- Inventory policy calculations

## 📚 Tech Stack

| Layer                    | Tools                 |
|--------------------------|-----------------------|
| Data Processing          | Databricks (Spark)    |
| SQL Analytics            | Spark SQL             |
| Forecasting              | ML models             |
| Visuaization             | Tableau Public        |

## 📊 Dataset

Source: Store Item Demand Forecasting Dataset
- Daily sales for multiple items across multiple stores
- Time span: multiple years
- Granularity suitable for operational planning

## 🔍 Key Analysis & Modeling Steps

### 1. SQL-Based Demand Analytics
- Average daily demand per item/store
- Demand variability (standard deviation)
- High-risk demand segments

### 2. Forecasting Models

#### Modeling Approach
- Used feature-based demand forecasting instead of classical ARIMA-style models to enable scalability across many store–item combinations
- Modeled demand using:
    - Historical sales patterns
    - Calendar effects (day of week, month, seasonal trends)
- Framed forecasting as a supervised regression problem using time-aware tain/test splits

#### Why feature-based forecasting?
- Classical time-series models do not scale well across thousands of series
- Feature-based models integrate naturally with inventory optimization logic
- This approach reflects how forecasting is often implemented in real production systems

### 3. Inventory Optimization Logic

Implemented classical inventory control concepts:
- Safety Stock
- Reorder Point
- Reorder Flag

Based on:
- Demand mean
- Demand variability
- Lead time
- Target service level

## 📈 Tableau Dashboard

Tableau dashboard provides:

### 🔹 Executive View
- Overall demand trends
- Inventory risk summary

### 🔹 Operational View
- Reorder alerts by stock & item
- Safety stock vs actual demand
- Priority list for replenishment

## 💡 Business Insights (Examples)

- Items with high average demand but low variability are over-stocked
- Few high-variance items drive most inventory risk
- Inventory policies reduce unnecessary reorders while maintaining service levels