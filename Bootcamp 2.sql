-- query 1
SELECT *
FROM `bigquery-public-data.thelook_ecommerce.users`
LIMIT 10;

-- query 2
SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 20;

-- query 3
SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
ORDER BY created_at DESC
LIMIT 20;

-- query 4
SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Complete'
LIMIT 20;

SELECT DISTINCT status
FROM `bigquery-public-data.thelook_ecommerce.orders`;

SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
-- WHERE LOWER(status)='complete'
WHERE UPPER(status) = 'COMPLETE'
order by  created_at desc
LIMIT 10;

SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status !='Complete'
order by created_at desc
LIMIT 25;

SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status IN ('Cancelled','Returned','Shipped','Proccessing')
LIMIT 25;

SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Complete'
and num_of_item > 2
LIMIT 25;

SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Complete'and created_at between '2025-01-01' and '2025-12-31'
LIMIT 25;

SELECT
  order_id,
  status,
  created_at,
FROM bigquery-public-data.thelook_ecommerce.orders
where created_at >= '2025-01-01' and created_at < '2026-01-01' and status = 'Complete'
limit 10