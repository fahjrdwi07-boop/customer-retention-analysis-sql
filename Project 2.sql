--Customer terakhir belanja kapan--;
select customer_id, max(order_date) as last_order from orders
group by customer_id;
--Customer aktif vs tidak aktif--;
select customer_id, max(order_date) as last_order, case
when max(order_date) >= date_sub(curdate(), interval 30 day)
then 'active' else 'inactive'
end as customer_status
from orders
group by customer_id;
--Customer paling loyal (frekuensi tinggi)--;
select customer_id, count(order_id) as total_orders from orders
group by customer_id
order by total_orders desc;
--Customer dengan total belanja terbesar--;
select customer_id, sum(total_amount) as total_spent from orders
group by customer_id
order by total_spent desc;
--Rata-rata belanja per customer--;
select customer_id, avg(total_amount) as avg_spending from orders
group by customer_id;