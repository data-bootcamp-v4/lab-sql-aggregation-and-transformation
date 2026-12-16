USE sakila;

SELECT * FROM film;

-- ==================== CHALLENGE 1 ====================
-- 1
#Shortest and longest movie durations
SELECT
    MAX(length) AS max_duration,
    MIN(length) AS min_duration
FROM film;

#Average movie duration expressed in hours and minutes (no decimals)
SELECT AVG (length)FROM film;

SELECT
    FLOOR(AVG(length) / 60)  AS avg_hours,
    ROUND(AVG(length) % 60)  AS avg_minutes
FROM film;
-- xHours and Ymin

-- 2
#Number of days the company has been operating
SELECT
    DATEDIFF(MAX(rental_date), MIN(rental_date)) AS days_operating
FROM rental;

#Rental information with month and weekday columns (20 rows)
SELECT *,
    MONTHNAME(rental_date) AS rental_month,
    DAYNAME(rental_date)   AS rental_weekday
FROM rental
LIMIT 20;

#Bonus: rental information with DAY_TYPE column (weekend or workday)
SELECT *,
    CASE
        WHEN DAYOFWEEK(rental_date) IN (1, 7) THEN 'weekend'
        ELSE 'workday'
    END AS DAY_TYPE
FROM rental;

-- 3
#Film titles and rental duration, replacing NULL with 'Not Available'
SELECT title, IFNULL(rental_duration, 'Not Available') AS rental_duration FROM film
ORDER BY title ASC;

-- 4
# Bonus: customers' full name and first 3 characters of email, ordered by last name
SELECT CONCAT(first_name, ' ', last_name) AS full_name,
    LEFT(email, 3) AS email_prefix
FROM customer
ORDER BY last_name ASC;

-- ==================== CHALLENGE 2 ====================
-- 1
#Total number of films released
SELECT COUNT(*) AS total_films FROM film;

#Number of films for each rating
SELECT rating, COUNT(*) AS number_of_films FROM film
GROUP BY rating;

#Number of films for each rating, sorted by number of films (descending)
SELECT rating, COUNT(*) AS number_of_films FROM film 
GROUP BY rating
ORDER BY number_of_films DESC;

-- 2
#Mean film duration for each rating, rounded to 2 decimals, sorted descending
SELECT rating, ROUND(AVG(length), 2) AS mean_duration FROM film
GROUP BY rating
ORDER BY mean_duration DESC;

#Ratings with a mean duration over two hours
SELECT rating, ROUND(AVG(length), 2) AS mean_duration FROM film
GROUP BY rating
HAVING AVG(length) > 120;

-- 3
#Bonus: last names that are not repeated in the actor table
SELECT last_name FROM actor
GROUP BY last_name
HAVING COUNT(*) = 1;