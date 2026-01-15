/*esercizio 2*/
SELECT
    s.SalesId AS codice_documento,
    s.data AS data_vendita,
    p.ProductName AS nome_prodotto,
    c.CategoryName AS categoria_prodotto,
    st.StateName AS nome_stato,
    sr.SalesRegionName AS regione_vendita,
    CASE
        WHEN DATEDIFF(CURDATE(), s.data) > 180 THEN TRUE
        ELSE FALSE
    END AS oltre_180_giorni
FROM sales s
JOIN product p
    ON s.ProductId = p.ProductId
JOIN category c
    ON p.IDcategory = c.CategoryId
JOIN salesregion sr
    ON s.RegionSalesId = sr.SalesRegionId
JOIN state st
    ON st.SalesRegionId = sr.SalesRegionId;
    
/*esercizio 3*/
    
SELECT
    s.ProductId AS codice_prodotto,
    COUNT(*) AS totale_venduto
FROM sales s
GROUP BY s.ProductId
HAVING COUNT(*) >
(
    SELECT AVG(vendite_per_prodotto)
    FROM (
        SELECT
            COUNT(*) AS vendite_per_prodotto
        FROM sales
        WHERE YEAR(data) = (
            SELECT MAX(YEAR(data)) FROM sales
        )
        GROUP BY ProductId
    ) t
);

/*esercizio 4*/

SELECT
    p.ProductId AS codice_prodotto,
    p.ProductName AS nome_prodotto,
    YEAR(s.data) AS anno,
    SUM(p.prezzo) AS fatturato_totale
FROM sales s
JOIN product p
    ON s.ProductId = p.ProductId
GROUP BY
    p.ProductId,
    p.ProductName,
    YEAR(s.data)
ORDER BY
    p.ProductId,
    anno;
    
/*esercizio 5*/
SELECT
    st.StateName AS stato,
    YEAR(s.data) AS anno,
    SUM(p.prezzo) AS fatturato_totale
FROM sales s
JOIN product p
    ON s.ProductId = p.ProductId
JOIN salesregion sr
    ON s.RegionSalesId = sr.SalesRegionId
JOIN state st
    ON st.SalesRegionId = sr.SalesRegionId
GROUP BY
    st.StateName,
    YEAR(s.data)
ORDER BY
    stato,
    anno;
    
/*ESERCIZIO 6*/
SELECT
    c.CategoryName AS categoria,
    COUNT(*) AS numero_vendite
FROM sales s
JOIN product p
    ON s.ProductId = p.ProductId
JOIN category c
    ON p.IDcategory = c.CategoryId
GROUP BY
    c.CategoryName
ORDER BY
    numero_vendite DESC
LIMIT 1;

/*esrecizio 7*/
SELECT
    ProductId,
    ProductName
FROM product
WHERE ProductId NOT IN (
    SELECT DISTINCT ProductId
    FROM sales
);

SELECT
    p.ProductId,
    p.ProductName
FROM product p
LEFT JOIN sales s
    ON p.ProductId = s.ProductId
WHERE s.SalesId IS NULL;

/*esercizio 8*/
/*crea la vista*/
CREATE VIEW vista_prodotti_denormalizzata AS
SELECT
    p.ProductId AS codice_prodotto,
    p.ProductName AS nome_prodotto,
    c.CategoryName AS nome_categoria
FROM product p
JOIN category c
    ON p.IDcategory = c.CategoryId;
/*per vedere la vsita creata*/

select * from
vista_prodotti_denormalizzata;

/*esercizio 9*/
CREATE VIEW vista_geografica AS
SELECT
    st.StateName AS stato,
    sr.SalesRegionName AS regione,
    s.SalesId AS codice_vendita,
    s.data AS data_vendita,
    p.ProductId AS codice_prodotto,
    p.ProductName AS nome_prodotto
FROM sales s
JOIN product p
    ON s.ProductId = p.ProductId
JOIN salesregion sr
    ON s.RegionSalesId = sr.SalesRegionId
JOIN state st
    ON sr.SalesRegionId = st.SalesRegionId;
    
select stato FROM vista_geografica;