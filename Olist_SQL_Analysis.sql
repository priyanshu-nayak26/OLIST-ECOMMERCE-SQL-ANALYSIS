-- ============================================
-- PROJECT: E-Commerce Data Analysis using PostgreSQL
-- DATASET: Olist Brazilian E-Commerce Dataset
-- DATABASE: olist_ecommerce
-- ============================================

-- SECTION 1: BASIC SQL QUERIES


-- 1. Display all customer records
SELECT *
FROM customers
LIMIT 10;


-- 2. Filter customers by state
SELECT *
FROM customers
WHERE customer_state = 'SP'
LIMIT 10;


-- 3. Sort customers by city
SELECT *
FROM customers
ORDER BY customer_city ASC
LIMIT 10;


-- 4. Count customers in each state
SELECT
    customer_state,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;


-- 5. Calculate total revenue
SELECT
    SUM(payment_value) AS total_revenue
FROM order_payments;


-- 6. Calculate average payment
SELECT
    AVG(payment_value) AS average_payment
FROM order_payments;


-- SECTION 2: SQL JOINS

-- 7. INNER JOIN: Customers and orders
SELECT
    c.customer_id,
    c.customer_city,
    c.customer_state,
    o.order_id,
    o.order_status
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
LIMIT 10;


-- 8. LEFT JOIN: All customers and their orders
SELECT
    c.customer_id,
    c.customer_city,
    o.order_id,
    o.order_status
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
LIMIT 10;


-- 9. RIGHT JOIN: All orders and matching customers
SELECT
    o.order_id,
    o.order_status,
    c.customer_id,
    c.customer_city
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id
LIMIT 10;



-- SECTION 3: SUBQUERIES

-- 10. Find payments greater than average payment
SELECT
    order_id,
    payment_value
FROM order_payments
WHERE payment_value > (
    SELECT AVG(payment_value)
    FROM order_payments
)
LIMIT 10;


-- SECTION 4: VIEWS

-- 11. Create a view for order summary
CREATE OR REPLACE VIEW order_summary AS
SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp
FROM orders;

-- Display records from the view
SELECT *
FROM order_summary
LIMIT 10;


-- SECTION 5: INDEXES

-- 12. Create an index on customer_state
CREATE INDEX IF NOT EXISTS idx_customers_state
ON customers(customer_state);

-- Verify the index
SELECT indexname
FROM pg_indexes
WHERE tablename = 'customers';

