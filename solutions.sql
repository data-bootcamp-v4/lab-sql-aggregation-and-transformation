USE sakila;

-- Challenge 1 
-- Exercise 1.1
SELECT
    MAX(length) AS max_duration,
    MIN(length) AS min_duration
FROM film;

-- Exercise 1.2
SELECT
    FLOOR(AVG(length) / 60) AS hours,
    ROUND(AVG(length) % 60, 0) AS minutes
FROM film;

-- Exercise 2.1
SELECT
    DATEDIFF(MAX(rental_date), MIN(rental_date)) AS operating_days
FROM rental;

-- Exercise 2.2
SELECT *,
    MONTHNAME(rental_date) AS rental_month,
    DAYNAME(rental_date) AS rental_weekday
FROM rental
LIMIT 20;

-- Exercise 3
SELECT
    title,
    IFNULL(CAST(rental_duration AS CHAR), 'Not Available') AS rental_duration
FROM film
ORDER BY title ASC;

-- Challenge 2 
-- Exercise 1.1
SELECT COUNT(*) AS total_films
FROM film;

-- Exercise 1.2
SELECT
    rating,
    COUNT(*) AS total_films
FROM film
GROUP BY rating;

-- Exercise 1.3
SELECT
    rating,
    COUNT(*) AS total_films
FROM film
GROUP BY rating
ORDER BY total_films DESC;

-- Exercise 2.1
SELECT
    rating,
    ROUND(AVG(length), 2) AS average_duration
FROM film
GROUP BY rating
ORDER BY average_duration DESC;

-- Exercise 2.2
SELECT
    rating,
    ROUND(AVG(length), 2) AS average_duration
FROM film
GROUP BY rating
HAVING AVG(length) > 120;

