-- SQL Built-in Functions
SELECT
    MIN(length) AS min_duration,
    MAX(length) AS max_duration
FROM film;
-- average movie duration in hours and minutes calculations 
SELECT
    FLOOR(AVG(length) / 60) AS hours,
    ROUND(AVG(length) % 60) AS minutes
FROM film;
-- the number of days the company has operated calculation
SELECT
    DATEDIFF(
        MAX(rental_date),
        MIN(rental_date)
    ) AS operating_days
FROM rental;
-- rental information with month and weekday calculations 
SELECT
    rental_id,
    rental_date,
    MONTHNAME(rental_date) AS rental_month,
    DAYNAME(rental_date) AS rental_weekday
FROM rental
LIMIT 20;
-- Bonus: Identify weekends and workdays
SELECT
    rental_id,
    rental_date,
    CASE
        WHEN DAYOFWEEK(rental_date) IN (1, 7)
        THEN 'weekend'
        ELSE 'workday'
    END AS DAY_TYPE
FROM rental;
-- Retrieve film titles and rental duration, handling NULL values
SELECT
    title,
    IFNULL(rental_duration, 'Not Available') AS rental_duration
FROM film
ORDER BY title ASC;
-- Bonus: Concatenate customer names and extract email characters
SELECT
    CONCAT(first_name, ' ', last_name) AS customer_name,
    SUBSTRING(email, 1, 3) AS email_first_three
FROM customer
ORDER BY last_name ASC;
-- Challenge 2: SQL Aggregation and Grouping
-- the total number of films determination
SELECT
    COUNT(*) AS total_films
FROM film;
-- Count the number of films for each rating
SELECT
    rating,
    COUNT(*) AS total_films
FROM film
GROUP BY rating;
-- Count films for each rating in descending order
SELECT
    rating,
    COUNT(*) AS total_films
FROM film
GROUP BY rating
ORDER BY total_films DESC;
-- Calculate mean film duration for each rating
SELECT
    rating,
    ROUND(AVG(length), 2) AS mean_duration
FROM film
GROUP BY rating
ORDER BY mean_duration DESC;
-- Identify ratings with an average duration exceeding two hours
SELECT
    rating,
    ROUND(AVG(length), 2) AS mean_duration
FROM film
GROUP BY rating
HAVING AVG(length) > 120
ORDER BY mean_duration DESC;
-- Bonus: Find actor last names that are not repeated
SELECT
    last_name,
    COUNT(*) AS name_count
FROM actor
GROUP BY last_name
HAVING COUNT(*) = 1
ORDER BY last_name ASC;


