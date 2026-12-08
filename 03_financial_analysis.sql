USE insurance_analytics;

-- Calculate total claims payments
SELECT SUM(amount) AS total_payments
FROM payments;

-- Identify potential duplicate payments
SELECT payment_reference,
       COUNT(*) AS payment_count
FROM payments
GROUP BY payment_reference
HAVING COUNT(*) > 1;

-- Review potential duplicate transactions
SELECT *
FROM payments
WHERE payment_reference IN (
    'REF0017',
    'REF0085',
    'REF0195'
)
ORDER BY payment_reference;

-- Calculate potential duplicate payment amounts
SELECT payment_reference,
       amount,
       COUNT(*) AS payment_count,
       (COUNT(*) - 1) * amount AS duplicate_amount
FROM payments
GROUP BY payment_reference, claim_id, payment_date, amount
HAVING COUNT(*) > 1;

-- Identify payments without matching claims
SELECT p.payment_id,
       p.claim_id,
       p.payment_date,
       p.amount,
       p.payment_reference
FROM payments p
LEFT JOIN claims c
    ON p.claim_id = c.claim_id
WHERE c.claim_id IS NULL;

-- Identify negative and zero-dollar payments
SELECT *
FROM payments
WHERE amount <= 0
ORDER BY amount;

-- Analyze monthly payment trends
SELECT
    DATE_FORMAT(payment_date, '%Y-%m') AS payment_month,
    COUNT(*) AS payment_count,
    SUM(amount) AS total_payments,
    ROUND(AVG(amount), 2) AS average_payment
FROM payments
GROUP BY payment_month
ORDER BY payment_month;

-- Calculate month-over-month payment changes
WITH monthly_payments AS (
    SELECT
        DATE_FORMAT(payment_date, '%Y-%m') AS payment_month,
        SUM(amount) AS total_payments
    FROM payments
    GROUP BY payment_month
)
SELECT
    payment_month,
    total_payments,
    LAG(total_payments) OVER (
        ORDER BY payment_month
    ) AS previous_month_payments,
    ROUND(
        (total_payments - LAG(total_payments) OVER (
            ORDER BY payment_month
        )) / LAG(total_payments) OVER (
            ORDER BY payment_month
        ) * 100, 2
    ) AS percentage_change
FROM monthly_payments
ORDER BY payment_month;

-- Analyze financial payments by claim type
SELECT
    c.claim_type,
    COUNT(DISTINCT c.claim_id) AS total_claims,
    COUNT(p.payment_id) AS payment_count,
    SUM(p.amount) AS total_payments,
    ROUND(AVG(p.amount), 2) AS average_payment
FROM claims c
INNER JOIN payments p
    ON c.claim_id = p.claim_id
GROUP BY c.claim_type
ORDER BY total_payments DESC;

-- Analyze financial payments by state
SELECT
    c.state,
    COUNT(DISTINCT c.claim_id) AS total_claims,
    COUNT(p.payment_id) AS payment_count,
    SUM(p.amount) AS total_payments,
    ROUND(AVG(p.amount), 2) AS average_payment
FROM claims c
INNER JOIN payments p
    ON c.claim_id = p.claim_id
GROUP BY c.state
ORDER BY total_payments DESC;

-- Compare claim reserves against actual payments
SELECT
    c.claim_id,
    c.claim_type,
    c.state,
    c.status,
    c.reserve_amount,
    COALESCE(SUM(p.amount), 0) AS total_paid,
    COALESCE(SUM(p.amount), 0)
        - c.reserve_amount AS reserve_variance
FROM claims c
LEFT JOIN payments p
    ON c.claim_id = p.claim_id
GROUP BY
    c.claim_id,
    c.claim_type,
    c.state,
    c.status,
    c.reserve_amount
HAVING reserve_variance > 0
ORDER BY reserve_variance DESC;

-- Calculate potential duplicate payment adjustments
WITH duplicate_payments AS (
    SELECT
        payment_reference,
        claim_id,
        payment_date,
        amount,
        (COUNT(*) - 1) * amount AS duplicate_amount
    FROM payments
    GROUP BY
        payment_reference,
        claim_id,
        payment_date,
        amount
    HAVING COUNT(*) > 1
)
SELECT
    (SELECT SUM(amount)
     FROM payments) AS original_total_payments,

    COALESCE(SUM(duplicate_amount), 0)
        AS potential_duplicate_amount,

    (SELECT SUM(amount) FROM payments)
        - COALESCE(SUM(duplicate_amount), 0)
        AS adjusted_total_payments
FROM duplicate_payments;

-- Calculate duplicate payment impact percentage
WITH duplicate_payments AS (
    SELECT
        payment_reference,
        claim_id,
        payment_date,
        amount,
        (COUNT(*) - 1) * amount AS duplicate_amount
    FROM payments
    GROUP BY
        payment_reference,
        claim_id,
        payment_date,
        amount
    HAVING COUNT(*) > 1
)
SELECT
    SUM(duplicate_amount) AS potential_financial_impact,
    ROUND(
        SUM(duplicate_amount) /
        (SELECT SUM(amount) FROM payments) * 100,
        2
    ) AS duplicate_impact_percentage
FROM duplicate_payments;