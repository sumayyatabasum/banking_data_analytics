-- =====================================================================
-- 03_insert_accounts.sql
-- Purpose : Generate 1-2 accounts per customer (~300 accounts total).
-- Run as  : psql -d banking_analytics -f 03_insert_accounts.sql
--
-- NOTE: the number of accounts per customer is pre-computed in the
-- `cust_flag` CTE (one random() call per customer row). This is
-- deliberate -- if the random draw is instead placed directly inside
-- a CROSS JOIN LATERAL generate_series(1, 1 + floor(random()*2)::int)
-- bound, PostgreSQL's planner can hoist/filter-push the volatile
-- expression so it is evaluated once for the whole query instead of
-- once per customer, silently giving every customer the same count.
-- =====================================================================

WITH cust_flag AS(
    SELECT customer_id,
    signup_date,
    1 + (random() < 0.5)::int AS num_accounts
    FROM customers
),
expanded AS (
    SELECT cf.customer_id,
    cf.signup_date,
    row_number() OVER() AS rn
    FROM cust_flag cf
    CROSS JOIN LATERAL generate_series(1, cf.num_accounts) AS n
)
INSERT INTO accounts(customer_id, account_number, account_type, open_date, balance)
SELECT e.customer_id,
'ACC' || LPAD(e.rn::text, 8, '0') AS account_number,
account_types[1+ floor(random()*array_length(account_types,1))::int] AS account_type,
(e.signup_date + floor(random()* GREATEST(CURRENT_DATE - e.signup_date,1))::int) AS open_date,
ROUND((random()*495000 + 5000)::numeric,2) AS balance 
FROM expanded e
CROSS JOIN LATERAL(
    SELECT ARRAY['Savings','Current','Loan'] AS account_types
) AS lookup;

-- verification
SELECT COUNT(*) FROM accounts;
SELECT * FROM accounts LIMIT 10;