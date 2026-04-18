DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS riders;
DROP TABLE IF EXISTS restaurants;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (customer_id INT PRIMARY KEY, customer_name VARCHAR(100), reg_date DATE);
CREATE TABLE restaurants (restaurant_id INT PRIMARY KEY, restaurant_name VARCHAR(100), city VARCHAR(50), opening_hours VARCHAR(50));
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT REFERENCES customers(customer_id), restaurant_id INT REFERENCES restaurants(restaurant_id), order_item VARCHAR(200), order_date DATE, order_time TIME, order_status VARCHAR(20), total_amount FLOAT);
CREATE TABLE riders (rider_id INT PRIMARY KEY, rider_name VARCHAR(100), sign_up DATE);
CREATE TABLE deliveries (delivery_id INT PRIMARY KEY, order_id INT REFERENCES orders(order_id), delivery_status VARCHAR(20), delivery_time INT, rider_id INT REFERENCES riders(rider_id));
