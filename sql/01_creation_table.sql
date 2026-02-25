CREATE TABLE transactions (
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(20),
    Description TEXT,
    Quantity INTEGER,
    InvoiceDate TIMESTAMP,
    UnitPrice NUMERIC(10, 2),
    CustomerID INTEGER,
    Country VARCHAR(100)
);

SELECT COUNT(*) FROM transactions;
SELECT * FROM transactions LIMIT 10;
SELECT COUNT(*) FROM transactions WHERE CustomerID IS NULL;
SELECT MIN(InvoiceDate), MAX(InvoiceDate) FROM transactions;

SELECT COUNT(*) 
FROM transactions 
WHERE InvoiceNo LIKE 'C%';

SELECT COUNT(*) 
FROM transactions 
WHERE Quantity < 0;

SELECT COUNT(*) 
FROM transactions 
WHERE UnitPrice <= 0;


