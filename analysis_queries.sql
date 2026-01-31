-- 1. Which city has the highest total revenue (total_amount) from Gold members?
SELECT
    city,
    SUM(total_amount) AS total_revenue
FROM final_food_delivery_dataset
WHERE membership = 'Gold'
GROUP BY city
ORDER BY total_revenue DESC
LIMIT 1;

-- 2. Which cuisine has the highest average order value (AOV) across all orders?
SELECT 
    cuisine
, 
    AVG
(total_amount) AS average_order_value
FROM final_food_delivery_dataset
GROUP BY cuisine
ORDER BY average_order_value DESC
LIMIT 1;

-- 3. How many distinct users placed orders worth more than ₹1000 in total?
SELECT COUNT(*) AS user_count
FROM (
    SELECT user_id
    FROM final_food_delivery_dataset
    GROUP BY user_id
    HAVING SUM(total_amount) > 1000
) AS high_value_users;

-- 4. Which restaurant rating range generated the highest total revenue?
SELECT
    CASE 
        WHEN rating BETWEEN 3.0 AND 3.5 THEN '3.0 - 3.5'
        WHEN rating BETWEEN 3.6 AND 4.0 THEN '3.6 - 4.0'
        WHEN rating BETWEEN 4.1 AND 4.5 THEN '4.1 - 4.5'
        WHEN rating BETWEEN 4.6 AND 5.0 THEN '4.6 - 5.0'
        ELSE 'Other'
    END AS rating_range,
    SUM(total_amount) AS total_revenue
FROM final_food_delivery_dataset
GROUP BY rating_range
ORDER BY total_revenue DESC
LIMIT 1;

-- 5. Among Gold members, which city has the highest average order value?
SELECT 
    city
, 
    AVG
(total_amount) AS average_order_value
FROM final_food_delivery_dataset
WHERE membership = 'Gold'
GROUP BY city
ORDER BY average_order_value DESC
LIMIT 1;

-- 6. Which cuisine has the lowest number of distinct restaurants but still contributes significant revenue?
SELECT
    cuisine,
    COUNT(DISTINCT restaurant_id) AS distinct_restaurant_count
FROM final_food_delivery_dataset
GROUP BY cuisine
ORDER BY distinct_restaurant_count ASC
LIMIT 1;

-- 7. What percentage of total orders were placed by Gold members?
SELECT 
    ROUND
(
        (SUM
(CASE WHEN membership = 'Gold' THEN 1.0 ELSE 0.0
END) / COUNT
(*)) * 100
    ) AS gold_order_percentage
FROM final_food_delivery_dataset;

-- 8. Which restaurant has the highest average order value but less than 20 total orders?
SELECT
    restaurant_name_txn,
    AVG(total_amount) AS average_order_value,
    COUNT(*) AS total_orders
FROM final_food_delivery_dataset
GROUP BY restaurant_name_txn
HAVING total_orders < 20
ORDER BY average_order_value DESC
LIMIT 1;

-- 9. Which combination (Membership + Cuisine) contributes the highest revenue?
SELECT 
    membership
, 
    cuisine, 
    SUM
(total_amount) AS total_revenue
FROM final_food_delivery_dataset
GROUP BY membership, cuisine
ORDER BY total_revenue DESC
LIMIT 1;

-- 10. During which quarter of the year is the total revenue highest?
SELECT
    CASE 
        WHEN CAST(STRFTIME('%m', order_date) AS INT) BETWEEN 1 AND 3 THEN 'Q1 (Jan-Mar)'
        WHEN CAST(STRFTIME('%m', order_date) AS INT) BETWEEN 4 AND 6 THEN 'Q2 (Apr-Jun)'
        WHEN CAST(STRFTIME('%m', order_date) AS INT) BETWEEN 7 AND 9 THEN 'Q3 (Jul-Sep)'
        WHEN CAST(STRFTIME('%m', order_date) AS INT) BETWEEN 10 AND 12 THEN 'Q4 (Oct-Dec)'
    END AS quarter,
    SUM(total_amount) AS total_revenue
FROM final_food_delivery_dataset
GROUP BY quarter
ORDER BY total_revenue DESC
LIMIT 1;

-- 11. How many total orders were placed by users with Gold membership?
SELECT COUNT
(*) AS total_gold_orders 
FROM final_food_delivery_dataset 
WHERE membership = 'Gold';

-- 12. What is the total revenue generated from orders placed in Hyderabad city?
SELECT ROUND(SUM(total_amount)) AS hyderabad_revenue
FROM final_food_delivery_dataset
WHERE city = 'Hyderabad';

-- 13. How many distinct users placed at least one order?
SELECT COUNT(DISTINCT user_id) AS distinct_users
FROM final_food_delivery_dataset;

-- 14. What is the average order value (rounded to 2 decimals) for Gold members?
SELECT ROUND(AVG(total_amount), 2) AS gold_aov
FROM final_food_delivery_dataset
WHERE membership = 'Gold';

-- 15. How many orders were placed for restaurants with rating >= 4.5?
SELECT COUNT(*) AS high_rated_orders
FROM final_food_delivery_dataset
WHERE rating >= 4.5;

-- 16. How many orders were placed in the top revenue city among Gold members only?

SELECT COUNT(*) AS orders_in_top_gold_city
FROM final_food_delivery_dataset
WHERE city = (
    SELECT city
FROM final_food_delivery_dataset
WHERE membership = 'Gold'
GROUP BY city
ORDER BY SUM(total_amount) DESC 
    LIMIT 1
) AND membership
= 'Gold';
