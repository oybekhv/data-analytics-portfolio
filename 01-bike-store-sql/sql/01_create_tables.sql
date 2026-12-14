--create database [Bike Store]
--go
--use [Bike Store]


--birinchi navbat ish osonroq bolishi uchun hech qanday PK va FK larsiz jadval yarataman

create table categories(
    category_id int PRIMARY KEY,
    category_name varchar(100))


create table brands(
	brand_id int PRIMARY KEY,
	brand_name varchar(100))


create table customers(
	customer_id	int PRIMARY KEY,
	first_name	varchar(50),
	last_name varchar(50),
	phone varchar(25),
	email varchar(100),
	street varchar(100),
	city varchar(50),
	[state] varchar(50),
	zip_code varchar(10))


create table stores(
	store_id int PRIMARY KEY,
	store_name varchar(100),
	phone varchar(25),
	email varchar(50),
	street varchar(100),
	city varchar(50),
	[state] varchar(50),
	zip_code varchar(50))




create table staffs(
	staff_id int PRIMARY KEY,
	first_name	varchar(50),
	last_name varchar(50),
	phone varchar(25),
	email varchar(100),
	active bit,
	store_id int FOREIGN KEY REFERENCES stores(store_id),
	manager_id int FOREIGN KEY REFERENCES staffs(staff_id))



create table products(
	product_id int primary key,
	product_name varchar(100),
	brand_id int foreign key references brands(brand_id),
	category_id int foreign key references categories(category_id),
	model_year int,
	list_price decimal(10,2))


create table orders(
	order_id int primary key,
	customer_id int foreign key references customers(customer_id),
	order_status int,
	order_date date,
	required_date date,
	shipped_date date,
	store_id int foreign key references stores(store_id),
	staff_id int foreign key references staffs(staff_id))



create table order_items(
	order_id int foreign key references orders(order_id),
	item_id int,
	product_id int foreign key references products(product_id),
	quantity int,
	list_price decimal(10,2),
	discount decimal(4,2),
	PRIMARY KEY (order_id, item_id))


create table stocks(
	store_id int foreign key references stores(store_id),
	product_id int foreign key references products(product_id),
	quantity int)


	