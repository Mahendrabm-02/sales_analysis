
--1. which rating is more and less
 select rating,count(*) total_rating_counts from product_reviews group by rating order by rating desc

--2. top 10 most sold products

select product_name, category, product_counts from (select count(*) as product_counts from product ) x order by product_counts limit 10

select 
    product_name,
    count(*) as product_counts
from product
group by product_name
order by product_counts desc
limit 10;


--3i. top 10 customers with most orders 
select * from orders

select c.name,count(o.order_id) as order_counts from orders as o inner join customer as c on c.customer_id = o.customer_id
group by c.name order by order_counts desc lImit 10

 --3ii. top 10 spenders

 select c.name,sum(o.total_amount) as money_spenders from orders as o inner join customer as c on c.customer_id = o.customer_id
group by c.name order by money_spenders desc lImit 10

-- 4.which category is running fast and generating more money
--i.
 select p.category,sum(oi.quantity * oi.unit_price) as revenue from product as p
 inner join order_items as oi on p.product_id = oi.product_id
 group by p.category
 order by revenue
 desc
--ii.
  select p.category, count(oi.order_item_id) as order_counts from product as p inner join order_items as oi on 
  p.product_id = oi.product_id group by p.category order by order_counts desc

--5.customers with most orders and least orders
--i.
 select c.name, count(oi.order_item_id) as order_counts from customer as c inner join orders 
 as o on c.customer_id = o.order_id inner join order_items as oi on 
 oi.order_id = o.order_id
 group by c.name 
 order by order_counts 
 desc 
 limit 10

 
  --ii customers with least orders
select c.name, count(oi.order_item_id) as order_counts from customer as c inner join orders 
 as o on c.customer_id = o.order_id inner join order_items as oi on 
 oi.order_id = o.order_id
 group by c.name 
 order by order_counts 
 asc
 limit 10
 
--6. top 10 countries revenue
 
  select o.shipping_country,sum(oi.quantity * oi.unit_price) as country_revenue from orders as o inner join order_items as oi 
  on o.order_id = oi.order_id
  group by o.shipping_country
  order by country_revenue
  desc 
  limit 10

--7.custoners with average frequent order

select avg(count_orders) from(
select c.name, count(oi.order_item_id) as count_orders from customer as c inner join orders as o on c.customer_id = o.customer_id
inner join order_items as oi on oi.order_id = o.order_id 
group by c.name
order by count_orders
desc ) as t

--8. yearwise revenue analysis

select sum(oi.quantity * oi.unit_price) as yearwise_revenue, extract(year from o.order_date) as years from orders as o inner join 
order_items as oi on o.order_id = oi.order_id
 group by  years
 order by years desc

 --9. customers with no orders

  select 
    count(*) as customers_with_no_orders
from customer c
left join orders o 
    on c.customer_id = o.customer_id
where o.order_id is null;


--10.gender analysis
select c.gender,sum( oi.quantity * oi.unit_price) as revenue from customer as c inner join orders as o on c.customer_id = o.order_id
inner join order_items as oi on o.order_id = oi.order_id
group by gender 
order by revenue desc
 