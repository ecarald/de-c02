-- (INNER) JOIN example
/*
create database learning_sql;
use learning_sql;

create table product (
	product_code int primary key,
    product_name varchar(50),
    price decimal(10,2)
);

create table sales (
    order_number int primary key,
	product_code int,
    quantity int
);

insert into product (product_code, product_name, price)
values
	(1, 'Apples', 2.50),
    (2, 'Bananas', 1.20),
    (3, 'Oranges', 1.80);
    
insert into sales (order_number, product_code, quantity)
values
	(101, 1, 10),
    (102, 2, 5),
    (103, 1, 20);
    
-- Check each table content
select * from product;
select * from sales;
    
select
	sales.order_number,
    product.product_name,
    product.price,
    sales.quantity,
    (product.price * sales.quantity) as total_sales
    from sales
    join product
    on sales.product_code = product.product_code;
    

-- LEFT JOIN example
-- insert new row in product
insert into product (product_code, product_name, price)
values
	(4, 'Grapes', 2.00);
    
select
    product.product_name,
    product.price,
	sales.order_number,
    sales.quantity
    from product
    left join sales
    on product.product_code = sales.product_code;
*/
/*
LEFT JOIN means:

"Give me all rows from the left table (product), and any matching rows from the right table (sales)."

For Oranges and Grapes, there are no matching sales,
so MySQL fills the sales columns with NULL.
*/

-- Bonus learning
/*
Filtering to find unsold products
If you just want to find which products have never been sold
*/
/*
select product_name
from product
left join sales
on product.product_code = sales.product_code
where sales.product_code is null;
*/

/*
-- Check which DB I am currenlt using:
show databases;
select database();
*/

--  Example for obtaining the intersection between 2 different tables without duplicates
/*
create table if not exists t1 (
	id int,
    name varchar(20),
    age int
    );

create table if not exists t2 (
	id int,
    course varchar(20),
    grade char
    );

insert into t1 (id, `name`, age) values
	(1, 'Alice', 10),
    (2, 'Bob', 20),
    (3, 'Charlie', 30);

insert into t2 (id, course, grade) values
	(1, 'Math', 'A'),
    (2, 'English', 'B'),
    (3, 'Science', 'C');

-- Oop! By mistake for this example I wrote id=3 instead of id=4. Let me fix it:
update t2 set id=4 where course='Science';


select t1.id, t1.name
from t1
join t2
on t1.id = t2.id;
Outcome:
id   name
----------
1   Alice
2   Bob
*/

-- Otra forma interesante instead of join: Subquery dentro de query
select distinct t1.id, t1.name from t1
where id in (select id from t2);