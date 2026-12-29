
-- STOCKVISION
-- Stock Market Data Exploration

-- 1. Total Trading Records
SELECT COUNT(*) AS total_records
FROM stock_analysis.default.sp_500_stocks;

-- 2. Total Companies
SELECT COUNT(DISTINCT symbol) AS total_companies
FROM stock_analysis.default.sp_500_stocks;

-- 3. Date Range
SELECT
    MIN(date) AS first_trading_date,
    MAX(date) AS last_trading_date
FROM stock_analysis.default.sp_500_stocks;

-- 4. Average Closing Price
SELECT AVG(close) AS average_closing_price
FROM stock_analysis.default.sp_500_stocks;

-- 5. Top 10 Stocks by Trading Volume
SELECT
    symbol,
    SUM(volume) AS total_volume
FROM stock_analysis.default.sp_500_stocks
GROUP BY symbol
ORDER BY total_volume DESC
LIMIT 10;
