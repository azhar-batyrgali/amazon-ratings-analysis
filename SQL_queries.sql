1. Average Rating by Category
SELECT main_category,
       ROUND(AVG(rating), 2) AS avg_rating
FROM amazon
GROUP BY main_category
ORDER BY avg_rating DESC;

2. Total Review Volume by Category
SELECT main_category,
       SUM(rating_count) AS total_reviews
FROM amazon
GROUP BY main_category
ORDER BY total_reviews DESC;

2. Discount vs Rating
SELECT
    CASE
        WHEN discount_percentage <= 0.2 THEN '0-20%'
        WHEN discount_percentage <= 0.4 THEN '20-40%'
        WHEN discount_percentage <= 0.6 THEN '40-60%'
        WHEN discount_percentage <= 0.8 THEN '60-80%'
        ELSE '80%+'
    END AS discount_group,
    ROUND(AVG(rating), 2) AS avg_rating
FROM amazon
GROUP BY discount_group
ORDER BY discount_group;

3. Rating Band vs Engagement
SELECT
    CASE
        WHEN rating >= 4 THEN 'High (4-5)'
        ELSE 'Low (1-2.9)'
    END AS rating_band,
    ROUND(AVG(rating_count_cleaned), 0) AS avg_review_count
FROM amazon
GROUP BY rating_band;

4. Top 10 Most Reviwed Products
SELECT DISTINCT product_id, main_category, rating, rating_count
FROM amazon
ORDER BY rating_count DESC
LIMIT 10;