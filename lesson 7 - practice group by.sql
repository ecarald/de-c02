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
Dame sólo la fila donde Count = 1
Output:
category  Count
-------------------------
Snacks	1
*/
