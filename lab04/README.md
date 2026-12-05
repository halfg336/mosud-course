# Практическая работа №4

**ФИО:** Слепов Кирилл Вадимович  
**Группа:** ИНБО-22-23  
**Вариант:** 2

## Выражение реляционной алгебры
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