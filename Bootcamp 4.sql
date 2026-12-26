SELECT
  order_id,
  status,
  num_of_item,
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status != "Complete";

SELECT
  status,
  COUNT(*) AS total_orders,
  SUM(num_of_item) AS total_items
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status != 'Complete'
GROUP BY status
HAVING SUM(num_of_item) > 20000
ORDER BY total_items DESC;

SELECT
  status,
  COUNT(*) AS total_orders,
  sum(num_of_item) AS total_items
FROM bigquery-public-data.thelook_ecommerce.orders
GROUP BY status
HAVING SUM(num_of_item) > 20000 AND status != 'Complete'
ORDER BY total_orders DESC;
