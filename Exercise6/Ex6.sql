CREATE DATABASE md_ss05_ex6;
USE md_ss05_ex6;

CREATE TABLE Customers  (
	customer_id INT PRIMARY KEY NOT NULL,
    customer_name  VARCHAR(150) NOT NULL
);

CREATE TABLE Orders  (
	order_id INT PRIMARY KEY NOT NULL,
    order_date  DATETIME NOT NULL,
    customer_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_items  (
	oi_id INT PRIMARY KEY AUTO_INCREMENT,
	order_id INT NOT NULL,
    customer_id INT NOT NULL,
    product_name  VARCHAR(150) NOT NULL,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

SELECT o.order_id,customer_name,SUM(price*quantity) AS tong_tien FROM Orders o
LEFT JOIN Customers ON o.customer_id=Customers.customer_id
INNER JOIN Order_items ON o.order_id = Order_items.order_id
GROUP BY order_id;

SELECT c.customer_id,customer_name,SUM(price*quantity) AS tong  FROM Customers c
INNER JOIN Order_items ON c.customer_id = Order_items.customer_id
GROUP BY customer_id;

SELECT c.customer_id,customer_name,SUM(price*quantity) AS tong  FROM Customers c
INNER JOIN Order_items ON c.customer_id = Order_items.customer_id
GROUP BY customer_id
HAVING SUM(price*quantity)>20000000;

SELECT c.customer_id,customer_name,SUM(price*quantity) AS tong  FROM Customers c
INNER JOIN Order_items ON c.customer_id = Order_items.customer_id
GROUP BY customer_id
HAVING SUM(price*quantity) = (
    SELECT MAX(SumPrice)
    FROM (
        SELECT SUM(price*quantity) AS SumPrice
        FROM Order_items
        GROUP BY customer_id
    ) AS SubTable
);