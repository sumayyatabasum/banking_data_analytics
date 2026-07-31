-- =====================================================================
-- 04_insert_transactions.sql
-- Purpose : Generate 1000 realistic banking transactions.
-- =====================================================================

WITH account_list AS (
    SELECT
        account_id,
        ROW_NUMBER() OVER () AS rn
    FROM accounts
),
random_accounts AS (
    SELECT
        gs.id,
        al.account_id
    FROM generate_series(1,1000) gs(id)
    JOIN account_list al
      ON al.rn = ((gs.id - 1) % (SELECT COUNT(*) FROM account_list)) + 1
),
transaction_base AS (
    SELECT
        ra.account_id,
        CASE
            WHEN random() < 0.45 THEN 'CREDIT'
            ELSE 'DEBIT'
        END AS transaction_type
    FROM random_accounts ra 
)
INSERT INTO transactions
(
    account_id,
    transaction_type,
    amount,
    transaction_date,
    description
)
SELECT
    tb.account_id,
    tb.transaction_type,
    CASE
        WHEN tb.transaction_type='CREDIT' THEN
            ROUND(
                (
                CASE
                    WHEN random()<0.30 THEN random()*70000+30000      -- Salary
                    WHEN random()<0.60 THEN random()*25000+5000       -- Transfer
                    WHEN random()<0.80 THEN random()*15000+2000       -- Refund
                    ELSE random()*10000+1000                          -- Deposit
                END)::numeric
            ,2)
        ELSE
            ROUND(
                (
                CASE
                    WHEN random()<0.20 THEN random()*5000+500         -- ATM
                    WHEN random()<0.40 THEN random()*8000+500         -- Grocery
                    WHEN random()<0.60 THEN random()*3000+200         -- Recharge
                    WHEN random()<0.80 THEN random()*20000+5000       -- Rent
                    ELSE random()*15000+1000
                END)::numeric
            ,2)
    END AS amount,
    (
        a.open_date +
        FLOOR(
            random() *
            GREATEST(
                CURRENT_DATE-a.open_date,
                1
            )
        )::INT
    ) AS transaction_date,
    CASE
        WHEN tb.transaction_type='CREDIT' THEN
            (
                ARRAY[
                    'Salary Credit',
                    'Bank Transfer Received',
                    'Cash Deposit',
                    'Interest Credit',
                    'Refund Credit',
                    'Cheque Deposit'
                ]
            )[FLOOR(random()*6+1)::INT]
        ELSE
            (
                ARRAY[
                    'ATM Withdrawal',
                    'POS Payment',
                    'Online Purchase',
                    'Restaurant Payment',
                    'Fuel Payment',
                    'Utility Bill',
                    'Mobile Recharge',
                    'Insurance Premium',
                    'Loan EMI',
                    'Rent Payment',
                    'Grocery Shopping',
                    'Investment Transfer'
                ]
            )[FLOOR(random()*12+1)::INT]
    END AS description

FROM transaction_base tb
JOIN accounts a
ON tb.account_id=a.account_id;

-- Verification
SELECT COUNT(*) FROM transactions;

SELECT * FROM transactions LIMIT 10;

SELECT
transaction_type,
COUNT(*)
FROM transactions
GROUP BY transaction_type;

SELECT
description,
COUNT(*)
FROM transactions
GROUP BY description
ORDER BY COUNT(*) DESC;

SELECT
    account_id,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY account_id
ORDER BY total_transactions DESC
LIMIT 10;
