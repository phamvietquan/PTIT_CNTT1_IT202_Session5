
CREATE DATABASE Thuong_mai_dien_tu;
USE Thuong_mai_dien_tu;
-- bảng sản phẩm
CREATE TABLE Products (
product_id INT,
product_name VARCHAR(255),
price DECIMAL(10,2),
stock INT,
status ENUM( 'active', 'inactive' )
);

INSERT INTO Products ( product_id, product_name, price, stock, status ) 
VALUES (1, 'Áo thun nam', 199000.00, 50, 'active'),
(2, 'Quần jean nữ', 399000.00, 30, 'active'),
(3, 'Giày thể thao', 599000.00, 20, 'inactive'),
(4, 'Balo laptop', 299000.00, 15, 'active'),
(5, 'Laptop Gaming', 25000000.00, 10, 'active');

SELECT * FROM Products;
SELECT * FROM Products WHERE status = 'active';
SELECT * FROM Products WHERE price > 1000000;
SELECT * FROM Products ORDER BY price;
DELETE FROM Products;

-- bảng khách hàng
CREATE TABLE Customers (
customer_id INT,
full_name VARCHAR(255),
email VARCHAR(255),
city VARCHAR(255),
status ENUM( 'active', 'inactive' )
);

INSERT INTO Customers (customer_id, full_name, email, city, status) 
VALUES (1, 'Nguyễn Văn An', 'an.nguyen@gmail.com', 'Hà Nội', 'active'),
(2, 'Trần Thị Bình', 'binh.tran@gmail.com', 'TP. Hồ Chí Minh', 'active'),
(3, 'Lê Văn Cường', 'cuong.le@gmail.com', 'Đà Nẵng', 'inactive'),
(4, 'Phạm Thị Dung', 'dung.pham@gmail.com', 'Cần Thơ', 'active'),
(5, 'Hoàng Minh Đức', 'duc.hoang@gmail.com', 'Hải Phòng', 'inactive');

SELECT * FROM Customers;
SELECT * FROM Customers WHERE city = 'TP. Hồ Chí Minh';
SELECT * FROM Customers WHERE city = 'Hà Nội' and status = 'active';
SELECT * FROM Customers ORDER BY full_name;

-- bảng đơn hàng
CREATE TABLE Orders (
order_id INT,
customer_id INT,
total_amount DECIMAL(10,2),
order_date DATE,
status ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO Orders (order_id, customer_id, total_amount, order_date, status)
VALUES
(1, 1, 1500000.00, '2025-01-05', 'completed'),
(2, 2, 299000.00,  '2025-01-10', 'pending'),
(3, 1, 25000000.00,'2025-01-15', 'completed'),
(4, 3, 599000.00,  '2025-01-18', 'cancelled'),
(5, 4, 399000.00,  '2025-01-20', 'pending');

SELECT * FROM Orders where status ='completed';
SELECT * FROM Orders where total_amount > 5000000;
SELECT * FROM Orders ORDER BY order_date DESC LIMIT 5;
SELECT * FROM Orders where status ='completed' order by total_amount desc ;

alter table Products
add sold_quantity int;

UPDATE Products
SET sold_quantity = CASE product_id
    WHEN 1 THEN 20
    WHEN 2 THEN 15
    WHEN 3 THEN 8
    WHEN 4 THEN 12
    WHEN 5 THEN 5
END;
select * from Products order by sold_quantity desc limit 2;
select * from Products order by sold_quantity desc limit 3 offset 2;
select * from Products where price < 2000000 order by sold_quantity desc;

INSERT INTO Orders (order_id, customer_id, total_amount, order_date, status)
VALUES
(6, 2, 1200000.00, '2025-01-22', 'completed'),
(7, 5, 890000.00,  '2025-01-23', 'pending'),
(8, 3, 4500000.00, '2025-01-24', 'completed'),
(9, 1, 199000.00,  '2025-01-25', 'pending'),
(10, 6, 3200000.00,'2025-01-26', 'completed'),
(11, 2, 760000.00, '2025-01-27', 'cancelled'),
(12, 4, 5400000.00,'2025-01-28', 'completed'),
(13, 5, 210000.00, '2025-01-29', 'pending'),
(14, 7, 980000.00, '2025-01-30', 'completed'),
(15, 1, 150000.00, '2025-01-31', 'pending');


SELECT * FROM Orders WHERE status != 'cancelled' ORDER BY order_date DESC LIMIT 5 OFFSET 0;
SELECT * FROM Orders WHERE status != 'cancelled' ORDER BY order_date DESC LIMIT 5 OFFSET 5;

SELECT * FROM Products WHERE status = 'active' AND price BETWEEN 1000000 AND 3000000 ORDER BY price ASC LIMIT 10 OFFSET 0;
SELECT * FROM Products WHERE status = 'active' AND price BETWEEN 1000000 AND 3000000 ORDER BY price ASC LIMIT 10 OFFSET 10;


