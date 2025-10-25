/*
create database if not exists sql_basics;

use sql_basics;

create table product (
	product_code int primary key,
    product_name varchar(50),
    price decimal(10,2), -- more accurate decimal than float for money values. 2 digits after the decimal point
    stock int,
    category varchar(30)
);

create table customer (
	customer_id int primary key,
    customer_name varchar(50),
    location varchar(30),
    phone_number varchar(20)
);

create table sales (
	sales_date date,
    order_number int primary key,
	product_code int,
    product_name varchar(50),
    quantity int,
    price decimal(10,2),
    foreign key (product_code) references product(product_code) -- set a link between sales.product_code and product.product_code (note that product.product_code must be the primary key of the other table)
    /*
    This is a constraint use-case. Practically, foreign key means "Every product_code value in sales must also exist in product."
    So:
		You can’t insert a sale for a non-existent product.
		You can’t delete a product if there are sales referencing it.
		You can’t change the data type or drop the referenced column without removing or disabling the constraint first.
	If needed, there is ways to drop or modify the contraint. Not covered in this example
);


-- Fill in tables with initial data
insert into product (product_code, product_name, price, stock, category)
values
	(1, 'Bananas', 1.20, 100, 'Fruits'),
    (2, 'Garlic', 0.80, 100, 'Vegetables');
    
insert into customer (customer_id, customer_name, location, phone_number)
values
	(1, 'Alice', 'Arlanda','+46123123123'),
    (2, 'Bob', 'Barcelona', '+34123123123');
    
insert into sales (sales_date, order_number, product_code, product_name, quantity, price)
values
	('2025-10-18', 1, 1, 'Bananas', 50, 1.20 ),
    ('2025-10-17', 2, 2, 'Garlic', 50, 0.80);
    

    
-- Check each table content
select * from product;
select * from customer;
select * from sales;


alter table sales
add column s_no int after order_number,
add column categories varchar(30) after product_name;

describe sales;

alter table product
modify column stock varchar(20);

rename table costumer to customer_details;

alter table sales
drop column s_no,
drop column categories;

describe sales;

select * from product 
where category = 'Stationary';

select distinct category from product; -- DISTINCT removes duplicates from the result set.

select * from sales 
where quantity > 2 and price < 500;

select customer_name from customer
where customer_name like '%a'; -- % means “any number of characters,”

select * from product 
order by price desc;
*/