-- email 1
SELECT m.name, r.restaurant_id
FROM menu_items m LEFT JOIN order_items o
ON m.item_id = o.item_id JOIN restaurants r
ON m.restaurant_id = r.restaurant_id
WHERE o.item_id IS NULL;
-- email 2
SELECT o.order_id, c.customer_id
FROM orders o LEFT JOIN customers c
ON o.customer_id = c.customer_id LEFT JOIN reviews r
ON o.order_id = r.order_id
WHERE r.review_id IS NULL;
-- email 3
SELECT c.name, c.email
FROM customers c LEFT JOIN loyalty_accounts la
ON c.customer_id = la.customer_id
WHERE la.account_id IS NULL;