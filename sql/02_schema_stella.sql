DROP SCHEMA IF EXISTS dw CASCADE;  -- cancella e ricrea: lo script è ripetibile
CREATE SCHEMA dw;


--Creazione di dim_date – un giorno per riga
CREATE TABLE dw.dim_date AS
SELECT d::date                         AS date,
       EXTRACT(YEAR FROM d)::int       AS year,
       EXTRACT(QUARTER FROM d)::int    AS quarter,
       EXTRACT(MONTH FROM d)::int      AS month,
       TO_CHAR(d, 'YYYY-MM')           AS year_month,
       EXTRACT(ISODOW FROM d)::int     AS weekday   -- 1 = lunedì
FROM generate_series('2016-01-01'::date, '2018-12-31'::date, interval '1 day') AS d;



--Creazione di dim_product – con la categoria tradotta; dove manca metti "unknown"
CREATE TABLE dw.dim_product AS
SELECT p.product_id,
       COALESCE(t.product_category_name_english, 'unknown') AS category,
       p.product_weight_g AS weight_g
FROM raw.products p
LEFT JOIN raw.product_category_name_translation t
       ON t.product_category_name = p.product_category_name;

--Creazione di fact_orders – le date arrivano come testo e vanno convertite (::timestamp)
CREATE TABLE dw.fact_orders AS
SELECT o.order_id,
       c.customer_unique_id,
       o.order_status,
       o.order_purchase_timestamp::timestamp::date AS order_date,
       o.order_delivered_customer_date::timestamp::date
         - o.order_purchase_timestamp::timestamp::date AS delivery_days,
       o.order_delivered_customer_date::timestamp::date
         - o.order_estimated_delivery_date::timestamp::date AS days_late,
       CASE
         WHEN o.order_delivered_customer_date IS NULL THEN NULL
         WHEN o.order_delivered_customer_date::timestamp::date
              > o.order_estimated_delivery_date::timestamp::date THEN 1
         ELSE 0
       END AS is_late,
       r.review_score
FROM raw.orders o
JOIN raw.customers c ON c.customer_id = o.customer_id
LEFT JOIN (
    SELECT order_id, AVG(review_score) AS review_score
    FROM raw.order_reviews
    GROUP BY order_id
) r ON r.order_id = o.order_id;

--Creazione di fact_order_items: una riga per prodotto dentro un ordine
CREATE TABLE dw.fact_order_items AS
SELECT i.order_id,
       i.order_item_id,
       i.product_id,
       i.seller_id,
       o.customer_unique_id,
       o.order_date,
       o.order_status,
       i.price,
       i.freight_value
FROM raw.order_items i
JOIN dw.fact_orders o ON o.order_id = i.order_id;

--Creazione di dim_customer: una riga per cliente reale (customer_unique_id)
CREATE TABLE dw.dim_customer AS
SELECT DISTINCT ON (c.customer_unique_id)
       c.customer_unique_id,
       c.customer_zip_code_prefix AS zip_code_prefix,
       c.customer_city            AS city,
       c.customer_state           AS state
FROM raw.customers c
LEFT JOIN raw.orders o ON o.customer_id = c.customer_id
ORDER BY c.customer_unique_id,
         o.order_purchase_timestamp::timestamp DESC NULLS LAST;

--Creazione di dim_seller: una riga per venditore
CREATE TABLE dw.dim_seller AS
SELECT seller_id,
       seller_zip_code_prefix AS zip_code_prefix,
       seller_city            AS city,
       seller_state           AS state
FROM raw.sellers;

-- AGGIUNTA delle chiavi primarie  ---------------------------------------------------------------------
-- Se un comando fallisce con "could not create unique index",
-- la tabella ha duplicati sulla chiave: va corretta la query che la crea.
-- ---------------------------------------------------------------------
ALTER TABLE dw.dim_date         ADD PRIMARY KEY (date);
ALTER TABLE dw.dim_product      ADD PRIMARY KEY (product_id);
ALTER TABLE dw.dim_customer     ADD PRIMARY KEY (customer_unique_id);
ALTER TABLE dw.dim_seller       ADD PRIMARY KEY (seller_id);
ALTER TABLE dw.fact_orders      ADD PRIMARY KEY (order_id);
ALTER TABLE dw.fact_order_items ADD PRIMARY KEY (order_id, order_item_id);

-- AGGIUNTA delle Chiavi esterne ---------------------------------------------------------------------
-- Verificano che ogni riga dei fatti trovi la sua dimensione:
-- se una fallisce, c'è un ID nei fatti che non esiste nella dimensione.
-- ---------------------------------------------------------------------
ALTER TABLE dw.fact_order_items
    ADD FOREIGN KEY (product_id)         REFERENCES dw.dim_product (product_id),
    ADD FOREIGN KEY (seller_id)          REFERENCES dw.dim_seller (seller_id),
    ADD FOREIGN KEY (customer_unique_id) REFERENCES dw.dim_customer (customer_unique_id),
    ADD FOREIGN KEY (order_date)         REFERENCES dw.dim_date (date),
    ADD FOREIGN KEY (order_id)           REFERENCES dw.fact_orders (order_id);

ALTER TABLE dw.fact_orders
    ADD FOREIGN KEY (customer_unique_id) REFERENCES dw.dim_customer (customer_unique_id),
    ADD FOREIGN KEY (order_date)         REFERENCES dw.dim_date (date);


-- ---------------------------------------------------------------------
-- Verifica finale: righe e totale di price devono coincidere tra raw e dw.
-- Arrotondo a 2 decimali: price è un numero a virgola mobile e sommare
-- in ordine diverso può dare differenze minime all'ultima cifra.
-- Atteso: differenza_righe = 0 e differenza_price = 0.00
-- ---------------------------------------------------------------------
SELECT r.righe                     AS righe_raw,
       d.righe                     AS righe_dw,
       r.righe - d.righe           AS differenza_righe,
       r.totale_price              AS price_raw,
       d.totale_price              AS price_dw,
       r.totale_price - d.totale_price AS differenza_price
FROM (SELECT COUNT(*) AS righe, ROUND(SUM(price)::numeric, 2) AS totale_price
      FROM raw.order_items) r
CROSS JOIN
     (SELECT COUNT(*) AS righe, ROUND(SUM(price)::numeric, 2) AS totale_price
      FROM dw.fact_order_items) d;