-- ============================================
-- CHURCH FINANCE DATABASE - SAMPLE QUERIES
-- ============================================

-- ========================================
-- 1. MEMBER INFORMATION QUERIES
-- ========================================

-- View all active members
SELECT 
    member_id,
    first_name || ' ' || last_name AS full_name,
    join_date,
    status
FROM members
WHERE status = 'active'
ORDER BY join_date;

-- Count total members by status
SELECT 
    status,
    COUNT(*) AS member_count
FROM members
GROUP BY status;

-- ========================================
-- 2. INCOME ANALYSIS QUERIES
-- ========================================

-- Total income summary
SELECT 
    SUM(amount) AS total_income,
    COUNT(*) AS transaction_count,
    AVG(amount) AS average_donation,
    MIN(amount) AS smallest_donation,
    MAX(amount) AS largest_donation
FROM income;

-- Income by category
SELECT 
    ic.category_name,
    COUNT(i.income_id) AS transaction_count,
    SUM(i.amount) AS total_amount,
    AVG(i.amount) AS average_amount
FROM income i
JOIN income_categories ic ON i.category_id = ic.category_id
GROUP BY ic.category_name
ORDER BY total_amount DESC;

-- Income by member (top contributors)
SELECT 
    m.first_name || ' ' || m.last_name AS member_name,
    COUNT(i.income_id) AS contributions,
    SUM(i.amount) AS total_given,
    AVG(i.amount) AS average_contribution
FROM income i
JOIN members m ON i.member_id = m.member_id
GROUP BY m.member_id, m.first_name, m.last_name
ORDER BY total_given DESC;

-- Monthly income summary
SELECT 
    TO_CHAR(date_received, 'YYYY-MM') AS month,
    COUNT(*) AS transaction_count,
    SUM(amount) AS total_income
FROM income
GROUP BY TO_CHAR(date_received, 'YYYY-MM')
ORDER BY month;

-- Detailed income report with member and category info
SELECT 
    i.income_id,
    i.date_received,
    m.first_name || ' ' || m.last_name AS member_name,
    ic.category_name,
    i.amount
FROM income i
JOIN members m ON i.member_id = m.member_id
JOIN income_categories ic ON i.category_id = ic.category_id
ORDER BY i.date_received DESC, i.amount DESC;

-- ========================================
-- 3. EXPENSE ANALYSIS QUERIES
-- ========================================

-- Total expense summary
SELECT 
    SUM(amount) AS total_expenses,
    COUNT(*) AS transaction_count,
    AVG(amount) AS average_expense,
    MIN(amount) AS smallest_expense,
    MAX(amount) AS largest_expense
FROM expenses;

-- Expenses by category
SELECT 
    ec.category_name,
    COUNT(e.expense_id) AS transaction_count,
    SUM(e.amount) AS total_amount,
    AVG(e.amount) AS average_amount
FROM expenses e
JOIN expense_categories ec ON e.category_id = ec.category_id
GROUP BY ec.category_name
ORDER BY total_amount DESC;

-- Monthly expense summary
SELECT 
    TO_CHAR(date_spent, 'YYYY-MM') AS month,
    COUNT(*) AS transaction_count,
    SUM(amount) AS total_expenses
FROM expenses
GROUP BY TO_CHAR(date_spent, 'YYYY-MM')
ORDER BY month;

-- Detailed expense report
SELECT 
    e.expense_id,
    e.date_spent,
    ec.category_name,
    e.description,
    e.amount
FROM expenses e
JOIN expense_categories ec ON e.category_id = ec.category_id
ORDER BY e.date_spent DESC, e.amount DESC;

-- Top 5 largest expenses
SELECT 
    e.date_spent,
    ec.category_name,
    e.description,
    e.amount
FROM expenses e
JOIN expense_categories ec ON e.category_id = ec.category_id
ORDER BY e.amount DESC
LIMIT 5;

-- ========================================
-- 4. FINANCIAL SUMMARY QUERIES
-- ========================================

-- Overall financial summary
SELECT 
    (SELECT SUM(amount) FROM income) AS total_income,
    (SELECT SUM(amount) FROM expenses) AS total_expenses,
    (SELECT SUM(amount) FROM income) - (SELECT SUM(amount) FROM expenses) AS net_balance;

-- Monthly financial comparison
SELECT 
    COALESCE(i.month, e.month) AS month,
    COALESCE(i.total_income, 0) AS total_income,
    COALESCE(e.total_expenses, 0) AS total_expenses,
    COALESCE(i.total_income, 0) - COALESCE(e.total_expenses, 0) AS net_balance
