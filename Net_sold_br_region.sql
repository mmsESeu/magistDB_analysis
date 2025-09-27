SELECT state,
SUM(CASE WHEN type='sold' THEN c ELSE 0 END) as q_sold,
SUM(CASE WHEN type='bought' THEN c ELSE 0 END) as q_bought
FROM
(SELECT COUNT(order_id) as c ,state,'sold' as type FROM order_items
JOIN sellers USING(seller_id)
JOIN geo ON `seller_zip_code_prefix`=`zip_code_prefix`
GROUP BY state


UNION ALL



SELECT COUNT(order_id) as c ,state, 'bought' as type FROM order_items
LEFT JOIN orders USING(order_id)
JOIN customers USING(customer_id)
JOIN geo ON `customer_zip_code_prefix`=`zip_code_prefix`
GROUP BY state) as t0
GROUP BY state;

