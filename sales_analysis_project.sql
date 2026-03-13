* Project: E-commerce Sales Analysis Author: Prasanna
 Goal: Analyzing customer behavior and product performance for 2025. */

 -- 1. Database and Table Setup 
CREATE TABLE orders ( 
order_id INT PRIMARY KEY,
 customer_id INT,
 product VARCHAR(50), 
amount INT, order_date DATE
 );
 -- 2. Data Insertion
 INSERT INTO orders VALUES
 (1, 101, 'Laptop', 50000, '2025-01-10'), 
(2, 102, 'Mobile', 20000, '2025-01-11'), 
(3, 101, 'Headphones', 2000, '2025-01-12'), 
(4, 103, 'Laptop', 52000, '2025-02-01'),
 (5, 104, 'Tablet', 15000, '2025-02-03'),
 (6, 102, 'Mobile', 21000, '2025-02-05'); 
-- 3. Business Metric:
 Total Revenue 
-- This helps in understanding the overall business performance. 
SELECT SUM(amount) AS total_revenue FROM orders;
 -- 4. Product Performance Analysis
 -- Finding which products generate the most income. 
SELECT product, SUM(amount) AS total_sales 
FROM orders
 GROUP BY product 
ORDER BY total_sales DESC;
 -- 5. Customer Spending Behavior
Identifying top customers for loyalty programs.
SELECT customer_id,
 SUM(amount) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC;

-- 6. Time-Series Analysis: Monthly Sales
-- Monitoring business growth over time.
SELECT 
    MONTHNAME(order_date) AS month,
    SUM(amount) AS monthly_sales
FROM orders
GROUP BY MONTHNAME(order_date);

-- 7. Advanced Insight: Average Order Value (AOV)
-- To understand how much a customer typically spends per order.
SELECT ROUND(AVG(amount), 2) AS average_order_value FROM orders;

-- 8. Advanced Insight: High-Value Orders
-- Filtering orders above 25,000 for specific marketing focus.
SELECT * FROM orders 
WHERE amount > 25000;