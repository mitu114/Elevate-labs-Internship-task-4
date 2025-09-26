#Q1 Which customers spent the most(top 10 customers) ?

create view customer_spent_most as 
select concat(first_name," ",last_name) as customer_name,round(sum(total_price),2) as total_spending
from orders1 as a
inner join customers1 as b
on a.customer_id = b.customer_id
group by a.customer_id, customer_name
order by total_spending desc
limit 10;

#Q2 What are top 10 best selling products by quantity ?

create view top_10_best_selling_products as
select product_name,sum(quantity) as total_qty
from products1 as a
inner join order_items1 as b
on a.product_id = b.product_id
group by a.product_id,product_name
order by total_qty desc
limit 10;

#Q3 Which product categories generated the highest revenue ?

create view categories_generating_most_revenue as
select category,round(sum(quantity*price_at_purchase),2) as total_revenue
from order_items1 as a
inner join products1 as b
on a.product_id = b.product_id
group by category
order by total_revenue desc;

#Q4 What are most common payment methods ?

create view most_common_payment_method as
select payment_method,count(payment_method) as total 
from payment1
group by payment_method 
order by count(payment_method) desc ;

#Q5 Which shipping carrier delivers the most orders?

create view carrier_delivering_most_orders as
select carrier,count(carrier)
from shipments1
group by carrier
order by count(carrier) desc ;

#Q6 What is the average delivery time by carrier ?

create view  avg_delivery_time as
select carrier,avg(datediff(delivery_date,shipment_date)) as avg_delivery_time
from shipments1
group by carrier ;

#Q7 What is the avg total order value ?

create view avg_order_value as 
select avg(total_price) as avg_order_value
from orders1;

#Q8 Which suppliers provided the most products ?

create view supplier_providing_most_orders as
select supplier_name,sum(quantity) as total_products_delivered
from suppliers1 as a
inner join products1 as b 
on a.supplier_id = b.supplier_id
inner join order_items1 as c
on b.product_id = c.product_id
group by supplier_name
order by sum(quantity) desc
limit 10;

#Q9 What is the average product rating ?

create view avg_product_rating as
select avg(rating) as avg_product_rating
from reviews1;

#Q10 What are monthly sales trend ?

create view monthly_sales_trend as
select extract(month from order_date) as month,round(sum(price_at_purchase),2) as total
from orders1 as a
inner join order_items1 as b
on a.order_id = b.order_id
group by month
order by month;

# After creating view

#Q1 
select * from customer_spent_most;

#Q2
select * from top_10_best_selling_products;

#Q3 
select * from categories_generating_most_revenue;

#Q4
select * from most_common_payment_method;

#Q5
select * from carrier_delivering_most_orders;

#Q6
select * from avg_delivery_time ;

#Q7
select * from avg_order_value;

#Q8 
select * from supplier_providing_most_orders;

#Q9
select * from avg_product_rating ;

#Q10
select * from monthly_sales_trend;

