-- основной запрос join продажи между штатами
-- сначала формирование полной таблицы join,
-- категоризация по штату покупателя и продавца, подсчёт продаж
select
c.customer_state,
s.seller_state,
count(distinct o.order_id) as orders_count,
count(oi.order_item_id) as items_count,
sum(oi.price) as total_revenue
from olist.customers c
join olist.orders o on o.customer_id = c.customer_id
join olist.order_items oi on oi.order_id = o.order_id
join olist.sellers s on s.seller_id = oi.seller_id
group by c.customer_state, s.seller_state
order by total_revenue desc;


-- кратность связей:
-- customers.customer_id - orders.customer_id: 1:N
-- orders.order_id - order_items.order_id: 1:N
-- order_items.seller_id - sellers.seller_id: N:1


-- поиск клиентов без заказов с помощью left join
select 
    c.customer_id,
    c.customer_state,
    c.customer_city,
    o.order_id
from olist.customers c
left join olist.orders o on o.customer_id = c.customer_id
where o.order_id is null;


-- поиск продавцов без продаж с помощью антисоединения
select 
    s.seller_id,
    s.seller_state,
    s.seller_city
from olist.sellers s
left join olist.order_items oi on oi.seller_id = s.seller_id
where oi.seller_id is null;



-- ошибочный join, при соединении items и payments с orders строки множатся
select count(*)
from olist.orders o
join olist.order_items oi on oi.order_id = o.order_id
join olist.order_payments op on op.order_id = o.order_id;

-- проверка по количеству order_items
select count(*) from olist.order_items;


-- исправленный запрос с предварительной агрегацией payments
select count(*)
from olist.orders o
join olist.order_items oi on oi.order_id = o.order_id
left join (
	select
	op.order_id,
	sum(op.payment_value)
	from olist.order_payments op
	group by op.order_id
) payments_agg ON payments_agg.order_id = o.order_id;




/*
соединение отношений customers и orders по customer_id
соединение отношений orders и order_items по order_id
соединение отношений order_items и sellers по seller_id
группировка и агрегация по атрибутам customer_state, seller_state

где j - соединение отношений, y - группировка и агрегация

y_{customer_state, seller_state; COUNT(order_id), SUM(price)}(
    customers j(c.customer_id = o.customer_id) orders
    j(o.order_id = oi.order_id) order_items
    j(oi.seller_id = s.seller_id) sellers
)
*/