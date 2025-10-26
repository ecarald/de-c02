/*
create database if not exists aircargo_db;
use aircargo_db;
*/

/*
2. Write a query to create a route_details table,
Using suitable data types for the fields, such as route_id, flight_num, origin_airport, destination_airport, aircraft_id, and distance_miles.
Implement the check constraint for the flight number and unique constraint for the route_id fields.
Also, make sure that the distance miles field is greater than 0.
*/
/*
drop table passenger_on_flights;
drop table routes;
*/
create table if not exists aircrafts (
	aircraft_id varchar(20) primary key
);

create table if not exists routes (
	route_id int primary key, -- since route_id is the primary key it is unique by definition
	flight_num int not null unique, -- referenced keys must be 'unique' dy definition
    -- looking at the provided datasets, flight_num is always a number. Hence no need to define specific pattern contraint, apart from not null
	origin_airport varchar(3),
	destination_airport varchar(3),
	aircraft_id varchar(20), 
	distance_miles int check (distance_miles > 0),
	
    -- Foreign key constraint
    -- Using the naming convention: fk_<referencing_table>_<referenced_table>_<column_name>
    constraint fk_routes_aircrafts_aircraft_id foreign key (aircraft_id) references aircrafts(aircraft_id)
    
    -- Note: If the requirement was that flight_num would follow a concrete pattern, i.e. string of letters and numbers with a certain format, we could state the following:
	-- constraint check_flight_number check (flight_num like '[A-Z]%[0-9]%')
);

