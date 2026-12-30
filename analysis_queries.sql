-- Retail Sales Project: starter SQL analysis queries
-- 1. Monthly revenue (exclude cancelled orders)
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,
       ROUND(SUM(oi.line_total),2) AS revenue
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
WHERE o.order_status NOT IN ('Cancelled','Returned')
GROUP BY sales_month ORDER BY sales_month;

-- 2. Top 10 products by units sold
SELECT p.product_name, SUM(oi.quantity) AS units_sold
FROM order_items oi JOIN products p ON oi.product_id=p.product_id
GROUP BY p.product_id,p.product_name
ORDER BY units_sold DESC LIMIT 10;

-- 3. Revenue by city
SELECT s.city, ROUND(SUM(o.order_amount),2) AS revenue
FROM orders o JOIN stores s ON o.store_id=s.store_id
WHERE o.order_status='Delivered'
GROUP BY s.city ORDER BY revenue DESC;

-- 4. Customer lifetime value
SELECT c.customer_id,c.customer_name,
       ROUND(SUM(o.order_amount),2) AS lifetime_value
FROM customers c JOIN orders o ON c.customer_id=o.customer_id
WHERE o.order_status='Delivered'
GROUP BY c.customer_id,c.customer_name
ORDER BY lifetime_value DESC LIMIT 20;

-- 5. Payment method distribution
SELECT payment_method, COUNT(*) AS transactions,
       ROUND(SUM(amount),2) AS payment_amount
FROM payments WHERE payment_status='Paid'
GROUP BY payment_method ORDER BY transactions DESC;

-- 6. Return rate by product category
SELECT p.category_name,
       COUNT(DISTINCT r.order_id) AS returned_orders
FROM returns r
JOIN order_items oi ON r.order_id=oi.order_id
JOIN products p ON oi.product_id=p.product_id
GROUP BY p.category_name ORDER BY returned_orders DESC;
