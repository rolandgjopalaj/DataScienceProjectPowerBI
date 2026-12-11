-- Le domande da rispondere
-- 1. Fatturato e numero di ordini per mese (GROUP BY su year_month).
-- 2. Le 10 categorie con più fatturato.
-- 3. Percentuale di ordini in ritardo per stato del cliente.
-- 4. Voto medio delle recensioni con ritardo e senza ritardo.
-- 5. Fatturato cumulato mese per mese, con una window function:

-- ---------------------------------------------------------------------
-- 1. Fatturato e numero di ordini per mese
--    COUNT(DISTINCT order_id) perche' fact_order_items ha una riga per
--    prodotto: un ordine con 3 prodotti comparirebbe 3 volte.
-- ---------------------------------------------------------------------
SELECT d.year_month,
       ROUND(SUM(i.price)::numeric, 2)  AS revenue,
       COUNT(DISTINCT i.order_id)       AS orders
FROM dw.fact_order_items i
JOIN dw.dim_date d ON d.date = i.order_date
WHERE i.order_status = 'delivered'
  AND i.order_date BETWEEN '2017-01-01' AND '2018-08-31'
GROUP BY d.year_month
ORDER BY d.year_month;


-- ---------------------------------------------------------------------
-- 2. Le 10 categorie con piu' fatturato
--    pct_of_total usa una window function: SUM(SUM(price)) OVER () e' il
--    totale di tutte le categorie. Viene calcolata prima del LIMIT,
--    quindi la percentuale e' sul totale vero, non solo sulle prime 10.
-- ---------------------------------------------------------------------
SELECT p.category,
       ROUND(SUM(i.price)::numeric, 2)                                   AS revenue,
       COUNT(DISTINCT i.order_id)                                        AS orders,
       ROUND((100 * SUM(i.price) / SUM(SUM(i.price)) OVER ())::numeric, 1) AS pct_of_total
FROM dw.fact_order_items i
JOIN dw.dim_product p ON p.product_id = i.product_id
WHERE i.order_status = 'delivered'
GROUP BY p.category
ORDER BY revenue DESC
LIMIT 10;


-- ---------------------------------------------------------------------
-- 3. Percentuale di ordini in ritardo per stato del cliente
--    is_late vale 1/0 per gli ordini consegnati e NULL per quelli senza
--    data di consegna: li escludiamo, altrimenti abbasserebbero la %.
--    La media di una colonna 0/1 e' direttamente la quota di "1".
--    Attenzione agli stati con pochi ordini (es. RR, AP): la loro % e'
--    poco affidabile, per questo mostriamo anche il numero di ordini.
-- ---------------------------------------------------------------------
SELECT c.state,
       COUNT(*)                          AS delivered_orders,
       SUM(o.is_late)                    AS late_orders,
       ROUND(100.0 * AVG(o.is_late), 1)  AS pct_late
FROM dw.fact_orders o
JOIN dw.dim_customer c ON c.customer_unique_id = o.customer_unique_id
WHERE o.is_late IS NOT NULL
GROUP BY c.state
ORDER BY pct_late DESC;


-- ---------------------------------------------------------------------
-- 4. Voto medio delle recensioni con ritardo e senza ritardo
--    Usa fact_orders (una riga per ordine), cosi' ogni voto conta una
--    volta sola. Aggiungo anche la % di voti 1 e 5: spesso la differenza
--    si vede meglio li' che nella media.
-- ---------------------------------------------------------------------
SELECT CASE WHEN o.is_late = 1 THEN 'In ritardo' ELSE 'Puntuale' END AS delivery,
       COUNT(*)                                                        AS orders,
       ROUND(AVG(o.review_score), 2)                                   AS avg_review,
       ROUND(100.0 * AVG(CASE WHEN o.review_score = 1 THEN 1 ELSE 0 END), 1) AS pct_score_1,
       ROUND(100.0 * AVG(CASE WHEN o.review_score = 5 THEN 1 ELSE 0 END), 1) AS pct_score_5
FROM dw.fact_orders o
WHERE o.is_late IS NOT NULL
  AND o.review_score IS NOT NULL
GROUP BY o.is_late
ORDER BY o.is_late;


-- ---------------------------------------------------------------------
-- 5. Fatturato cumulato mese per mese (window function)
--    SUM(price) e' il fatturato del mese; SUM(SUM(price)) OVER (ORDER BY ...)
--    somma i fatturati mensili dal primo mese fino a quello corrente.
-- ---------------------------------------------------------------------
SELECT d.year_month,
       ROUND(SUM(i.price)::numeric, 2)                                       AS revenue,
       ROUND((SUM(SUM(i.price)) OVER (ORDER BY d.year_month))::numeric, 2)   AS revenue_cumulative
FROM dw.fact_order_items i
JOIN dw.dim_date d ON d.date = i.order_date
WHERE i.order_status = 'delivered'
  AND i.order_date BETWEEN '2017-01-01' AND '2018-08-31'
GROUP BY d.year_month
ORDER BY d.year_month;