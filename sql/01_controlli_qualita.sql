-- Ci sono order_id duplicati in orders? Atteso: nessuna riga
SELECT order_id, COUNT(*)
FROM raw.orders
GROUP BY order_id
HAVING COUNT(*) > 1;



----------------------------------------------------------------------------------------------------------------------------
----------- Controllo coerenza tra raw e dw -----------------------------------------------------------------------------


-- Stesso numero di righe di raw.order_items? Atteso: le due colonne uguali (~112.650)
SELECT (SELECT COUNT(*) FROM raw.order_items)   AS righe_raw,
       (SELECT COUNT(*) FROM dw.fact_order_items) AS righe_dw;

-- Colonne della JOIN rimaste vuote? Atteso: tutti 0
SELECT COUNT(*) FILTER (WHERE customer_unique_id IS NULL) AS senza_cliente,
       COUNT(*) FILTER (WHERE order_date IS NULL)         AS senza_data,
       COUNT(*) FILTER (WHERE order_status IS NULL)       AS senza_stato,
       COUNT(*) FILTER (WHERE price IS NULL)              AS senza_prezzo
FROM dw.fact_order_items;

-- Duplicati sulla chiave (order_id, order_item_id). Atteso: nessuna riga
SELECT order_id, order_item_id, COUNT(*)
FROM dw.fact_order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

-- Una riga per cliente reale? Atteso: le tre colonne uguali (~96.100)
SELECT (SELECT COUNT(DISTINCT customer_unique_id) FROM raw.customers) AS clienti_raw,
       (SELECT COUNT(*) FROM dw.dim_customer)                         AS righe_dim,
       (SELECT COUNT(DISTINCT customer_unique_id) FROM dw.dim_customer) AS clienti_dim;

-- Clienti presenti nei fatti ma non nella dimensione. Atteso: 0
SELECT COUNT(DISTINCT f.customer_unique_id)
FROM dw.fact_order_items f
LEFT JOIN dw.dim_customer c ON c.customer_unique_id = f.customer_unique_id
WHERE c.customer_unique_id IS NULL;

-- Stesso numero di venditori? Atteso: le due colonne uguali (~3.095)
SELECT (SELECT COUNT(*) FROM raw.sellers)   AS venditori_raw,
       (SELECT COUNT(*) FROM dw.dim_seller) AS venditori_dim;

-- Venditori presenti nei fatti ma non nella dimensione. Atteso: 0
SELECT COUNT(DISTINCT f.seller_id)
FROM dw.fact_order_items f
LEFT JOIN dw.dim_seller s ON s.seller_id = f.seller_id
WHERE s.seller_id IS NULL;

-- Prodotti nei fatti senza riga in dim_product. Atteso: 0
SELECT COUNT(DISTINCT f.product_id)
FROM dw.fact_order_items f
LEFT JOIN dw.dim_product p ON p.product_id = f.product_id
WHERE p.product_id IS NULL;

-- Date d'ordine fuori dal calendario di dim_date. Atteso: 0
SELECT COUNT(*)
FROM dw.fact_orders f
LEFT JOIN dw.dim_date d ON d.date = f.order_date
WHERE d.date IS NULL;

-- Chiavi primarie presenti nello schema dw
SELECT tc.table_name, kcu.column_name
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
  ON kcu.constraint_name = tc.constraint_name
 AND kcu.table_schema = tc.table_schema
WHERE tc.table_schema = 'dw'
  AND tc.constraint_type = 'PRIMARY KEY'
ORDER BY tc.table_name, kcu.ordinal_position;

-- Totali di prezzo e spedizione: raw e dw devono coincidere
-- Atteso: differenza_price = 0 e differenza_freight = 0
SELECT ROUND(r.price::numeric, 2)                AS price_raw,
       ROUND(d.price::numeric, 2)                AS price_dw,
       ROUND((r.price - d.price)::numeric, 2)    AS differenza_price,
       ROUND((r.freight - d.freight)::numeric, 2) AS differenza_freight
FROM (SELECT SUM(price) AS price, SUM(freight_value) AS freight FROM raw.order_items) r,
     (SELECT SUM(price) AS price, SUM(freight_value) AS freight FROM dw.fact_order_items) d;
