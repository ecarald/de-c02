-- 1️⃣ Use the correct database
USE sample_2;

-- 2️⃣ Drop existing sales table if it exists (to avoid duplicates)
DROP TABLE IF EXISTS sales;

-- 3️⃣ Create the sales table with id as primary key
CREATE TABLE sales (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    product VARCHAR(20),
    amount INT
);

-- 4️⃣ Insert initial rows
INSERT INTO sales (product, amount)
VALUES
('Apples', 10),
('Oranges', 20),
('Apples', 15),
('Bananas', 5),
('Oranges', 10);

-- 5️⃣ Add the region column
ALTER TABLE sales
ADD COLUMN region VARCHAR(20) AFTER product;

-- 6️⃣ Populate the region column
SET SQL_SAFE_UPDATES = 0;

UPDATE sales
SET region = CASE
    WHEN product = 'Apples' THEN 'East'
    WHEN product = 'Oranges' THEN 'West'
    WHEN product = 'Bananas' THEN 'East'
END
WHERE id IS NOT NULL;  -- all rows have an id, satisfies safe update mode


-- 7️⃣ Verify the table
SELECT * FROM sales;
