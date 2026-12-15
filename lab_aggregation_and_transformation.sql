USE sakila;

## Challenge 1

# 1.1 Determinning the shortest and longest movie durations and name
SELECT max(length) AS max_duration,min(length) AS min_duration FROM film;




# 1.2. Average movie duration in hours and minutes
SELECT CONCAT(FLOOR(avg(length)/60),"hr ",ROUND(avg(length)%60),"min") from film;




# 2.1 Calculating the number of days that the company has been operating
SELECT DATEDIFF(MAX(rental_date),MIN(rental_date)) AS days_operating from rental;




# 2.2 Retrieving rental information and add two additional columns to show the month and weekday of the rental. Returning 20 rows of results
SELECT *,DATE_FORMAT(rental_date,"%M") AS rental_month,DATE_FORMAT(rental_date,"%W") AS rental_day from rental limit 20;




# 3 Retrieve the film titles and their rental duration. If any rental duration value is NULL, replace it with the string 'Not Available'. Sort the results of the film title in ascending order.
SELECT title, IFNULL(rental_duration, 'Not Available') AS rental_duration FROM film ORDER BY title ASC;
SELECT title, rental_duration FROM film WHERE rental_duration is null ORDER BY title ASC;













## Challenge 2


# 1.1 The total number of films that have been released.
SELECT count(*) AS total_nr_of_released_films FROM film;




# 1.2 The number of films for each rating.
SELECT rating,count(*) as nr_of_movies FROM film GROUP BY rating;




# 1.3 The number of films for each rating, sorting the results in descending order of the number of films
SELECT rating,count(*) as nr_of_movies FROM film GROUP BY rating ORDER BY count(*) DESC;





# 2.1 The mean film duration for each rating, and sort the results in descending order of the mean duration
SELECT rating,ROUND(avg(length),2) as mean_duration FROM film GROUP BY rating ORDER BY avg(length) DESC;




# 2.2 Identify which ratings have a mean duration of over two hours
SELECT rating,avg(length) as mean_duration FROM film GROUP BY rating HAVING avg(length)>120 ORDER BY avg(length) DESC;





































