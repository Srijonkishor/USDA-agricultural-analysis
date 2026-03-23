# USDA Agricultural Production Analysis

A SQL portfolio project analysing agricultural commodity production across US states using a self-built relational database.

---

## Project Overview

This project involves building a multi-table relational database from raw CSV files and writing SQL queries to answer real business questions about agricultural production trends across the United States.

The focus is on extracting meaningful insights from data — identifying patterns, anomalies, and state-level trends — skills directly applicable to data-driven decision making in operations and trust and safety environments.

---

## Database Structure

The database consists of 7 tables:

| Table | Description |
|---|---|
| milk_production | Annual and periodic milk production by state |
| cheese_production | Cheese production values by state and period |
| honey_production | Honey production by state and year |
| yogurt_production | Yogurt production by state and period |
| coffee_production | Coffee production by state and year |
| egg_production | Egg production by state and period |
| state_lookup | Reference table mapping state names to ANSI codes |

All production tables connect to state_lookup via the State_ANSI key.

---

## Skills Demonstrated

- Database design and creation from raw CSV files
- Multi-table JOIN operations (INNER JOIN, LEFT JOIN)
- Aggregate functions (SUM, AVG, COUNT, MAX, MIN)
- Subqueries including nested subqueries
- Filtering with WHERE, HAVING, IN, IS NULL, IS NOT NULL
- String functions (LOWER, UPPER, SUBSTR)
- Date functions using STRFTIME
- Conditional logic with CASE statements
- ON clause filtering for LEFT JOIN accuracy

---

## Business Questions Answered

1. What was the total milk production for 2023?
2. Which states had cheese production greater than 100 million in April 2023?
3. Which states produced both honey and milk in 2022?
4. What was the average honey production in 2022?
5. What are the ANSI codes for all US states?
6. Which states had no cheese production in April 2023?
7. What was the total yogurt production in 2022 for states that also had cheese production data in 2023?
8. Which states are missing from milk production data in 2023?
9. What was the total yogurt production per state in 2022 for states that also produced cheese?
10. What was the average coffee production for years where honey production exceeded 1 million?

---

## Tools Used

- SQLite
- DBeaver Community Edition
- Raw USDA CSV data files

---

## Key Learnings

Building this project involved not just writing queries but thinking analytically about each business problem before writing a single line of code. The approach of mapping out the problem first — identifying the right tables, join types, and filter conditions — before writing SQL is a habit that translates directly to real world data analysis work.

---

## About

This project was completed as part of the UC Davis SQL for Data Science course on Coursera. It represents a practical application of SQL skills toward data-driven operations and trust and safety analytics.
