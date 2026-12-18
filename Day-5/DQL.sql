create database flipkart;
use flipkart;

CREATE TABLE Products (
    ProductID INT PRIMARY KEY auto_increment,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT,
    CreatedAt DATE,
    IsAvailable BOOLEAN
);

-- =========================================
-- 2. INSERT 20 PRODUCTS
-- =========================================y

INSERT INTO Products VALUES
(1, 'iPhone 15', 'Electronics', 80000, 10, '2024-01-10', TRUE),
(2, 'Samsung S24', 'Electronics', 75000, 15, '2024-02-15', TRUE),
(3, 'Dell Laptop', 'Electronics', 65000, 5, '2023-12-01', TRUE),
(4, 'HP Laptop', 'Electronics', 60000, 7, '2023-11-20', TRUE),
(5, 'Office Chair', 'Furniture', 7000, 20, '2024-03-05', TRUE),
(6, 'Study Table', 'Furniture', 12000, 8, '2024-03-12', TRUE),
(7, 'Water Bottle', 'Accessories', 500, 50, '2024-01-01', TRUE),
(8, 'Backpack', 'Accessories', 1500, 30, '2024-02-01', TRUE),
(9, 'Smart Watch', 'Electronics', 15000, 12, '2024-04-01', TRUE),
(10, 'Bluetooth Speaker', 'Electronics', 3000, 25, '2024-04-10', TRUE),
(11, 'Notebook', 'Stationery', 50, 100, '2024-01-05', TRUE),
(12, 'Pen Pack', 'Stationery', 100, 200, '2024-01-08', TRUE),
(13, 'Gaming Mouse', 'Electronics', 2000, 18, '2023-10-10', TRUE),
(14, 'Keyboard', 'Electronics', 2500, 22, '2023-09-15', TRUE),
(15, 'Monitor', 'Electronics', 18000, 6, '2023-08-20', TRUE),
(16, 'Sofa', 'Furniture', 35000, 3, '2023-07-01', TRUE),
(17, 'Dining Table', 'Furniture', 40000, 2, '2023-06-10', FALSE),
(18, 'Headphones', 'Electronics', 5000, 14, '2024-05-01', TRUE),
(19, 'Coffee Mug', 'Accessories', 300, 60, '2024-05-05', TRUE),
(20, 'Tablet', 'Electronics', 30000, 9, '2024-06-01', TRUE);

select * from products;

select productname from products;
select productname,price,stock from products;
select * from products where stock>10;
select * from products where price<1000;
select * from products where productid=1;

-- using alias 
select productname as high_price_products from products where price>10000;
select productname as low_price_products from products where price<1000;

-- using between
select productname,stock from products where price between 2000 and 5000;
select * from products where productid between 5 and 15;

-- using like
select * from products where productname like "s%"; -- words starts with s
select * from products where productname like "e%"; -- words starts with e

select * from products where productname like "%e"; -- words ends with e

select * from products where productname like "%s%"; -- words that contain s 

select * from products where productname like "_a%"; -- words whose 2nd letter is s

select * from products where productname like "%i_"; -- words having i in the 2nd last letter

-- using in and not insert
select * from products where category in ("electronics","accessories");
select * from products where category not in ("electronics","accessories");

-- using order by
select * from products order by price; -- default it gives in ascending order
select * from products order by price desc;

select * from products order by stock;
select * from products order by stock desc;

-- using distict
select distinct category from products; -- gives all the different categories that present under category column
select distinct price from products;

-- using limit
select * from products order by price limit 10; -- gives the first 10 rows 
select * from products order by price desc limit 10; -- gives the first 10 rows from the products table which is ordered in descending order according to the price

-- using aggregation functions
select max(price) as costly_product from products;
select min(price) as cheap_product from products;
select sum(price) as total from products;
select avg(price) as average from products;
select count(*) as count_of_products from products;


