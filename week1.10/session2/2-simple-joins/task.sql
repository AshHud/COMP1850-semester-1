-- How many loyalty account holders are there in each tier? Show the tier and the count.
SELECT tier, COUNT(*) AS n
FROM loyalty_accounts 
GROUP BY tier;
-- Show each order's ID next to the name of the restaurant it came from.
SELECT o.order_id, r.name
FROM orders o JOIN restaurants r
ON o.restaurant_id = r.restaurant_id;
-- Show each menu item's name next to its restaurant's name.
SELECT m.name, r.name
FROM menu_items m JOIN restaurants r
ON m.restaurant_id = r.restaurant_id;
-- Show each loyalty account's tier next to the customer's name.
SELECT c.name, la.tier
FROM customers c JOIN loyalty_accounts la
ON c.customer_id = la.customer_id;
-- List all orders from Italian restaurants, newest first.
SELECT o.order_id, o.order_time, r.cuisine 
FROM orders o JOIN restaurants r
ON o.restaurant_id = r.restaurant_id
WHERE r.cuisine = 'Italian'
ORDER BY o.order_time DESC;
-- Show every reward transaction with the reward's name instead of its ID.
SELECT r.name
FROM rewards r JOIN reward_transactions rt
ON r.reward_id = rt.reward_id;
-- How many menu items does each restaurant offer? Show the restaurant's name.
SELECT r.name, COUNT(*) AS num_of_items
FROM menu_items m JOIN restaurants r
ON m.restaurant_id = r.restaurant_id
GROUP BY r.name;
-- How many orders has each driver delivered? Show the driver's name, busiest first.
SELECT d.name, COUNT(*) AS num_of_orders
FROM orders o JOIN drivers d
ON o.driver_id = d.driver_id
GROUP BY d.name
ORDER BY num_of_orders DESC;
-- Which reward has been used the most? Show its name.
SELECT r.name, COUNT(*) AS num_of_rewards
FROM reward_transactions rt JOIN rewards r
ON rt.reward_id = r.reward_id
GROUP BY r.name
ORDER BY num_of_rewards DESC
LIMIT 1;
-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
