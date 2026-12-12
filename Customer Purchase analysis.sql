create database customer_purchase_analysis;
use customer_purchase_analysis;
select * from orders_data;
select * from customer_data;

select count(distinct customer_id) as total_unique_customers
 from customer_data;

select count(order_id) as total_orders
from orders_data;

select sum(quantity*price) as total_revenue
from orders_data;

select avg(quantity*price) as average_order_value
from orders_data;

select product,sum(quantity*price) as total_revenue
from orders_data
group by product
order by total_revenue desc
limit 1;

select category,sum(quantity*price) as total_revenue
from orders_data
group by category
order by total_revenue desc;

select product,sum(quantity) as total_quantity
from orders_data
group by product 
order by total_quantity desc
limit 1;

select customer_id, count(order_id) as total_number_of_orders
from orders_data
group by customer_id;

select customer_id,sum(quantity*price) as total_spending
from orders_data
group by customer_id
order by total_spending desc;

select customer_id, sum(quantity*price) as total_spend 
from orders_data
group by customer_id
order by total_spend desc
limit 1;

select c.customer_id from customer_data as c
left join orders_data as o
on c.customer_id = o.customer_id
where o.order_id is null;

select customer_id, count(order_id) as total_orders 
from orders_data
group by customer_id;

select category, sum(quantity*price) as total_revenue 
from orders_data
group by category
having total_revenue >5000;

select customer_id, count(order_id) as total_orders
from orders_data
group by customer_id
order by total_orders desc
limit 1 ;

select customer_id,sum(quantity*price) as total_spending 
from orders_data
group by customer_id
order by total_spending desc
limit 3;

select customer_id, avg(quantity*price) as avg_spend
from orders_data
group by customer_id;

select month(str_to_date(orderDate, '%d-%m-%y')) as month,
sum(quantity*price) as total_revenue 
from orders_data
group by month(str_to_date(orderDate, '%d-%m-%y'))
order by month;

select c.name, sum(o.quantity*o.price) as total_spending
from customer_data as c
inner join orders_data as o
on c.customer_id = o.customer_id
group by c.name;

select customer_id, sum(quantity*price) as total_spending
from orders_data
group by customer_id 
order by total_spending 
limit 1;

select c.name, avg(o.quantity*o.price) as avg_order_value
from customer_data as c
join orders_data as o
on c.customer_id = o.customer_id
group by c.name;

select c.name, sum(o.quantity*o.price) as total_spending
from customer_data as c
join orders_data as o
on c.customer_id = o.customer_id
group by c.name
order by total_spending desc
limit 3;

select product, sum(quantity) as total_quantity, 
sum(quantity*price) as total_spending 
from orders_data
group by product ;

select category, sum(quantity*price) as total_revenue
from orders_data
group by category
order by total_revenue desc
limit 1;

select customer_id, min(str_to_date(orderDate,
'%d-%m-%y')) as first_order_date
from orders_data
group by customer_id;

select customer_id, max(str_to_date(orderDate,'%d-%m-%y')) as latest_order_date
from orders_data
group by customer_id;

select customer_id, count(order_id) as total_orders, sum(quantity*price) as total_spending
from orders_data
group by customer_id
having total_orders >=2;

select product, sum(quantity*price) as total_revenue, round(sum(quantity*price)*100/
(select sum(quantity*price) from orders_data),
2) as revenue_percentage
from orders_data
group by product;

select c.customer_id , c.name 
from customer_data as c
left join orders_data as o
on c.customer_id = o.customer_id
where o.customer_id is null;

select product, sum(quantity*price) as total_revenue
from orders_data
group by product
order by total_revenue desc
limit 3;

select product, avg(quantity*price) as avg_order_value
from orders_data
group by product;

select customer_id, sum(quantity*price) as total_spending
from orders_data
group by customer_id
having total_spending > (select avg(quantity*price) from orders_data);

select customer_id, sum(quantity*price) as total_spending , 
rank() over (order by sum(quantity*price)desc) as spending_rank
from orders_data
group by customer_id ;

with customer_spending as (select customer_id, sum(quantity*price) as total_spending
from orders_data 
group by customer_id
)
select* from customer_spending
where total_spending > (select avg(quantity*price) as avg_spending 
from orders_data);

select customer_id, sum(quantity*price) as total_spending ,
 rank()over (order by sum(quantity*price) desc) as rank_num 
 from orders_data
 group by customer_id
 order by rank_num desc;
 
 with customer_spending as 
 (select customer_id, sum(quantity*price) as total_spending
 from orders_data
 group by 
 customer_id),
 ranked as (select customer_id, total_spending, 
 rank()over(order by total_spending desc) as rank_num
 from customer_spending)
 select customer_id, total_spending, rank_num from ranked
 where rank_num <= 2;
 
with customer_spending as (select c.customer_id, c.name, c.country, sum(o.quantity*o.price) as total_spending 
from customer_data as c
inner join orders_data as o
on c.customer_id = o.customer_id
group by c.customer_id , c.name, c.country
)
select customer_id, name,country, total_spending from customer_spending 
order by total_spending desc
limit 1;


 
 
