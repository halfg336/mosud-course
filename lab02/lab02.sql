-- Слепов Кирилл Вадимович
-- Группа: ИНБО-22-23
-- Вариант: 2
-- Штат X: MG, Штат Y: PR

-- Операции, возвращающие множество union, intersect, except, select distinct
-- Операции, возвращающие мультимножество union all, intersect all, except all, select


-- множество A: product_id товаров, купленных клиентами штата MG с доставленными заказами
-- а также уникальные product_id
-- результат: всего 12 916, уникальных 7 209
select count(*) as total_products_a, count(distinct oi.product_id) as unique_products_a
from olist.customers c
join olist.orders o on o.customer_id = c.customer_id
join olist.order_items oi on oi.order_id = o.order_id
where c.customer_state = 'MG' and o.order_status = 'delivered';



-- множество B: product_id товаров, купленных клиентами штата PR с доставленными заказами
-- а также уникальные product_id
-- результат: всего 5 649, уникальных 3 703
select count(*) as total_products_b, count(distinct oi.product_id)  as unique_products_b
from olist.customers c
join olist.orders o on o.customer_id = c.customer_id
join olist.order_items oi on oi.order_id = o.order_id
where c.customer_state = 'PR' and o.order_status = 'delivered';



-- объединение A и B через union, все дубликаты из каждого штата и между штатами удаляются
-- результат 9 563
select count(*) as unique_a_b
from (
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'MG' and o.order_status = 'delivered'
	union
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'PR' and o.order_status = 'delivered'
);



-- объединение A и B через union all, все дубликаты из каждого штата и между штатами сохраняются
-- результат 18 565
select count(*) as total_a_b
from (
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'MG' and o.order_status = 'delivered'
	union all
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'PR' and o.order_status = 'delivered'
);



-- пересечение A и B через intersect, все уникальные товары, купленные в обоих штатах
-- результат 1 349
select count(*) as intersect_a_b
from (
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'MG' and o.order_status = 'delivered'
	intersect
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'PR' and o.order_status = 'delivered'
);



-- разность A и B через except, все уникальные товары из штата MG, которых нет в штате PR
-- результат 5 860
select count(*) as except_a_b
from (
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'MG' and o.order_status = 'delivered'
	except
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'PR' and o.order_status = 'delivered'
);

-- разность B и A через except, все уникальные товары из штата PR, которых нет в штате MG
-- результат 2 354
select count(*) as except_a_b
from (
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'PR' and o.order_status = 'delivered'
	except
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'MG' and o.order_status = 'delivered'
);



-- объединение коммутативно, так как количество товаров одинаково (9 563)
-- коммутативность объединения A и B через union: 9 563
select count(*) as commut_union_a_b
from (
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'MG' and o.order_status = 'delivered'
	union
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'PR' and o.order_status = 'delivered'
);

-- коммутативность объединения B и A через union: 9 563
select count(*) as commut_union_b_a
from (
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'PR' and o.order_status = 'delivered'
	union
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'MG' and o.order_status = 'delivered'
);



-- пересечение коммутативно, так как количество товаров одинаково (1 349)
-- коммутативность пересечения A и B через intersect: 1 349
select count(*) as commut_intersect_a_b
from (
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'MG' and o.order_status = 'delivered'
	intersect
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'PR' and o.order_status = 'delivered'
);

-- коммутативность пересечения B и A через intersect: 1 349
select count(*) as commut_intersect_b_a
from (
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'PR' and o.order_status = 'delivered'
	intersect
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'MG' and o.order_status = 'delivered'
);



-- разность некоммутативна, так как количество товаров отличается (5 860 и 2 354)
-- разность A и B через except: 5 860
select count(*) as commut_except_a_b
from (
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'MG' and o.order_status = 'delivered'
	except
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'PR' and o.order_status = 'delivered'
);

-- разность B и A через except: 2 354
select count(*) as commut_except_b_a
from (
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'PR' and o.order_status = 'delivered'
	except
	select oi.product_id
	from olist.customers c
	join olist.orders o on o.customer_id = c.customer_id
	join olist.order_items oi on oi.order_id = o.order_id
	where c.customer_state = 'MG' and o.order_status = 'delivered'
);



-- пересечение A и B через exists
select count(distinct oi.product_id)
from olist.customers c
join olist.orders o on o.customer_id = c.customer_id
join olist.order_items oi on oi.order_id = o.order_id
where c.customer_state = 'MG' and o.order_status = 'delivered'
and exists (
      select 1
      from olist.customers c2
      join olist.orders o2 on o2.customer_id = c2.customer_id
      join olist.order_items oi2 on oi2.order_id = o2.order_id
      where c2.customer_state = 'PR' and o2.order_status = 'delivered'
      and oi2.product_id = oi.product_id
  );

-- пересечение A и B через exists и без distinct
select count(oi.product_id)
from olist.customers c
join olist.orders o on o.customer_id = c.customer_id
join olist.order_items oi on oi.order_id = o.order_id
where c.customer_state = 'MG' and o.order_status = 'delivered'
and exists (
      select 1
      from olist.customers c2
      join olist.orders o2 on o2.customer_id = c2.customer_id
      join olist.order_items oi2 on oi2.order_id = o2.order_id
      where c2.customer_state = 'PR' and o2.order_status = 'delivered'
      and oi2.product_id = oi.product_id
  );
