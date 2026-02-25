CREATE VIEW v_uk_vs_export AS
SELECT 
    CASE 
        WHEN Country = 'United Kingdom' THEN 'UK'
        ELSE 'Export'
    END as market_type,
    COUNT(DISTINCT InvoiceNo) as nb_commandes,
    ROUND(SUM(TotalPrice)::numeric, 2) as ca_total
FROM transactions_clean
GROUP BY market_type;

SELECT * FROM v_uk_vs_export;

CREATE VIEW v_ca_mensuel AS

SELECT
    YearMonth as mois,
    COUNT(DISTINCT InvoiceNo) as nb_commandes,
    COUNT(*) as nb_lignes,
    ROUND(SUM(TotalPrice)::numeric, 2) as ca_total,
    ROUND(AVG(TotalPrice)::numeric, 2) as panier_moyen_ligne
FROM transactions_clean
GROUP BY YearMonth
ORDER BY mois;

SELECT * FROM v_ca_mensuel;

CREATE VIEW v_top_produits AS
SELECT
    StockCode,
    Description,
    COUNT(*) as nb_ventes,
    SUM(Quantity) as quantite_totale,
    ROUND(SUM(TotalPrice)::numeric, 2) as ca_total
FROM transactions_clean
GROUP BY StockCode, Description
ORDER BY ca_total DESC
LIMIT 10;

SELECT * FROM v_top_produits;
CREATE VIEW v_top_categories AS
SELECT
    Category,
    COUNT(*) as nb_transactions,
    COUNT(DISTINCT StockCode) as nb_produits_distincts,
    ROUND(SUM(TotalPrice)::numeric, 2) as ca_total,
    ROUND(AVG(TotalPrice)::numeric, 2) as panier_moyen
FROM transactions_clean
GROUP BY Category
ORDER BY ca_total DESC;

SELECT * FROM v_top_categories;

CREATE VIEW v_performance_pays AS
SELECT
    Country as pays,
    COUNT(DISTINCT InvoiceNo) as nb_commandes,
    COUNT(DISTINCT CustomerID) as nb_clients,
    ROUND(SUM(TotalPrice)::numeric, 2) as ca_total,
    ROUND(AVG(TotalPrice)::numeric, 2) as panier_moyen
FROM transactions_clean
GROUP BY Country
ORDER BY ca_total DESC
LIMIT 15;

SELECT * FROM v_performance_pays;

CREATE VIEW v_kpis_globaux AS
SELECT
    COUNT(DISTINCT CustomerID) as nb_clients_total,
    COUNT(DISTINCT InvoiceNo) as nb_commandes_total,
    COUNT(*) as nb_lignes_total,
    ROUND(SUM(TotalPrice)::numeric, 2) as ca_total,
    ROUND(AVG(TotalPrice)::numeric, 2) as panier_moyen_ligne,
    ROUND(SUM(TotalPrice) / COUNT(DISTINCT InvoiceNo)::numeric, 2) as panier_moyen_commande
FROM transactions_clean;

SELECT * FROM v_kpis_globaux;