create table products
(product_id int primary key,
product_name varchar(50),
category varchar(50),
price decimal(10,2),
stock_quantity int);

insert into products
values(1, 'Wireless Mouse', 'Electronics', 900, 50),
(2, 'Notebook', 'Stationery', 50, 200),
(3, 'Water Bottle', 'Home & Kitchen', 250, 100),
(4, 'Bluetooth Speaker', 'Electronics', 1600, 30),
(5, 'Desk Lamp', 'Home & Kitchen', 800, 40);