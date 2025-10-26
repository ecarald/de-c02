-- Lesson 7 - Practice how to filter duplicates in a table - Use of GROUP BY
/*
use learning_sql;

CREATE TABLE product_v2 (
    product_code INT,
    product_name VARCHAR(50),
    price DECIMAL(10,2),
    category VARCHAR(30)
);

INSERT INTO product_v2 (product_code, product_name, price, category)
VALUES
(1, 'Bananas', 1.20, 'Fruits'),
(2, 'Apples', 1.50, 'Fruits'),
(3, 'Oranges', 1.10, 'Fruits'),
(4, 'Garlic', 0.80, 'Vegetables'),
(5, 'Carrots', 0.90, 'Vegetables'),
(6, 'Notebook', 2.50, 'Stationery'),
(7, 'Pencil', 0.50, 'Stationery'),
(8, 'Chips', 1.30, 'Snacks');

-- Muestra el contenido de toda la tabla
select * from product_v2;

-- Dame el número de filas de toda la tabla
select count(*) from product_v2; -- count(*) = 8
*/
/*
/*
select category from product_v2;
-- Dame el contenido íntegro de la columna category
Output:
category
-------------
Fruits
Fruits
Fruits
Vegetables
Vegetables
Stationery
Stationery
Snacks
*/
/*
select category from product_v2 group by category;
Mirando sólo a la columna category, agrupa las filas --> 4 grupos
Output:
category
-------------
Fruits
Vegetables
Stationery
Snacks
*/
/*
select category, count(category) from product_v2 group by category;
-- select category, count(*) from product_v2 group by category; # same Output as the statement above
-- select category, count(*) as Count from product_v2 group by category; # same Output as the statement above, but renames the second column as "Count"
Cuenta el número de ocurrencias de cada grupo
/*
Output:
category  count(category)
-------------------------
Fruits	3
Vegetables	2
Stationery	2
Snacks	1
*/
/*
select category, count(*) as Count from product_v2 group by category having Count = 1;
HAVING es como WHERE pero para grouped data
Dame sólo la fila donde Count = 1
Output:
category  Count
-------------------------
Snacks	1
*/

/*
When you use the GROUP BY clause with more than one column, the database combines rows into a single group only when the values in all the specified columns are identical.

How Multi-Column Grouping Works
Think of multi-column grouping as creating a more specific, multi-layered summary of your data.
1.- Hierarchical Grouping: The database starts by grouping based on the first column listed. Then, within each of those initial groups, it further groups the rows based on the second column, and so on.
2.- Unique Combinations: The final summary rows you see are based on the unique combinations of values found across all the columns listed in the GROUP BY clause.
Example (Using passengers_on_flights data)
Imagine you want to know how many passengers flew a specific Flight Number on a specific Travel Date.
flight_num	travel_date	customer_id
FL100	2024-07-15	101
FL100	2024-07-15	102
FL100	2024-08-01	103
FL200	2024-07-15	104
FL200	2024-07-15	105

SELECT
    flight_num,
    travel_date,
    COUNT(customer_id) AS passengers_count
FROM
    passengers_on_flights
GROUP BY
    flight_num, travel_date;
    
    flight_num	travel_date	passengers_count
FL100	2024-07-15	2
FL100	2024-08-01	1
FL200	2024-07-15	2
The combination of FL100 and 2024-07-15 forms one group (count: 2).

The combination of FL100 and 2024-08-01 forms a separate group (count: 1).

The combination of FL200 and 2024-07-15 forms another separate group (count: 2).

The key takeaway is that an aggregated function (like COUNT, SUM, AVG) will be calculated independently for every unique set of values created by the combination of your GROUP BY columns.
*/
