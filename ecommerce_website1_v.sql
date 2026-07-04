USE paramshop;

/*Customers Who Spent More Than the Average Customer*/
SELECT c.customer_id,
       c.name,
       SUM(p.amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN payments p
ON o.order_id = p.order_id
GROUP BY c.customer_id, c.name
HAVING SUM(p.amount) >
(
    SELECT AVG(amount)
    FROM payments
);

/*Customer(s) Who Spent the Maximum Amount*/
SELECT c.name,
       SUM(pay.amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN payments pay
ON o.order_id = pay.order_id
GROUP BY c.customer_id, c.name
HAVING SUM(pay.amount) =
(
    SELECT MAX(total_spent)
    FROM
    (
        SELECT SUM(pay.amount) AS total_spent
        FROM orders o
        JOIN payments pay
        ON o.order_id = pay.order_id
        GROUP BY o.customer_id
    ) AS t
);

/*Customers Who Purchased Every Category*/
SELECT c.name
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name
HAVING COUNT(DISTINCT p.category) =
(
    SELECT COUNT(DISTINCT category)
    FROM products
);