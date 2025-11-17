CREATE TABLE Products (
                          product_id SERIAL PRIMARY KEY,
                          category_id INT,
                          price NUMERIC(10,2),
                          stock_quantity INT
);
--1.
CREATE INDEX idx_products_category
    ON Products (category_id);
CLUSTER Products USING idx_products_category;

--2.
CREATE INDEX idx_products_price
    ON Products (price);
SELECT *
FROM Products
WHERE category_id = X
ORDER BY price;
SELECT *
FROM Products
WHERE category_id = X
ORDER BY price;

