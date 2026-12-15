/*
=============================================================================
SQL Practice: Aggregations and JOINs
Dataset : Parch & Posey (paper company practice database)
Database: PostgreSQL
Author  : Hatem Abdellatif
=============================================================================
Tables used:
    accounts   (id, name, website, primary_poc, sales_rep_id, ...)
    orders     (id, account_id, occurred_at, standard_qty, gloss_qty, poster_qty,
                standard_amt_usd, gloss_amt_usd, poster_amt_usd, total_amt_usd, ...)
    web_events (id, account_id, occurred_at, channel)
    sales_reps (id, name, region_id)
    region     (id, name)
=============================================================================
*/


/* ===========================================================================
   PART 1: Aggregations and JOINs
   =========================================================================== */

-- 1. Which account (by name) placed the earliest order?
--    Return the account name and the date of the order.
SELECT
    a.name AS account_name,
    o.occurred_at AS order_date
FROM accounts AS a
JOIN orders AS o
    ON a.id = o.account_id
ORDER BY o.occurred_at ASC
LIMIT 1;


-- 2. Find the total sales in USD for each account.
--    Return the company name and the total sales of its orders in USD.
SELECT
    a.name AS account_name,
    SUM(o.total_amt_usd) AS total_sales_usd
FROM accounts AS a
JOIN orders AS o
    ON a.id = o.account_id
GROUP BY a.name
ORDER BY a.name;


-- 3. Via what channel did the most recent web_event occur, and which account
--    was associated with it? Return the date, channel, and account name.
SELECT
    w.occurred_at AS event_date,
    w.channel,
    a.name AS account_name
FROM web_events AS w
JOIN accounts AS a
    ON w.account_id = a.id
ORDER BY w.occurred_at DESC
LIMIT 1;


-- 4. Find the total number of times each channel from web_events was used.
--    Return the channel and the number of times it was used.
SELECT
    channel,
    COUNT(*) AS times_used
FROM web_events
GROUP BY channel
ORDER BY times_used DESC;


-- 5. Who was the primary contact associated with the earliest web_event?
SELECT
    a.primary_poc
FROM web_events AS w
JOIN accounts AS a
    ON a.id = w.account_id
ORDER BY w.occurred_at ASC
LIMIT 1;


-- 6. What was the smallest order placed by each account in terms of total USD?
--    Return the account name and the amount, from smallest to largest.
SELECT
    a.name AS account_name,
    MIN(o.total_amt_usd) AS smallest_order_usd
FROM accounts AS a
JOIN orders AS o
    ON a.id = o.account_id
GROUP BY a.name
ORDER BY smallest_order_usd ASC;


-- 7. Find the number of sales reps in each region.
--    Return the region and the number of sales reps, from fewest to most.
SELECT
    r.name AS region_name,
    COUNT(s.id) AS number_of_sales_reps
FROM region AS r
JOIN sales_reps AS s
    ON r.id = s.region_id
GROUP BY r.name
ORDER BY number_of_sales_reps ASC;


/* ===========================================================================
   PART 2: GROUP BY with multiple tables
   =========================================================================== */

-- 1. For each account, determine the average quantity of each paper type
--    purchased across its orders.
SELECT
    a.name AS account_name,
    AVG(o.standard_qty) AS avg_standard_qty,
    AVG(o.gloss_qty) AS avg_gloss_qty,
    AVG(o.poster_qty) AS avg_poster_qty
FROM accounts AS a
JOIN orders AS o
    ON a.id = o.account_id
GROUP BY a.name
ORDER BY a.name;


-- 2. For each account, determine the average amount spent per order
--    on each paper type.
SELECT
    a.name AS account_name,
    AVG(o.standard_amt_usd) AS avg_standard_amt_usd,
    AVG(o.gloss_amt_usd) AS avg_gloss_amt_usd,
    AVG(o.poster_amt_usd) AS avg_poster_amt_usd
FROM accounts AS a
JOIN orders AS o
    ON a.id = o.account_id
GROUP BY a.name
ORDER BY a.name;


-- 3. Determine how many times each channel was used in web_events
--    for each sales rep. Highest number of occurrences first.
SELECT
    s.name AS sales_rep_name,
    w.channel,
    COUNT(*) AS num_occurrences
FROM sales_reps AS s
JOIN accounts AS a
    ON s.id = a.sales_rep_id
JOIN web_events AS w
    ON a.id = w.account_id
GROUP BY s.name, w.channel
ORDER BY num_occurrences DESC;


-- 4. Determine how many times each channel was used in web_events
--    for each region. Highest number of occurrences first.
SELECT
    r.name AS region_name,
    w.channel,
    COUNT(*) AS num_occurrences
FROM region AS r
JOIN sales_reps AS s
    ON r.id = s.region_id
JOIN accounts AS a
    ON s.id = a.sales_rep_id
JOIN web_events AS w
    ON a.id = w.account_id
GROUP BY r.name, w.channel
ORDER BY num_occurrences DESC;
