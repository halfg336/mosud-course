/*
Слепов Кирилл Вадимович ИНБО-22-23
контрольные запросы на число строк, количество NULL в ключевых полях и наличие «осиротевших» ссылок
ANALYZE для схемы olist
*/



/*
количество строк в каждой таблице
ожидаемые ориентиры: customers 99441, orders 99441, order_items 112650, order_payments 103886,
order_reviews 99224, products 32951, sellers 3095, geolocation 1000163, translation 71
*/

SELECT 'customers' AS table_name, count(*) FROM olist.customers
UNION ALL SELECT 'orders', count(*) FROM olist.orders
UNION ALL SELECT 'order_items', count(*) FROM olist.order_items
UNION ALL SELECT 'order_payments', count(*) FROM olist.order_payments
UNION ALL SELECT 'order_reviews', count(*) FROM olist.order_reviews
UNION ALL SELECT 'products', count(*) FROM olist.products
UNION ALL SELECT 'sellers', count(*) FROM olist.sellers
UNION ALL SELECT 'geolocation', count(*) FROM olist.geolocation
UNION ALL SELECT 'translation', count(*) FROM olist.product_category_name_translation;



-- количество NULL в ключевых полях

SELECT 'orders.customer_id' AS field, count(*) AS null_count
FROM olist.orders WHERE customer_id IS NULL
UNION ALL
SELECT 'order_items.order_id', count(*)
FROM olist.order_items WHERE order_id IS NULL
UNION ALL
SELECT 'order_items.product_id', count(*)
FROM olist.order_items WHERE product_id IS NULL
UNION ALL
SELECT 'order_items.seller_id', count(*)
FROM olist.order_items WHERE seller_id IS NULL
UNION ALL
SELECT 'order_payments.order_id', count(*)
FROM olist.order_payments WHERE order_id IS NULL;



-- наличие «осиротевших» ссылок на примере отсутствия order

SELECT count(*) AS orphan_items
FROM olist.order_items oi
LEFT JOIN olist.orders o ON o.order_id = oi.order_id
WHERE o.order_id IS NULL;



-- ANALYZE для схемы olist, при выводе ANALYZE означает успех при сборе статистики о всей базе

ANALYZE;