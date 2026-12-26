SELECT
  -- order_id,
  status,
  CASE
    WHEN status = 'Complete' THEN "Selesai"
    WHEN status = 'Shipped' THEN 'Dikirim'
    WHEN status = 'Processing' THEN 'Diproses'
    WHEN status = 'Cancelled' THEN 'Dibatalkan'
    WHEN status = 'Returned' THEN 'Dikembalikan'
    ELSE 'Status Lain'
    END AS Status_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

SELECT
  -- order_id,
  status,
  CASE
    WHEN status = 'Complete' THEN "Selesai"
    WHEN status = 'Shipped' THEN 'Dikirim'
    ELSE 'Status Lain'
    END AS Status_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

SELECT
  -- order_id,
  -- status,
  num_of_item,
  CASE
    WHEN num_of_item <= 2 THEN 'Sedikit'
    WHEN num_of_item <= 4 THEN 'Sedang'
    ELSE 'Banyak'
    END AS item_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

SELECT DISTINCT
  -- order_id,
  status,
  num_of_item,
  CASE
    WHEN status = 'Complete' AND num_of_item >= 3 THEN 'Complete-Banyak item'
    WHEN status = 'Complete' THEN 'Complete-Sedikit item'
    ELSE 'Status lain'
    END AS Order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`;

SELECT
  order_id,
  status,
  num_of_item,
  CASE
    WHEN status = 'Complete' OR status = 'Shipped' THEN 'Order Selesai/Dikirim'
    WHEN status = 'Cancelled' OR status = 'Returned' THEN 'Order Bermasalah'
    ELSE 'Dalam Proses'
    END AS Order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

-- Inner Join

SELECT DISTINCT
  A.order_id,
  A.status,
  A.created_at,
  B.first_name,
  B.last_name,
FROM `bigquery-public-data.thelook_ecommerce.orders` A
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` B
on  A.user_id = B.id 
LIMIT 10;
