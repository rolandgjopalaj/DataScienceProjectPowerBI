-- Ci sono order_id duplicati in orders? Atteso: nessuna riga
SELECT order_id, COUNT(*)
FROM raw.orders
GROUP BY order_id
HAVING COUNT(*) > 1;