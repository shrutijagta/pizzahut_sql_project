create database pizzahut;

-- List all pizza categories and how many pizza types belong to each
SELECT category, COUNT(*) AS num_pizzas
FROM pizza_types
GROUP BY category
ORDER BY num_pizzas DESC;

-- Find the average price of pizzas by category
SELECT pt.category, AVG(p.price) AS avg_price
FROM pizzas p
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY avg_price DESC;

-- Find the cheapest and most expensive pizza in each category
SELECT pt.category, 
       MIN(p.price) AS cheapest_price,
       MAX(p.price) AS most_expensive_price
FROM pizzas p
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category;

-- List all unique pizza sizes available by category
SELECT pt.category, GROUP_CONCAT(DISTINCT p.size ORDER BY p.size) AS sizes
FROM pizzas p
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category;

-- INNER JOIN: Pizzas with their type and category
SELECT p.pizza_id, pt.name, pt.category, p.size, p.price
FROM pizzas p
INNER JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id;

-- LEFT JOIN: Show all pizza types, even if no pizza size/price is listed
SELECT pt.pizza_type_id, pt.name, p.size, p.price
FROM pizza_types pt
LEFT JOIN pizzas p ON pt.pizza_type_id = p.pizza_type_id;

-- RIGHT JOIN: (Not common, but valid)
SELECT p.pizza_id, pt.name, pt.category
FROM pizzas p
RIGHT JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id;

-- Find the most expensive pizza’s details:
SELECT *
FROM pizzas
WHERE price = (SELECT MAX(price) FROM pizzas);

-- Find categories that have pizzas cheaper than the average pizza price:
SELECT DISTINCT pt.category
FROM pizza_types pt
JOIN pizzas p ON pt.pizza_type_id = p.pizza_type_id
WHERE p.price < (SELECT AVG(price) FROM pizzas);

-- Average pizza price by category:
SELECT pt.category, AVG(p.price) AS avg_price
FROM pizzas p
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY avg_price DESC;

-- Find the cheapest and costliest pizza per category:
SELECT pt.category, MIN(p.price) AS min_price, MAX(p.price) AS max_price
FROM pizzas p
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category;
 
 -- Find the cheapest and costliest pizza per category:
 SELECT pt.category, MIN(p.price) AS min_price, MAX(p.price) AS max_price
FROM pizzas p
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category;

-- View for category-level price stats:
CREATE VIEW category_price_stats AS
SELECT pt.category, 
       COUNT(*) AS total_pizzas, 
       AVG(p.price) AS avg_price,
       MIN(p.price) AS cheapest,
       MAX(p.price) AS most_expensive
FROM pizzas p
JOIN pizza_types pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category;


-- Query the view:
SELECT * FROM category_price_stats;








