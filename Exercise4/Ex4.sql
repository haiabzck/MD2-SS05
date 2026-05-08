CREATE DATABASE md_ss05_ex4;
USE md_ss05_ex4;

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

SELECT order_id,order_date,customer_name FROM Orders
LEFT JOIN Customers ON Orders.customer_id=Customers.customer_id;

SELECT o.order_id,product_name,quantity,price FROM Orders o
INNER JOIN Order_items ON o.order_id = Order_items.order_id;

SELECT o.order_id,SUM(price*quantity) AS tong FROM Orders o
INNER JOIN Order_items ON o.order_id = Order_items.order_id
GROUP BY order_id;

SELECT o.order_id,SUM(price*quantity) AS tong FROM Orders o
INNER JOIN Order_items ON o.order_id = Order_items.order_id
GROUP BY order_id
HAVING SUM(price*quantity)>10000000;