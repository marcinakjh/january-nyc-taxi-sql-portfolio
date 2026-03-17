# NYC Taxi Trip Analysis: SQL Portfolio Project

## Overview
This project analyzes 3.4 million NYC Yellow Taxi trips from January 2025 using PostgreSQL. 
The goal was to develop challenging analytical SQL queries that demonstrate advanced querying 
techniques on a large, real-world dataset.

## Dataset
- **Source:** NYC Taxi & Limousine Commission (TLC) Trip Record Data
- **File:** Yellow Taxi January 2025
- **Rows:** 3,475,226
- **Tool:** PostgreSQL 18 via pgAdmin 4

## Analytical Questions & SQL Concepts

### Query 1: Tip Behavior by Time of Day and Payment Type
Do credit card users tip more at certain hours? Is tipping a time-of-day phenomenon or purely 
a payment method one?

**Concepts:** EXTRACT, CASE WHEN, NULLIF, aggregate functions, WHERE filtering

---

### Query 2: Percentile Fare Analysis by Pickup Zone
Which pickup zones have the widest fare variance? Median, 90th percentile, and IQR, not just averages.

**Concepts:** PERCENTILE_CONT ordered-set aggregates, IQR calculation, HAVING clause

---

### Query 3: Rolling 7-Day Trip Volume Trend
Smoothing out daily noise to reveal real demand trends. Do holidays show clear dips?

**Concepts:** CTEs, window functions, ROWS BETWEEN frames, date casting, time-series analysis

---

### Query 4: Top Pickup to Dropoff Corridors by Hour of Week
Which zone pairs dominate during Friday rush vs Sunday morning?

**Concepts:** Multi-CTE pipeline, RANK() with PARTITION BY, TO_CHAR, top-N per group pattern

---

## Key Findings
- **Credit card users tip ~25–30%** regardless of hour, but absolute tip amounts spike in early 
  morning due to longer airport trips
- **Airport zones (132, 265) have the highest fare variance**. Same pickup location produces 
  wildly different fares depending on destination
- **January 1st shows a clear demand dip** followed by a steady climb through mid-January
- **Zones 236 and 237 (Midtown Manhattan) dominate weekday daytime** while zone 79 (East Village) 
  dominates weekend nights

## How to Run
1. Download the NYC TLC Yellow Taxi data from [nyc.gov/tlc](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page)
2. Convert the Parquet file to CSV using pandas
3. Create a PostgreSQL database and load the CSV
4. Run each query file in pgAdmin or any PostgreSQL client
