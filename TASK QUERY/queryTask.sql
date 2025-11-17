
-- eng qimmat xaridni olish
select c.id as customers_id,
       c.name,
       c.email,
       o.id as orders_id,
       o.total_amount,
       o.order_date
from orders o
         join customers c on o.customers_id = c.id
where o.total_amount = (
    select max(total_amount ) from orders);


-- total_spent xar bir xaridorning
select customers_id, sum(total_amount) as total_spent
from orders
group by customers_id;

-- eng ko'p pul sarflagan xaridor
select c.name from customers c
                       join (
    select customers_id, sum(total_amount) as total_spent
    from orders
    group by customers_id
) o on c.id = o.customers_id
where o.total_spent = (
    select max(total_spent )
    from (
             select o.customers_id, sum(total_amount) as total_spent
             from orders
             group by customers_id
         )t
);

-- total spent and last_order_data with customers name

SELECT c.id,
       c.name,
       o.total_spent,
       o.last_order_date
FROM customers c
         JOIN (
    SELECT
        customers_id,
        SUM(total_amount) AS total_spent,
        MAX(order_date ) as last_order_date
    FROM orders
    GROUP BY customers_id
) o ON c.id = o.customers_id
WHERE o.total_spent = (
    SELECT
        max(total_spent)
    FROM (
             SELECT customers_id,
                    SUM(total_amount) AS total_spent,
                    MAX(order_date ) as last_order_date
             FROM orders
             GROUP BY customers_id
         ) t
);
