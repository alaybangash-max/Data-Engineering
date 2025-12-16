# Data Engineering Take-Home Assessment

This repository contains my solutions to the core and optional questions from the data engineering take-home exercise. Each question is implemented in a separate file to keep the work easy to follow, review, and reason about.

The focus throughout was on clarity, correctness, and approaches that would hold up in real production environments.

---

## Question 1 - Employee Count by Department (SQL)

**Approach**
- Aggregated employee records using `GROUP BY` on department and `COUNT(*)`.
- Sorted results in descending order by employee count.

**Why**
- This is the simplest and most efficient way to compute grouped counts in SQL.
- The query is easy to read, easy to maintain, and scales naturally as data grows.

---

## Question 2 - Most Expensive Product per Department (SQL)

**Approach**
- Joined the Product and Department tables.
- Used `MAX(UnitPrice)` to identify the highest-priced product per department.

**Why**
- Aggregating after the join ensures correctness without overcomplicating the query.
- Avoids unnecessary subqueries while remaining performant and readable.

---

## Question 3 - Average Transaction Amount from CSV(Python)

**Approach**
- Read the CSV file using Python’s built-in `csv` module.
- Calculated the average by maintaining a running total and record count.

**Why**
- Streaming the file avoids loading all data into memory.
- Uses standard library tooling that is reliable and appropriate for batch-style processing.

---

## Question 4 - Squaring Elements in a List (Python)

**Approach**
- Used a list comprehension to compute the square of each element.

**Why**
- This is idiomatic Python and clearly expresses the intent.
- Keeps the solution concise without sacrificing readability.

---

## Question 5 - Detecting Duplicates in an Array (Python)

**Approach**
- Compared the length of the original list to the length of a set created from it.

**Why**
- Achieves linear time complexity.
- Simple, expressive, and leverages Python’s built-in data structures effectively.

---

## Bonus Question 6 - Cloud ETL/ELT Pipeline Design

**Approach**
- Designed a batch-oriented, cloud-native ELT pipeline.
- Landed raw data in object storage and produced curated datasets for analytics.
- Used orchestration for scheduling, retries, and operational visibility.

**Why**
- Separating raw and curated data supports auditability and reprocessing.
- The design scales well as data volume and complexity increase.
- Aligns with common, proven patterns in modern data engineering.

---

## Bonus Question 7 - Most Recent Redemption Counts (BigQuery)

**Approach**
- Used window functions to select the most recent record per redemption date.
- Ordered records by ingestion timestamp to handle late-arriving data.

**Why**
- Correctly handles delayed inserts, which are common in analytical systems.
- Guarantees one deterministic record per day.
- Efficient and well-suited for BigQuery workloads.

---

## Bonus Question 8 - Database Model Design

**Approach**
- Designed a normalized relational schema around core business entities.
- Applied foreign keys, indexing, and partitioning where appropriate.

**Why**
- Ensures data integrity while remaining scalable.
- Supports high-volume transactional workloads.
- Designed with compliance, performance, and future extensibility in mind.

---

## Final Notes
- Solutions favor clarity over unnecessary complexity.
- Design decisions are grounded in real-world data engineering constraints.
- The repository structure reflects how production data work is typically organized.