FROM 
    (SELECT TO_CHAR(date_received, 'YYYY-MM') AS month, SUM(amount) AS total_income 
     FROM income GROUP BY TO_CHAR(date_received, 'YYYY-MM')) i
FULL OUTER JOIN 
    (SELECT TO_CHAR(date_spent, 'YYYY-MM') AS month, SUM(amount) AS total_expenses 
     FROM expenses GROUP BY TO_CHAR(date_spent, 'YYYY-MM')) e
ON i.month = e.month
ORDER BY month;

-- Income vs Expenses by category comparison
WITH income_summary AS (
    SELECT 
        'Income: ' || ic.category_name AS category,
        SUM(i.amount) AS total
    FROM income i
    JOIN income_categories ic ON i.category_id = ic.category_id
    GROUP BY ic.category_name
),
expense_summary AS (
    SELECT 
        'Expense: ' || ec.category_name AS category,
        SUM(e.amount) AS total
    FROM expenses e
    JOIN expense_categories ec ON e.category_id = ec.category_id
    GROUP BY ec.category_name
)
SELECT * FROM income_summary
UNION ALL
SELECT * FROM expense_summary
ORDER BY total DESC;

-- ========================================
-- 5. SPECIFIC REPORTING QUERIES
-- ========================================

-- Tithe analysis (category_id = 1 for Tithe)
SELECT 
    m.first_name || ' ' || m.last_name AS member_name,
    COUNT(i.income_id) AS tithe_count,
    SUM(i.amount) AS total_tithes,
    MIN(i.date_received) AS first_tithe_date,
    MAX(i.date_received) AS last_tithe_date
FROM income i
JOIN members m ON i.member_id = m.member_id
JOIN income_categories ic ON i.category_id = ic.category_id
WHERE ic.category_name = 'Tithe'
GROUP BY m.member_id, m.first_name, m.last_name
ORDER BY total_tithes DESC;

-- Members with no contributions
SELECT 
    m.member_id,
    m.first_name || ' ' || m.last_name AS member_name,
    m.join_date,
    m.status
FROM members m
LEFT JOIN income i ON m.member_id = i.member_id
WHERE i.income_id IS NULL
ORDER BY m.join_date;

-- Date range analysis (January 2024)
SELECT 
    'Income' AS type,
    COUNT(*) AS transactions,
    SUM(amount) AS total
FROM income
WHERE date_received BETWEEN '2024-01-01' AND '2024-01-31'
UNION ALL
SELECT 
    'Expenses' AS type,
    COUNT(*) AS transactions,
    SUM(amount) AS total
FROM expenses
WHERE date_spent BETWEEN '2024-01-01' AND '2024-01-31';

-- Average contribution per member per category
SELECT 
    m.first_name || ' ' || m.last_name AS member_name,
    ic.category_name,
    COUNT(i.income_id) AS contribution_count,
    AVG(i.amount) AS average_contribution,
    SUM(i.amount) AS total_contribution
FROM income i
JOIN members m ON i.member_id = m.member_id
JOIN income_categories ic ON i.category_id = ic.category_id
GROUP BY m.member_id, m.first_name, m.last_name, ic.category_name
ORDER BY m.first_name, m.last_name, total_contribution DESC;

-- ========================================
-- 6. YEAR-OVER-YEAR COMPARISON
-- ========================================

-- Yearly summary (if multi-year data exists)
SELECT 
    EXTRACT(YEAR FROM date_received) AS year,
    SUM(amount) AS total_income,
    COUNT(*) AS transaction_count
FROM income
GROUP BY EXTRACT(YEAR FROM date_received)
ORDER BY year;

-- ========================================
-- 7. QUICK DASHBOARD QUERIES
-- ========================================

-- Dashboard summary - Key metrics at a glance
SELECT 
    'Total Members' AS metric,
    COUNT(*)::TEXT AS value
FROM members
WHERE status = 'active'
UNION ALL
SELECT 
    'Total Income YTD',
    '$' || TO_CHAR(SUM(amount), 'FM999,999.00')
FROM income
WHERE EXTRACT(YEAR FROM date_received) = 2024
UNION ALL
SELECT 
    'Total Expenses YTD',
    '$' || TO_CHAR(SUM(amount), 'FM999,999.00')
FROM expenses
WHERE EXTRACT(YEAR FROM date_spent) = 2024
UNION ALL
SELECT 
    'Net Balance YTD',
    '$' || TO_CHAR(
        (SELECT SUM(amount) FROM income WHERE EXTRACT(YEAR FROM date_received) = 2024) -
        (SELECT SUM(amount) FROM expenses WHERE EXTRACT(YEAR FROM date_spent) = 2024),
        'FM999,999.00'
    );
