create database zomato_db;
use zomato_db;

SHOW TABLES;

SELECT COUNT(*) FROM restaurants;

SELECT * FROM restaurants LIMIT 10;

-- Count restaurants city-wise
SELECT City,
COUNT(*) AS Total_Restaurants
FROM restaurants
GROUP BY City
ORDER BY Total_Restaurants DESC;

-- Find the highest-rated restaurants
SELECT `Restaurant Name`,
City, `Aggregate rating`
FROM restaurants
WHERE `Aggregate rating` = (
    SELECT MAX(`Aggregate rating`)
    FROM restaurants);
    
-- Calculate average restaurant ratings
SELECT ROUND(AVG(`Aggregate rating`), 2) AS Average_Rating
FROM restaurants
WHERE `Aggregate rating` > 0;

-- Count restaurants by cuisine
SELECT TRIM(cuisine) AS Cuisine,
COUNT(*) AS Total_Restaurants
FROM restaurants,
JSON_TABLE(
    CONCAT(
        '["',
        REPLACE(
            REPLACE(`Cuisines`, '"', '\\"'),', ','","'),'"]'),
    '$[*]' COLUMNS (cuisine VARCHAR(255) PATH '$')) AS cuisine_list
WHERE `Cuisines` IS NOT NULL
GROUP BY TRIM(cuisine)
ORDER BY Total_Restaurants DESC;

-- Find restaurants offering online delivery
SELECT `Restaurant Name`,
City, `Aggregate rating`, `Has Online delivery`
FROM restaurants
WHERE `Has Online delivery` = 'Yes';

-- Calculate average cost for two by city
SELECT City, Currency,
ROUND(AVG(`Average Cost for two`), 2) AS Average_Cost
FROM restaurants
GROUP BY City, Currency
ORDER BY Average_Cost DESC;

-- Rank restaurants by customer votes
SELECT `Restaurant Name`, City,Votes,
RANK() OVER (ORDER BY Votes DESC) AS Restaurant_Rank
FROM restaurants
ORDER BY Votes DESC
LIMIT 20;

-- Find restaurants with ratings above 4.5
SELECT `Restaurant Name`, City,
`Cuisines`, `Aggregate rating`
FROM restaurants
WHERE `Aggregate rating` > 4.5
ORDER BY `Aggregate rating` DESC;

-- Count restaurants by price range
SELECT `Price range`,
COUNT(*) AS Total_Restaurants
FROM restaurants
GROUP BY `Price range`
ORDER BY `Price range`;

-- Identify the most popular cuisine
SELECT TRIM(cuisine) AS Most_Popular_Cuisine,
COUNT(*) AS Total_Restaurants
FROM restaurants,
JSON_TABLE(
CONCAT('["',REPLACE(
REPLACE(`Cuisines`, '"', '\\"'),', ','","'),'"]'),
'$[*]' COLUMNS (cuisine VARCHAR(255) PATH '$')) AS cuisine_list
WHERE `Cuisines` IS NOT NULL
GROUP BY TRIM(cuisine)
ORDER BY Total_Restaurants DESC
LIMIT 1;