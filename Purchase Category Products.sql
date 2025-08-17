CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

INSERT INTO customers VALUES
    (1, 'Alice'),
    (2, 'Bob'),
    (3, 'Charlie'),
    (4, 'Diana');


CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);

INSERT INTO categories VALUES
    (1, 'Electronics'),
    (2, 'Home'),
    (3, 'Furniture');


CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

INSERT INTO products VALUES
    (1, 'Laptop', 1),
    (2, 'Headphones', 1),
    (3, 'Blender', 2),
    (4, 'Chair', 3),
    (5, 'Smartphone', 1);


CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO purchases VALUES
    (1, 1, 1),  -- Alice buys Laptop
    (2, 1, 3),  -- Alice buys Blender
    (3, 2, 2),  -- Bob buys Headphones
    (4, 2, 5),  -- Bob buys Smartphone
    (5, 3, 4),  -- Charlie buys Chair
    (6, 4, 1);  -- Diana buys Laptop


SELECT * FROM CUSTOMERS
SELECT * FROM CATEGORIES
SELECT * FROM PRODUCTS
SELECT * FROM PURCHASES


/*
Retrieve the names of customers who have purchased products from multiple categories and the number of different categories they have purchased from.
*/
SELECT 
    c.customer_name,
    COUNT(DISTINCT cat.category_id) AS category_count
FROM customers c
JOIN purchases pu ON c.customer_id = pu.customer_id
JOIN products p ON pu.product_id = p.product_id
JOIN categories cat ON p.category_id = cat.category_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT cat.category_id) > 1;
