USE sakila;


-- CHALLENGE 1
-- 1.
-- 1.1.
SELECT MAX(length) AS max_duration, MIN(length) AS min_duration
FROM film;

-- 1.2.

SELECT FLOOR(AVG(length)/60) AS Hours, FLOOR(AVG(length)%60) AS Minutes
FROM film;

-- 2.
-- 2.1.
SELECT DATEDIFF(MAX(rental_date),MIN(rental_date)) AS "Operating Total Days"
FROM rental;

-- 2.2.
SELECT rental_id, rental_date, MONTHNAME(rental_date) AS "Month", DAYNAME(rental_date) AS "Weekday"
FROm rental
LIMIT 20;

-- 3.
SELECT title, IFNULL(rental_duration,"Not Available") AS rental_duration
FROM film
ORDER BY title;



-- CHALLENGE 2

-- 1.
-- 1.1
SELECT COUNT(release_year) AS "Total Releases"
FROM film;

-- 1.2
SELECT rating, COUNT(*) AS total_films
FROM film
GROUP BY rating;

-- 1.3
SELECT rating, COUNT(*) AS total_films
FROM film
GROUP BY rating
ORDER BY total_films DESC;

-- 2.
-- 2.1.
SELECT rating, ROUND(AVG(length),2) AS mean_films
FROM film
GROUP BY rating
ORDER BY mean_films DESC;

-- 2.2.
SELECT rating, ROUND(AVG(length),2) AS mean_films
FROM film
GROUP BY rating
HAVING mean_films > 120
ORDER BY mean_films DESC;