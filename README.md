# Delivery Operations SQL Project

## Overview

This project simulates a delivery operations database and explores key business questions using MySQL.

The goal of this project is to simulate delivery operations while demonstrating core data analysis skills, including:
- joining relational datasets
- aggregating and summarizing data
- deriving business metrics
- analyzing event-based data
- using advanced SQL techniques like window functions and subqueries

---

## Database Schema

The database models a simplified delivery system with four tables:

- **customers** – customer information and location  
- **drivers** – delivery drivers and their assigned hubs  
- **deliveries** – individual delivery records  
- **delivery_events** – timestamped events for each delivery

### Relationships

    customers -> deliveries -> delivery_events
    drivers   -> deliveries

---

## Key Analyses

### 1. Delivery Volume Analysis

- Deliveries per driver  
- Deliveries per customer and city  
- Deliveries per driver per day  

**Purpose:** Understand workload distribution and operational demand.

---

### 2. Driver Performance Metrics

- Total miles driven per driver  
- Total packages delivered  
- Failed deliveries per driver  
- On-time vs late delivery classification  

**Purpose:** Evaluate efficiency and reliability of delivery operations.

---

### 3. On-Time Delivery KPI

Deliveries are classified as:

- **On Time:** delivered_at ≤ promised_date  
- **Late:** delivered_at > promised_date  
- **Not Delivered:** delivered_at IS NULL  

From this, the project calculates:
- total deliveries  
- on-time deliveries  
- on-time delivery rate  

---

### 4. Event-Based Analysis

Each delivery has multiple events (e.g., picked up, out for delivery, delivered).

Key query:
- **Latest event per delivery**
- **Time between delivery events**

The first uses a correlated subquery to identify the most recent event for each delivery; the second uses a LAG() window function and another derived column.

---

### 5. Driver Ranking (Window Functions)

Drivers are ranked based on delivery volume using:

- `RANK()` window function  
- ranking within a day using `PARTITION BY`  

Example:
- rank drivers by number of deliveries per day  

---
## Featured Queries

This project includes several queries demonstrating more advanced analytical techniques:

### Latest event per delivery
Identifies the most recent event of each delivery using a correlated subquery.

### Time between delivery events
Uses `LAG()` to calculate time differences between delivery stages.

### On-time delivery rate
Combines `CASE` logic and aggregation to compute a key business metric.

### Driver ranking by delivery volume
Uses `RANK()` and `PARTITION BY` to compare driver performance overall and by day.

---

## Key SQL Concepts Demonstrated

- `JOIN` (INNER, LEFT)  
- `GROUP BY` and `HAVING`  
- Aggregate functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`)  
- `CASE` expressions for classification  
- Correlated subqueries  
- Window functions (`RANK()`, `ROW_NUMBER()`, `LAG()`, `PARTITION BY`)  
- Handling `NULL` values in analysis  

---

## Example Questions Answered

- How many deliveries does each driver handle?  
- Which drivers handle the most deliveries per day?  
- What is the on-time delivery rate?  
- Which deliveries failed or are still in progress?  
- What is the latest status of each delivery?  

---

## Data

Data for this project is stored in CSV files and loaded into MySQL. It was intentionally designed to support multiple outcomes for metrics like late deliveries and the number of events per delivery.

The dataset was expanded to specifically include:
- multiple deliveries per driver per day  
- variation in delivery outcomes  
- realistic timestamps for delivery completion  

---

## Tools Used

- MySQL  
- SQL (queries and analysis)  
- Python (data loading via CSV)  
- Git / GitHub

---

## What This Project Demonstrates

This project showcases the ability to:
- design and query a relational database  
- translate business questions into SQL queries  
- build meaningful operational metrics  
- use intermediate SQL features in realistic scenarios  

---

## Notes

This project is designed as a learning-focused simulation of real-world delivery operations and does not represent production data.