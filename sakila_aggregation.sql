 SHOW TABLES;

SELECT
MAX(length) AS 'max_duration',
MIN(length) AS 'min_duration'
FROM film;

SELECT
    FLOOR(ROUND(AVG(length)) / 60) AS average_hours,
    MOD(ROUND(AVG(length)), 60) AS average_minutes
FROM film;

SELECT datediff(
MAX(rental_date),
MIN(rental_date)
) AS operating_days
FROM rental;

SELECT *,
    MONTHNAME(rental_date) AS rental_month,
    DAYNAME(rental_date) AS rental_weekday
FROM rental
LIMIT 20;

SELECT
    title,
    IFNULL(rental_duration, 'Not Available') AS rental_duration
FROM film
ORDER BY title ASC;

SELECT COUNT(*) AS total_films
FROM film;

SELECT
    rating,
    COUNT(*) AS number_of_films
FROM film
GROUP BY rating
ORDER BY number_of_films DESC;
 
 SELECT
    rating,
    ROUND(AVG(length), 2) AS average_duration
FROM film
GROUP BY rating
HAVING AVG(length) > 120
ORDER BY average_duration DESC;

 


 
