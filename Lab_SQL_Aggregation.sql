USE sakila;

#1.1 Determine the shortest and longest movie durations and name the values as max_duration and min_duration.

SELECT * FROM film;
SELECT  
	MAX(length) as max_duration,
    MIN(length) as min_duration
    FROM film;

#1.2 Express the average movie duration in hours and minutes. Don't use decimals

SELECT
	floor(AVG(length)/60) AS hours,
    mod(round(avg(length)), 60) AS minutes
    FROM film;
    
#2.1 Calculate the number of days that the company has been operating
SELECT * FROM rental;
SELECT
	datediff(MAX(rental_date), MIN(rental_date)) AS days_operating
    FROM rental;

#2.2 Retrieve rental information and add two additional columns to show the month and weekday of the rental. Return 20 rows of results.
SELECT * ,
	monthname(rental_date) rental_month,
    dayname(rental_date) rental_weekday
FROM rental
LIMIT 20;

#2.3 Retrieve rental information and add an additional column called DAY_TYPE with values 'weekend' or 'workday', depending on the day of the week.
SELECT *,
	CASE
		WHEN dayofweek(rental_date) IN (1,7) THEN "weekend"
        ELSE "workday"
	END AS day_type
FROM rental;

#3 Film titles and rental duration. Null-> not available
SELECT title,
	ifnull(rental_duration, "Not available") AS rental_duration
FROM film
ORDER BY title;

#4 
SELECT concat(first_name, " ", last_name) AS full_name,
	substring(email, 1, 3) AS email_prefix
FROM customer
ORDER BY last_name;

-- Challenge 2

#1.1 Total number of films
SELECT COUNT(*) AS total_films
FROM film;

#1.2 Number of films per rating
SELECT rating, COUNT(*) AS number_of_films
FROM film
GROUP BY rating;

#1.3 Same, sorted by number of films (descending)
SELECT rating, COUNT(*) AS number_of_films
FROM film
GROUP BY rating
ORDER BY number_of_films DESC;

#2.1 Mean duration per rating, rounded to 2 decimals, descending
SELECT rating, ROUND(AVG(length), 2) AS mean_duration
FROM film
GROUP BY rating
ORDER BY mean_duration DESC;

#2.2 Ratings with a mean duration over 2 hours (120 min)
SELECT rating, ROUND(AVG(length), 2) AS mean_duration
FROM film
GROUP BY rating
HAVING AVG(length) > 120
ORDER BY mean_duration DESC;

#3. Last names that are not repeated in actor
SELECT last_name
FROM actor
GROUP BY last_name
HAVING COUNT(*) = 1;