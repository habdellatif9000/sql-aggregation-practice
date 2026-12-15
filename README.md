# SQL Practice: Aggregations and JOINs

A collection of SQL queries I wrote while learning data analysis, using the **Parch & Posey** practice database (a fictional paper company). The queries answer business questions about orders, accounts, sales reps, regions, and web events.

## Why this project
I spent more than a decade in restaurant operations and quality management, where decisions depend on sales, cost, and audit numbers. I'm now building the SQL skills to analyze that kind of data directly.

## Skills demonstrated
- Joining 2 to 4 tables (`JOIN ... ON`)
- Aggregate functions: `SUM`, `AVG`, `MIN`, `COUNT`
- Grouping and sorting results: `GROUP BY`, `ORDER BY`, `LIMIT`
- Column aliases and consistent formatting for readable queries

## Database

| Table | Description |
|---|---|
| `accounts` | Customer companies and their primary contact |
| `orders` | Orders with paper quantities and amounts in USD |
| `web_events` | Web events by account and marketing channel |
| `sales_reps` | Sales representatives and their region |
| `region` | Sales regions |

## Questions answered

**Part 1: Aggregations and JOINs**
1. Which account placed the earliest order?
2. Total sales in USD per account
3. Channel and account of the most recent web event
4. Number of times each channel was used
5. Primary contact of the earliest web event
6. Smallest order per account in USD
7. Number of sales reps per region

**Part 2: GROUP BY with multiple tables**
1. Average quantity of each paper type per account
2. Average amount spent on each paper type per account
3. Channel usage per sales rep
4. Channel usage per region

## How to run
1. Load the Parch & Posey database into PostgreSQL.
2. Open `sql_aggregation_practice.sql` in pgAdmin, DBeaver, or `psql`.
3. Run each query separately.

## Next steps
- `HAVING`, `CASE`, and subqueries
- Window functions
- An original project using restaurant sales and food-safety audit data

## Author
**Hatem Abdellatif**
[LinkedIn](https://www.linkedin.com/in/hatem-abdellatif-254a85373)
