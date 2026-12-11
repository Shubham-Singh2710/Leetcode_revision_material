
SELECT c.customer_id
FROM Customer AS c
JOIN Product AS p
ON c.product_key = p.product_key
GROUP BY c.customer_id
HAVING COUNT(DISTINCT c.product_key) = (
    SELECT COUNT(*)
    FROM Product
)
ORDER BY c.customer_id;
