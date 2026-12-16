USE sakila;

SELECT MIN(length) min_duration, MAX(length) max_duration FROM film;

SELECT 
FLOOR(AVG(length)/60) hours,
ROUND((AVG(length)/60 - FLOOR(AVG(length)/60)) * 60) minutes
FROM film;

SELECT DATEDIFF(MAX(rental_date), MIN(rental_date)) FROM rental;

SELECT *,
DATE_FORMAT(rental_date, "%M") rental_month,
DATE_FORMAT(rental_date, "%W") rental_weekday
FROM rental
LIMIT 20;

SELECT 
title, 
IFNULL(rental_duration, "Not Available") 
FROM film
ORDER BY title;

SELECT COUNT(*) FROM film;

SELECT rating, COUNT(*) 
FROM film
GROUP BY rating;

SELECT rating, COUNT(*) 
FROM film
GROUP BY rating
ORDER BY COUNT(*) DESC;

SELECT rating, ROUND(AVG(length),2)
FROM film
GROUP BY rating
ORDER BY AVG(length) DESC;

SELECT rating, ROUND(AVG(length),2)
FROM film
GROUP BY rating
HAVING ROUND(AVG(length),2) > 120;


