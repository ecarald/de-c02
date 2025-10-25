/*
use learning_sql;
CREATE TABLE sales_v3 (
    order_id INT PRIMARY KEY,
    product VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2)
);

INSERT INTO sales_v3 (order_id, product, quantity, price)
VALUES
    (1, 'Apples', 10, 2.50),
    (2, 'Bananas', 20, 1.50),
    (3, 'Oranges', 15, 3.00),
    (4, 'Bananas', 5, 1.50);
*/    
-- Find the average total sale amount per product, but do it using a subquery inside the FROM clause.
/*
Expected outcome:
Apple 25
Bananas 18.75 = (20*1,5 + 5*1,5)/2
Oranges 45
*/
-- Option 1:
-- select product, round(avg(quantity * price),2) as total_value from sales_v3 group by product;
-- Option 2: Inner subquery
select product, avg(total_value) as avg_value
from (
select product, (quantity * price) as total_value from sales_v3
) as subquery
group by product;