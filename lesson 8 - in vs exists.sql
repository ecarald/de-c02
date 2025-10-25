-- Understanding the differences and use of the EXISTS and IN clauses
/*
⚙️ 1. Conceptual difference between IN and EXISTS
Clause	What it does																How it works internally
IN		Checks if a value exists within a list (which can come from a subquery).	The subquery returns a list of values, and the outer query compares each row’s value to that list.
EXISTS	Checks if a subquery returns any rows (TRUE/FALSE).							The subquery is tested for existence — if at least one row matches, it stops searching and returns TRUE.

Syntax:
SELECT select_list FROM table WHERE IN/EXISTS (Subquery);
*/
/*
use learning_sql;
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(50)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE
);

INSERT INTO customers VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Carol');

INSERT INTO orders VALUES
(101, 1, '2025-10-01'),
(102, 2, '2025-10-05');

-- Let’s find all customers who have placed an order:
-- Using IN
SELECT customer_name
FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders);
*/
-- Using EXISTS
-- As soon as one match is found, it returns TRUE.
SELECT c.customer_name
FROM customers c
WHERE EXISTS (
  SELECT 1
  FROM orders o
  WHERE o.customer_id = c.customer_id
);


