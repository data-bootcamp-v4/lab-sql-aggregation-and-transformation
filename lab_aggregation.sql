-- =====================================================
-- LAB | SQL Data Aggregation and Transformation (Sakila)
-- Author: Ali Gasanov
-- =====================================================

USE sakila;

-- =====================================================
-- CHALLENGE 1
-- =====================================================

-- 1.1 Shortest and longest movie durations
SELECT
    MAX(length) AS max_duration,
    MIN(length) AS min_duration
FROM film;

SELECT AVG(length) FROM film;

-- 1.2 Average movie duration in hours and minutes (no decimals)
SELECT
    FLOOR(AVG(length) / 60) AS avg_hours,
    ROUND(AVG(length) % 60) AS avg_minutes
FROM film;

SELECT
    CONCAT(
        FLOOR(AVG(length) / 60), ' hours ',
        ROUND(AVG(length) % 60), ' minutes'
    ) AS avg_duration
FROM film;

SELECT MIN(rental_date), MAX(rental_date) FROM rental;

-- 2.1 Number of days the company has been operating
SELECT
    DATEDIFF(MAX(rental_date), MIN(rental_date)) AS days_operating
FROM rental;

-- 2.2 Rental information with the month and weekday of the rental (20 rows)
SELECT
    *,
    MONTHNAME(rental_date) AS rental_month,
    DAYNAME(rental_date) AS rental_weekday
FROM rental
LIMIT 20;

-- 2.3 BONUS: Rental information with a DAY_TYPE column (weekend / workday)
SELECT
    *,
    CASE
        WHEN DAYNAME(rental_date) IN ('Saturday', 'Sunday') THEN 'weekend'
        ELSE 'workday'
    END AS DAY_TYPE
FROM rental
LIMIT 20;

SELECT rental_date, DAYNAME(rental_date) AS weekday,
    CASE
        WHEN DAYNAME(rental_date) IN ('Saturday', 'Sunday') THEN 'weekend'
        ELSE 'workday'
    END AS DAY_TYPE
FROM rental
WHERE DAYNAME(rental_date) IN ('Saturday', 'Sunday')
LIMIT 5;

-- 3. Film titles and rental duration ('Not Available' if NULL), sorted by title
SELECT
    title,
    IFNULL(rental_duration, 'Not Available') AS rental_duration
FROM film
ORDER BY title ASC;

-- BONUS: Personalized email campaign
-- Full name and the first 3 characters of the email, ordered by last name
SELECT
    CONCAT(first_name, ' ', last_name) AS full_name,
    SUBSTRING(email, 1, 3) AS email_prefix
FROM customer
ORDER BY last_name ASC;

-- =====================================================
-- CHALLENGE 2
-- =====================================================

-- 1.1 Total number of films that have been released
SELECT COUNT(*) AS total_films
FROM film;

-- 1.2 Number of films for each rating
SELECT
    rating,
    COUNT(*) AS number_of_films
FROM film
GROUP BY rating;


-- 1.3 Number of films for each rating, sorted in descending order
SELECT
    rating,
    COUNT(*) AS number_of_films
FROM film
GROUP BY rating
ORDER BY number_of_films DESC;

-- 2.1 Mean film duration for each rating (2 decimals), sorted in descending order
SELECT
    rating,
    ROUND(AVG(length), 2) AS mean_duration
FROM film
GROUP BY rating
ORDER BY mean_duration DESC;

-- 2.2 Ratings with a mean duration of over two hours (120 minutes)
SELECT
    rating,
    ROUND(AVG(length), 2) AS mean_duration
FROM film
GROUP BY rating
HAVING AVG(length) > 120
ORDER BY mean_duration DESC;

SELECT last_name, COUNT(*) AS times_used
FROM actor
GROUP BY last_name
ORDER BY times_used DESC;

-- BONUS: Last names that are not repeated in the actor table
SELECT last_name
FROM actor
GROUP BY last_name
HAVING COUNT(*) = 1
ORDER BY last_name;