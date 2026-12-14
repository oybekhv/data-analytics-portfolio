-- Viewlar
go


create view vw_StoreSalesSummary as
select 
	stores.store_id,
	store_name,
	sum(quantity * list_price * (1 - discount)) as total_revenue,
	count(distinct orders.order_id) as total_orders,
	sum(quantity * list_price * (1 - discount)) / count(distinct orders.order_id) as avg_order_value
from stores
join orders on
stores.store_id = orders.store_id
join order_items on
 orders.order_id = order_items.order_id
 group by stores.store_id, store_name


go
 select * from vw_StoreSalesSummary

 go



 go

 create view vw_TopSellingProducts as
select 
	p.product_id, 
	product_name,
	sum(o.quantity) as total_quantity_sold,
	sum(o.quantity * o.list_price * (1 - discount)) as total_revenue,
	rank() over (order by(sum(o.quantity * o.list_price * (1 - discount))) desc) as sales_rank	 	
from products as p
join order_items as o on
p.product_id = o.product_id
group by p.product_id, product_name

go
select * from vw_TopSellingProducts

go

create view vw_InventoryStatus as
select 
	s.store_id, 
	store_name, 
	s.product_id, 
	product_name, 
	quantity
from stocks as s
join products as p on
s.product_id = p.product_id
join stores on
s.store_id = stores.store_id
where quantity < 10


go
select * from vw_InventoryStatus

go


create view vw_StaffPerformance as 
select 
	staffs.staff_id, 
	first_name, 
	last_name,
	count(distinct orders.order_id) as total_orders,
	sum(quantity * list_price * (1 - discount)) as total_revenue
from staffs
join orders on
staffs.staff_id = orders.staff_id
join order_items on
orders.order_id = order_items.order_id
group by staffs.staff_id, first_name, last_name


go
select * from vw_StaffPerformance
order by total_revenue

go

-- pastdagi regional view trend - customers boyicha tayyorlandi

create view vw_RegionalTrends as
select 
	city,
	state,
	sum(quantity * list_price * (1 - discount)) as total_revenue,
	count(distinct orders.order_id) as total_orders

from customers
join orders on 
customers.customer_id = orders.customer_id
join order_items on
orders.order_id = order_items.order_id
group by city, state


go
select * from vw_RegionalTrends

go

create view vw_SalesByCategory as
select 
	c.category_id, 
	category_name,
	sum(o.quantity) as total_quantity_sold,
	sum((o.quantity * o.list_price * (1-discount))) as total_revenue

from categories as c
join products as p on
c.category_id = p.category_id
join order_items as o on
p.product_id = o.product_id
group by c.category_id, category_name

go
select * from vw_SalesByCategory








