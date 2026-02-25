CREATE TABLE transactions_clean AS
SELECT 
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM transactions
WHERE 
    
    InvoiceNo NOT LIKE 'C%'
    AND CustomerID IS NOT NULL
    AND Quantity > 0
    AND UnitPrice > 0
    AND Description IS NOT NULL
    AND TRIM(Description) != '';

    SELECT COUNT(*) FROM transactions_clean;

ALTER TABLE transactions_clean 
ADD COLUMN TotalPrice NUMERIC(10, 2);

UPDATE transactions_clean
SET TotalPrice = Quantity * UnitPrice;
ALTER TABLE transactions_clean 
ADD COLUMN Year INTEGER;

UPDATE transactions_clean
SET Year = EXTRACT(YEAR FROM InvoiceDate);
ALTER TABLE transactions_clean 
ADD COLUMN Month INTEGER;

UPDATE transactions_clean
SET Month = EXTRACT(MONTH FROM InvoiceDate);
ALTER TABLE transactions_clean 
ADD COLUMN YearMonth VARCHAR(7);

UPDATE transactions_clean
SET YearMonth = TO_CHAR(InvoiceDate, 'YYYY-MM');

SELECT 
    InvoiceNo, 
    Quantity, 
    UnitPrice, 
    TotalPrice,
    Year,
    Month,
    YearMonth
FROM transactions_clean 
LIMIT 10;

ALTER TABLE transactions_clean 
ADD COLUMN Category VARCHAR(50);

UPDATE transactions_clean
SET Category = CASE
    WHEN UPPER(Description) LIKE '%LIGHT%' OR UPPER(Description) LIKE '%CANDLE%' 
        THEN 'Lighting'
    WHEN UPPER(Description) LIKE '%BAG%' OR UPPER(Description) LIKE '%PURSE%' 
        THEN 'Bags'
    WHEN UPPER(Description) LIKE '%HEART%' OR UPPER(Description) LIKE '%LOVE%' 
        THEN 'Romantic'
    WHEN UPPER(Description) LIKE '%CHRISTMAS%' OR UPPER(Description) LIKE '%XMAS%' 
        THEN 'Christmas'
    WHEN UPPER(Description) LIKE '%VINTAGE%' OR UPPER(Description) LIKE '%RETRO%' 
        THEN 'Vintage'
    WHEN UPPER(Description) LIKE '%LUNCH%' OR UPPER(Description) LIKE '%PICNIC%' 
        THEN 'Kitchen & Dining'
    WHEN UPPER(Description) LIKE '%CAKE%' OR UPPER(Description) LIKE '%BAKING%' 
        THEN 'Baking'
    WHEN UPPER(Description) LIKE '%FRAME%' OR UPPER(Description) LIKE '%PICTURE%' 
        THEN 'Home Decor'
    WHEN UPPER(Description) LIKE '%GARDEN%' OR UPPER(Description) LIKE '%PLANT%' 
        THEN 'Garden'
    WHEN UPPER(Description) LIKE '%TOY%' OR UPPER(Description) LIKE '%GAME%' 
        THEN 'Toys & Games'
    ELSE 'Other'
END;

SELECT 
    Category, 
    COUNT(*) as nb_transactions,
    ROUND(SUM(TotalPrice)::numeric, 2) as ca_total
FROM transactions_clean
GROUP BY Category
ORDER BY ca_total DESC;