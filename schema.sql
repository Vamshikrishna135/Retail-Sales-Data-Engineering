-- Retail Sales Database (MySQL 8.0)
CREATE DATABASE IF NOT EXISTS retail_sales;
USE retail_sales;

CREATE TABLE customers (
 customer_id INT PRIMARY KEY, customer_name VARCHAR(100), gender VARCHAR(10),
 age INT, city VARCHAR(60), signup_date DATE, customer_segment VARCHAR(20)
);
CREATE TABLE categories (
 category_id INT PRIMARY KEY, category_name VARCHAR(60)
);
CREATE TABLE stores (
 store_id INT PRIMARY KEY, store_name VARCHAR(100), city VARCHAR(60),
 state VARCHAR(60), store_type VARCHAR(20)
);
CREATE TABLE products (
 product_id INT PRIMARY KEY, category_id INT, product_name VARCHAR(100),
 category_name VARCHAR(60), unit_price DECIMAL(12,2), cost_price DECIMAL(12,2),
 stock_quantity INT, FOREIGN KEY(category_id) REFERENCES categories(category_id)
);
CREATE TABLE orders (
 order_id INT PRIMARY KEY, customer_id INT, store_id INT, order_date DATE,
 order_status VARCHAR(20), sales_channel VARCHAR(20), order_amount DECIMAL(12,2),
 FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
 FOREIGN KEY(store_id) REFERENCES stores(store_id)
);
CREATE TABLE order_items (
 order_item_id INT PRIMARY KEY, order_id INT, product_id INT, quantity INT,
 unit_price DECIMAL(12,2), discount_pct DECIMAL(5,2), line_total DECIMAL(12,2),
 FOREIGN KEY(order_id) REFERENCES orders(order_id),
 FOREIGN KEY(product_id) REFERENCES products(product_id)
);
CREATE TABLE payments (
 payment_id INT PRIMARY KEY, order_id INT, payment_date DATE,
 payment_method VARCHAR(30), payment_status VARCHAR(20), amount DECIMAL(12,2),
 FOREIGN KEY(order_id) REFERENCES orders(order_id)
);
CREATE TABLE returns (
 return_id INT PRIMARY KEY, order_id INT, return_date DATE,
 return_reason VARCHAR(50), refund_amount DECIMAL(12,2),
 FOREIGN KEY(order_id) REFERENCES orders(order_id)
);
