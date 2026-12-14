-- Procedurelar queryi

create procedure sp_CalculateStoreKPI @storeId int
as
begin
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
where stores.store_id = @storeId
group by stores.store_id, store_name
end
go


exec sp_CalculateStoreKPI @storeId = 1


-- ###################################-----
go 

create procedure sp_GenerateRestockList @storeId int
as
begin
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
	where quantity < 10 and s.store_id = @storeId
end
go


exec sp_GenerateRestockList @storeId = 1

-- ##################################################-----------
go

create procedure sp_CompareSalesYearOverYear @year1 int, @year2 int
as
begin
	select 
	    year(orders.order_date) as sales_year, 
	    sum(quantity * list_price * (1-discount)) as total_revenue 
	from orders 
	join order_items on orders.order_id = order_items.order_id 
	where year(orders.order_date) in (@Year1, @Year2) 
	group by year(orders.order_date)
end
go

exec sp_CompareSalesYearOverYear @year1 = 2016 , @year2 = 2017

---#################################################---------
go

create procedure sp_GetCustomerProfile @customerId int
as
begin 
	select 
		c.customer_id,
		first_name,
		last_name,
		count(distinct o.order_id) as total_orders,
		sum(quantity * list_price * (1 - discount)) as total_spend
	from customers as c
	join orders as o on
	c.customer_id = o.customer_id
	join order_items as ot on 
	o.order_id = ot.order_id
	where c.customer_id = @customerId
	group by c.customer_id,	first_name,	last_name

end
go


exec sp_GetCustomerProfile @customerId = 2

