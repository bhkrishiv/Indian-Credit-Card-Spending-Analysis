-- Indian Credit Card Spending Analysis
-- MySQL 8
-- Excel is used only for monthly trend analysis. All other analysis is done in SQL.

USE credit_card_analysis;

-- 1. Overall summary
SELECT
    COUNT(*) AS total_transactions,
    SUM(Amount) AS total_spending,
    AVG(Amount) AS average_transaction
FROM credit_card_transactions;

-- 2. Spending by expenditure type
SELECT
    `Exp Type`,
    COUNT(*) AS transactions,
    SUM(Amount) AS total_spending,
    AVG(Amount) AS average_transaction
FROM credit_card_transactions
GROUP BY `Exp Type`
ORDER BY total_spending DESC;

-- 3. Expenditure type: compare rank by total spending and average transaction
WITH category_summary AS (
    SELECT
        `Exp Type`,
        COUNT(*) AS transactions,
        SUM(Amount) AS total_spending,
        AVG(Amount) AS average_transaction
    FROM credit_card_transactions
    GROUP BY `Exp Type`
)
SELECT
    `Exp Type`,
    transactions,
    total_spending,
    average_transaction,
    RANK() OVER (ORDER BY total_spending DESC) AS spending_rank,
    RANK() OVER (ORDER BY average_transaction DESC) AS average_transaction_rank
FROM category_summary
ORDER BY spending_rank;

-- 4. Card type: compare rank by total spending and average transaction
WITH card_summary AS (
    SELECT
        `Card Type`,
        COUNT(*) AS transactions,
        SUM(Amount) AS total_spending,
        AVG(Amount) AS average_transaction
    FROM credit_card_transactions
    GROUP BY `Card Type`
)
SELECT
    `Card Type`,
    transactions,
    total_spending,
    average_transaction,
    RANK() OVER (ORDER BY total_spending DESC) AS spending_rank,
    RANK() OVER (ORDER BY average_transaction DESC) AS average_transaction_rank
FROM card_summary
ORDER BY spending_rank;

-- 5. Gender: compare rank by total spending and average transaction
WITH gender_summary AS (
    SELECT
        Gender,
        COUNT(*) AS transactions,
        SUM(Amount) AS total_spending,
        AVG(Amount) AS average_transaction
    FROM credit_card_transactions
    GROUP BY Gender
)
SELECT
    Gender,
    transactions,
    total_spending,
    average_transaction,
    RANK() OVER (ORDER BY total_spending DESC) AS spending_rank,
    RANK() OVER (ORDER BY average_transaction DESC) AS average_transaction_rank
FROM gender_summary
ORDER BY spending_rank;

-- 6. City: compare rank by total spending and average transaction
WITH city_summary AS (
    SELECT
        City,
        COUNT(*) AS transactions,
        SUM(Amount) AS total_spending,
        AVG(Amount) AS average_transaction
    FROM credit_card_transactions
    GROUP BY City
)
SELECT
    City,
    transactions,
    total_spending,
    average_transaction,
    RANK() OVER (ORDER BY total_spending DESC) AS spending_rank,
    RANK() OVER (ORDER BY average_transaction DESC) AS average_transaction_rank
FROM city_summary
ORDER BY spending_rank;

-- 7. Top 10 cities by total spending
SELECT
    City,
    COUNT(*) AS transactions,
    SUM(Amount) AS total_spending,
    AVG(Amount) AS average_transaction
FROM credit_card_transactions
GROUP BY City
ORDER BY total_spending DESC
LIMIT 10;

-- 8. Top 10 cities by average transaction (minimum 100 transactions)
SELECT
    City,
    COUNT(*) AS transactions,
    SUM(Amount) AS total_spending,
    AVG(Amount) AS average_transaction
FROM credit_card_transactions
GROUP BY City
HAVING COUNT(*) >= 100
ORDER BY average_transaction DESC
LIMIT 10;

-- 9. Spending by expenditure type and card type
SELECT
    `Exp Type`,
    `Card Type`,
    COUNT(*) AS transactions,
    SUM(Amount) AS total_spending,
    AVG(Amount) AS average_transaction
FROM credit_card_transactions
GROUP BY `Exp Type`, `Card Type`
ORDER BY `Exp Type`, total_spending DESC;

-- 10. Spending by city and expenditure type
SELECT
    City,
    `Exp Type`,
    COUNT(*) AS transactions,
    SUM(Amount) AS total_spending,
    AVG(Amount) AS average_transaction
FROM credit_card_transactions
GROUP BY City, `Exp Type`
ORDER BY City, total_spending DESC;

-- 11. Category share of total spending
SELECT
    `Exp Type`,
    SUM(Amount) AS total_spending,
    SUM(Amount) / (SELECT SUM(Amount) FROM credit_card_transactions) AS spending_share
FROM credit_card_transactions
GROUP BY `Exp Type`
ORDER BY total_spending DESC;

-- 12. Spending by day of week
SELECT
    DAYNAME(STR_TO_DATE(Date, '%e-%b-%y')) AS day_of_week,
    COUNT(*) AS transactions,
    SUM(Amount) AS total_spending,
    AVG(Amount) AS average_transaction
FROM credit_card_transactions
GROUP BY DAYOFWEEK(STR_TO_DATE(Date, '%e-%b-%y')), day_of_week
ORDER BY DAYOFWEEK(STR_TO_DATE(Date, '%e-%b-%y'));
