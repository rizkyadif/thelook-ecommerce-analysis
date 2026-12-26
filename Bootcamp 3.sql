-- query 1

SELECT
  COUNT(*) AS total_orders,
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at >= '2025-01-01' AND created_at <= '2025-12-31';

-- berapa banyak total order dan total item dari masing-masing gender selama tahun 2025

SELECT
  gender,
  COUNT(DISTINCT order_id) AS total_order,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY gender;

SELECT
  gender,
  status,
  COUNT(DISTINCT order_id) AS total_order,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
-- GROUP BY gender, status
GROUP BY 1, 2;

SELECT
  gender,
  status,
  COUNT(DISTINCT order_id) AS total_order,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1, 2;

SELECT
  gender,
  status,
  COUNT(DISTINCT order_id) AS total_order,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
-- GROUP BY gender, status
GROUP BY 1, 2
ORDER BY 1 DESC;

-- mau ambil total order > 5000

SELECT
  status,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1
HAVING SUM(num_of_item) > 5000;

-- berapa banyak rata-rata item yang dibeli untuk setiap status selama tahun2025

SELECT
  status,
  round(AVG(num_of_item), 2) AS average_total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1;

-- keluarin status, gender, total_item, rata-rata_item, nilai minimum item, dan nilai maksimum item dalam 1 query

SELECT
  status,
  gender,
  sum(num_of_item) as total_item,
  round (avg(num_of_item),2) as rata_rata,
  Min(num_of_item) AS min_item,
  MAX(num_of_item) as max_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1,2;

SELECT
  status,
  gender,
  sum(num_of_item) as total_item,
  avg(num_of_item) as rata_rata,
  Min(num_of_item) AS min_item,
  MAX(num_of_item) as max_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1,2
HAVING total_item>1000
ORDER BY 1,2;

-- menghitung status shipped dari total order

SELECT
  status,
  count (distinct order_id) as total_order,
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status= 'shipped'
GROUP BY 1;

--Untuk produk kategori Jeans, berapa rata-rata biaya (cost) dan rata-rata harga retailnya? Bulatkan 2 angka di belakang koma. (Tabel: products)

select
  category,
  round (avg(cost),2) as avg_harga,
  round(avg(retail_price),2) as harga_retail,
from `bigquery-public-data.thelook_ecommerce.products`
where category = 'Jeans'
group by 1





