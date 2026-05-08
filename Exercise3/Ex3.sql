CREATE DATABASE md_ss05_ex3;
USE md_ss05_ex3;

CREATE TABLE products  (
	product_id VARCHAR(15) PRIMARY KEY NOT NULL,
    product_name  VARCHAR(150) NOT NULL,
	category  VARCHAR(25) NOT NULL,
	price DECIMAL(10, 2)
);

SELECT * FROM products
WHERE price > (SELECT AVG(price) FROM products);

SELECT * FROM products
WHERE(category, price) IN (
    SELECT category, MAX(price)
    FROM products
    GROUP BY category
);

SELECT * FROM products
WHERE category IN (
    SELECT category
    FROM products
	WHERE price > 20000000
    GROUP BY category
);