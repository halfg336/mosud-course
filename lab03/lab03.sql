/*
 исходное отношение: order_items 
 атрибуты в предикате: price, freight_value
 атрибуты в проекции: order_id, product_id, seller_id, price
*/

-- реализация в sql
select distinct order_id, product_id, seller_id, price
from olist.order_items oi
where oi.price >= 100 and oi.price <= 500
and oi.freight_value < 50;



-- разбитый на две выборки вариант
select distinct oi2.order_id, oi2.product_id, oi2.seller_id, oi2.price
from (
	select *
	from olist.order_items oi
	where oi.price >= 100 and oi.price <= 500
) as oi2
where oi2.freight_value < 50;



-- эквивалентность обоих вариантов
-- результат: пустая таблица (эквивалентны)
(select distinct order_id, product_id, seller_id, price
from olist.order_items oi
where oi.price >= 100 and oi.price <= 500
and oi.freight_value < 50)
except
(select distinct oi2.order_id, oi2.product_id, oi2.seller_id, oi2.price
from (
	select *
	from olist.order_items oi
	where oi.price >= 100 and oi.price <= 500
) as oi2
where oi2.freight_value < 50);



-- ненужные столбцы исключаются раньше
select *
from (
	select distinct oi.order_id, oi.product_id, oi.seller_id, oi.price, oi.freight_value
	from olist.order_items oi
	where oi.price >= 100 and oi.price <= 500
) as oi2
where oi2.freight_value < 50;



-- select distinct: без дубликатов
-- результат: 32 180
select count(*) as unique_items
from (
select distinct order_id, product_id, seller_id, price
from olist.order_items oi
where oi.price >= 100 and oi.price <= 500
and oi.freight_value < 50);



-- select: с дубликатами
-- результат: 34 311
select count(*) as total_items
from (
select order_id, product_id, seller_id, price
from olist.order_items oi
where oi.price >= 100 and oi.price <= 500
and oi.freight_value < 50);

