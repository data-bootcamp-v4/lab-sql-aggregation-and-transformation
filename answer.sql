USE sakila;
SELECT MAX(length) AS max_duration , MIN(length) AS min_duration FROM film;
SELECT FLOOR(AVG(length)/60) AS hours, ROUND(AVG(length)%60) AS minutes FROM film;
SELECT DATEDIFF(MAX(rental_date),MIN(rental_date)) FROM rental;
SELECT *,DATE_FORMAT(rental_date, '%M ') AS month ,DATE_FORMAT(rental_date, '%W') AS day
FROM rental limit 20;
SELECT title, IFNULL(rental_duration,'Not Available') AS rental_duration FROM film ORDER BY title;
SELECT count(*)FROM film;
SELECT rating,count(*) FROM film GROUP BY rating;
SELECT rating,count(*) FROM film GROUP BY rating ORDER BY COUNT(*)  DESC;
SELECT rating ,ROUND(AVG(length),2)AS duration FROM film GROUP BY rating ORDER BY duration DESC ;
SELECT rating ,ROUND(AVG(length),2)AS duration FROM film GROUP BY rating HAVING duration > 120 ORDER BY duration DESC;
SELECT last_name , COUNT(*) FROM actor GROUP BY last_name HAVING COUNT(*) =1 ;