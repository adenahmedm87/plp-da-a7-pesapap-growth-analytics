-- Question mapping a-h is assumed: the supplied brief and lesson omit the exact questions.
-- Transaction amounts are payment value, not PesaPap fee revenue.

-- name: validation
-- Validation: how many transactions occur before the associated user's signup date?
SELECT COUNT(*) AS raw_transactions,
       SUM(CASE WHEN t.txn_date < u.signup_date THEN 1 ELSE 0 END) AS before_signup,
       COUNT(DISTINCT CASE WHEN t.txn_date < u.signup_date THEN t.user_id END) AS affected_users,
       ROUND(100.0 * SUM(CASE WHEN t.txn_date < u.signup_date THEN 1 ELSE 0 END) / COUNT(*), 2) AS excluded_pct,
       SUM(CASE WHEN t.txn_date < u.signup_date THEN t.amount ELSE 0 END) AS excluded_value_kes
FROM transactions AS t JOIN users AS u ON u.user_id = t.user_id;

-- name: a
-- a: What are valid transaction count, payment value, active users and mean transaction value?
SELECT COUNT(*) AS transaction_count, SUM(amount) AS payment_value_kes,
       COUNT(DISTINCT user_id) AS active_users, AVG(amount) AS mean_transaction_value_kes
FROM valid_transactions;

-- name: b
-- b: Which counties account for the largest valid payment value?
SELECT u.county, COUNT(*) AS transactions, COUNT(DISTINCT t.user_id) AS active_users,
       SUM(t.amount) AS payment_value_kes, AVG(t.amount) AS mean_transaction_value_kes
FROM valid_transactions AS t JOIN users AS u ON u.user_id = t.user_id
GROUP BY u.county ORDER BY payment_value_kes DESC, u.county;

-- name: c
-- c: Which products lead by transaction value, volume and value share?
SELECT product, COUNT(*) AS transactions, SUM(amount) AS payment_value_kes,
       ROUND(100.0 * SUM(amount) / (SELECT SUM(amount) FROM valid_transactions), 2) AS value_share_pct
FROM valid_transactions GROUP BY product ORDER BY payment_value_kes DESC, product;

-- name: d
-- d: How do acquisition channels compare on registered users, activated users and value?
SELECT u.acquisition_channel, COUNT(DISTINCT u.user_id) AS registered_users,
       COUNT(DISTINCT t.user_id) AS activated_users,
       ROUND(100.0 * COUNT(DISTINCT t.user_id) / COUNT(DISTINCT u.user_id), 2) AS observed_activation_pct,
       COUNT(t.txn_id) AS transactions, COALESCE(SUM(t.amount), 0) AS payment_value_kes
FROM users AS u LEFT JOIN valid_transactions AS t ON t.user_id = u.user_id
GROUP BY u.acquisition_channel ORDER BY payment_value_kes DESC;

-- name: e
-- e: Which users made at least five valid transactions? HAVING filters aggregated groups.
SELECT user_id, COUNT(*) AS transactions, SUM(amount) AS payment_value_kes
FROM valid_transactions GROUP BY user_id HAVING COUNT(*) >= 5
ORDER BY payment_value_kes DESC, user_id;

-- name: f
-- f: Which registered users have no observed valid transaction?
SELECT u.user_id, u.signup_date, u.county, u.acquisition_channel
FROM users AS u LEFT JOIN valid_transactions AS t ON t.user_id = u.user_id
WHERE t.txn_id IS NULL ORDER BY u.user_id;

-- name: g
-- g: How do monthly payment value and active users change, with incomplete periods flagged?
WITH monthly AS (
    SELECT strftime('%Y-%m', txn_date) AS month, COUNT(*) AS transactions,
           SUM(amount) AS payment_value_kes, COUNT(DISTINCT user_id) AS active_users
    FROM valid_transactions GROUP BY strftime('%Y-%m', txn_date)
), coverage AS (
    SELECT MIN(txn_date) AS first_date, MAX(txn_date) AS last_date FROM transactions
), changes AS (
    SELECT *, LAG(payment_value_kes) OVER (ORDER BY month) AS previous_value_kes FROM monthly
)
SELECT c.*, ROUND(100.0 * (payment_value_kes - previous_value_kes) / NULLIF(previous_value_kes, 0), 2) AS mom_growth_pct,
       CASE WHEN month = substr(first_date, 1, 7) AND strftime('%d', first_date) != '01' THEN 'Incomplete start'
            WHEN month = substr(last_date, 1, 7) AND date(last_date) != date(last_date, 'start of month', '+1 month', '-1 day') THEN 'Incomplete end'
            ELSE 'Complete' END AS coverage
FROM changes AS c CROSS JOIN coverage ORDER BY month;

-- name: h
-- h: What are county monthly value, cumulative value, MoM growth and direction?
WITH monthly AS (
    SELECT u.county, strftime('%Y-%m', t.txn_date) AS month, SUM(t.amount) AS payment_value_kes
    FROM valid_transactions AS t JOIN users AS u ON u.user_id = t.user_id
    GROUP BY u.county, strftime('%Y-%m', t.txn_date)
), changes AS (
    SELECT *, LAG(payment_value_kes) OVER (PARTITION BY county ORDER BY month) AS previous_value_kes,
           SUM(payment_value_kes) OVER (PARTITION BY county ORDER BY month ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_value_kes
    FROM monthly
)
SELECT *, ROUND(100.0 * (payment_value_kes - previous_value_kes) / NULLIF(previous_value_kes, 0), 2) AS mom_growth_pct,
       CASE WHEN previous_value_kes IS NULL THEN 'No prior month'
            WHEN payment_value_kes > previous_value_kes THEN 'Increase'
            WHEN payment_value_kes < previous_value_kes THEN 'Decrease' ELSE 'Unchanged' END AS direction
FROM changes ORDER BY county, month;
