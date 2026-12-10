-- -- Write your query below
-- WITH not_c_orders AS (
--     SELECT 
--     o.customer_id , customer_name, product_name
--     FROM orders o 
--      JOIN customers c ON o.customer_id = c.customer_id 
--     )
    
--     SELECT DISTINCT customer_id, customer_name
--     FROM not_c_orders
--     WHERE customer_id NOT IN (
--         SELECT customer_id 
--         from not_c_orders 
--         WHERE product_name = 'C'

--     )  AND customer_id IN (
--         SELECT customer_id 
--         from not_c_orders 
--         WHERE product_name = 'A'

--     )  AND customer_id IN (
--         SELECT customer_id 
--         from not_c_orders 
--         WHERE product_name = 'B'

--     )  
--     ORDER BY customer_name
    
SELECT 
    c.customer_id, 
    c.customer_name
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id, 
    c.customer_name
HAVING 
    COUNT(*) FILTER (WHERE o.product_name = 'A') > 0
    AND COUNT(*) FILTER (WHERE o.product_name = 'B') > 0
    AND COUNT(*) FILTER (WHERE o.product_name = 'C') = 0
ORDER BY 
    c.customer_name;
    