/*
3. Write a query to display all the passengers (customers) who have travelled in routes 01 to 25. 
Import data from the passengers_on_flights and customer tables.
*/
-- Step 1: Create necessary tables
/*
create table if not exists customers (
	customer_id int primary key,
    first_name varchar(30),
    last_name varchar(30),
    date_of_birth date,
    gender char check (gender in ('M', 'F', 'O'))
);

create table if not exists passenger_on_flights (
	customer_id int,
    aircraft_id varchar(20),
    route_id int ,
    depart varchar(3),
    arrival varchar(3),
    seat_num varchar(4),
    class_id varchar(20),
    travel_date date,
    flight_num int,    
    -- Foreign key constraints
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_route FOREIGN KEY (route_id) REFERENCES routes(route_id),
    CONSTRAINT fk_passenger_on_flights_aircrafts_aircraft_id FOREIGN KEY (aircraft_id) REFERENCES aircrafts(aircraft_id),
    CONSTRAINT fk_flight FOREIGN KEY (flight_num) REFERENCES routes(flight_num)
);
*/
-- Step 2: Import data_sets by converting types on the fly
/*
-- 2.1 - customers table
describe aircargo_db.customer_dataset;
insert into customers (customer_id, first_name, last_name, date_of_birth, gender)
select 
	customer_id,
    CAST(first_name AS CHAR(30)),
    CAST(last_name AS CHAR(30)),
    STR_TO_DATE(date_of_birth, '%d-%m-%Y'),
    UPPER(SUBSTRING(gender, 1, 1))           -- take first letter, uppercase it (e.g. 'Male' → 'M')
FROM aircargo_db.customer_dataset;
select * from customers limit 10;

-- 2.2 Populate aircrafts table from aircargo_db.routes_dataset with no duplicates
insert into aircrafts (aircraft_id)
select distinct aircraft_id
from aircargo_db.routes_dataset;
select * from aircrafts;

-- 2.3 Populate routes table from aircargo_db.routes_dataset
describe aircargo_db.routes_dataset;
insert into routes (route_id, flight_num, origin_airport, destination_airport, aircraft_id, distance_miles)
select
	route_id,
    flight_num,
    CAST(origin_airport AS CHAR(3)),
    CAST(destination_airport AS CHAR(3)),
    aircraft_id,
    distance_miles
from aircargo_db.routes_dataset;
select * from routes limit 10;

-- 2.4 Populate passenger_on_flights from aircargo_db.passengers_on_flights_dataset
describe aircargo_db.passengers_on_flights_dataset;
insert into passenger_on_flights (customer_id, aircraft_id, route_id, depart, arrival, seat_num, class_id, travel_date, flight_num)
select
	customer_id,
    CAST(aircraft_id AS CHAR(20)),
    route_id,
    CAST(depart AS CHAR(3)),
    CAST(arrival AS CHAR(3)),
    CAST(seat_num AS CHAR(4)),
    CAST(class_id AS CHAR(20)),
    STR_TO_DATE(travel_date, '%d-%m-%Y'),
    flight_num    
from aircargo_db.passengers_on_flights_dataset;
select * from passenger_on_flights;

-- Step 3: Query to display all the passengers (customers) who have travelled in routes 01 to 25. 
select 
	c.customer_id,
    c.first_name,
    c.last_name,
    p.route_id,
    p.travel_date
from passenger_on_flights as p
join customers as c
on p.customer_id = c.customer_id
where p.route_id between 1 and 25
order by p.route_id;
*/
/*
4. Write a query to identify the number of passengers and total revenue in business class from the ticket_details table.
*/
/*
-- First let´s fix the typo 'Bussiness'
update aircargo_db.ticket_details_dataset 
set class_id = 'Business'
where class_id = 'Bussiness';

-- Then let´s give consistency to the column names
alter table aircargo_db.ticket_details_dataset 
	rename column Price_per_ticket to price_per_ticket;

-- Query
select 
	class_id,
    sum(no_of_tickets) as total_passengers,
    sum(no_of_tickets * price_per_ticket) as total_revenue
from aircargo_db.ticket_details_dataset
where class_id = 'Business';
*/
/*
5. Write a query to display the full name of the customer by extracting the first name and last name from the customer table.
*/
/*
select
	customer_id,
	concat(first_name, ' ', last_name) as full_name
from customers limit 10;
*/
/*
6. Write a query to extract the customers who have registered and booked a ticket.
Use data from the customer and ticket_details tables.
*/
/*
select
	t.customer_id,
    concat(c.first_name, ' ', c.last_name) as full_name,
    t.class_id,
    sum(t.no_of_tickets) as total_purchased_tickets
from aircargo_db.ticket_details_dataset as t
join customers as c
on t.customer_id = c.customer_id
group by
	t.customer_id,
    c.first_name,
    c.last_name,
    t.class_id
order by t.customer_id ASC;
*/
/*
7. Write a query to identify the customer’s first name and last name based on their customer ID and brand (Emirates) from the ticket_details table.
*/
/*
select 
	t.customer_id,
    concat(c.first_name, ' ', c.last_name) as full_name,
    t.brand
from aircargo_db.ticket_details_dataset as t
join customers as c
on t.customer_id = c.customer_id
where t.brand = 'Emirates'
order by c.first_name ASC;
*/
/*
8. Write a query to identify the customers who have travelled by Economy Plus class
using Group By and Having clause on the passengers_on_flights table.
*/
/*
select 
	customer_id,
    class_id,
    count(*) as total_flights
from aircargo_db.ticket_details_dataset
group by class_id, customer_id
having class_id = 'Economy Plus';
*/
/*
9. Write a query to identify whether the revenue has crossed 10000
using the IF clause on the ticket_details table.
*/
/*
select
	sum(no_of_tickets * price_per_ticket) as total_revenue,
    -- if (total_revenue > 10000, 'Revenue crossed 10000', 'Revenue below 10000') No se puede usar el alias dentro del mismo select
    if (sum(no_of_tickets * price_per_ticket) > 10000,  'Revenue crossed 10000', 'Revenue below 10000') as revenue_status
from aircargo_db.ticket_details_dataset;
*/
/*
10. Write a query to create and grant access to a new user to perform operations on a database.
-- 1️⃣ Create the user (with a password)
CREATE USER 'new_user'@'localhost' IDENTIFIED BY 'StrongPassword123';

-- 2️⃣ Grant privileges on your database (e.g., aircargo_db)
GRANT ALL PRIVILEGES
ON aircargo_db.*
TO 'new_user'@'localhost';

-- 3️⃣ Apply the changes
FLUSH PRIVILEGES;
*/
/*
11. Write a query to find the maximum ticket price for each class
using window functions on the ticket_details table.
*/
/*
select distinct 
	class_id,
    max(price_per_ticket) over(partition by class_id order by price_per_ticket DESC) as max_price_per_class
from aircargo_db.ticket_details_dataset;
*/
/*
12. Write a query to extract the passengers whose route ID is 4
by improving the speed and performance of the passengers_on_flights table.
13. For the route ID 4, write a query to view the execution plan of the passengers_on_flights table.
*/
/*
create index idx_route_id on passenger_on_flights (route_id);
select customer_id from passenger_on_flights where route_id = 4;
-- Show executiom plan: Check whether the index is being used by running:
EXPLAIN SELECT * FROM passenger_on_flights WHERE route_id = 4;
*/
/*
/*
14. Write a query to calculate the total price of all tickets booked by a customer across different aircraft IDs
using rollup function.
*/
/*
-- The below query shows NULL for subtotals and grand total
SELECT 
    customer_id,
    aircraft_id,
    SUM(no_of_tickets * price_per_ticket) AS total_price
FROM aircargo_db.ticket_details_dataset
GROUP BY customer_id, aircraft_id WITH ROLLUP;
*/
-- The below query is more readeable 
SELECT 
    COALESCE(CAST(customer_id AS CHAR), '*** GRAND TOTAL ***') AS customer_id,
    COALESCE(aircraft_id, 'Subtotal per Customer') AS aircraft_id,
    SUM(no_of_tickets * price_per_ticket) AS total_price
FROM aircargo_db.ticket_details_dataset
GROUP BY customer_id, aircraft_id WITH ROLLUP;

