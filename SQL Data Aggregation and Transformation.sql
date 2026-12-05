USE SAKILA;

-- 1.1 shortest and longest movie durations
SELECT MAX(length) AS max_duration, MIN(length) AS min_duration
FROM film;

-- 1.2  Express the average movie duration in hours and minutes.Don't use decimals
SELECT FLOOR(AVG(length) / 60) AS avg_hours,
ROUND(AVG(length) % 60) AS avg_minutes
FROM FILM;

-- 2. You need to gain insights related to rental dates: 


-- 2.1 Calculate the total number of operational days for the company
SELECT DATEDIFF(max(rental_date), MIN(rental_date)) AS operating_days FROM rental;

-- 2.2 Retrieve rental information and add two additional columns to show the month and weekday of the rental. 
SELECT rental_id, rental_date, inventory_id, MONTHNAME(rental_date) AS rental_month,
DAYNAME(rental_date) AS rental_weekday
FROM rental
LIMIT 20;

-- 2.3 BONUS: Segment operations by day types ('weekend' or 'workday')
SELECT     
    rental_id,     
    rental_date,     
    DAYNAME(rental_date) AS rental_weekday,     
    CASE          
        WHEN DAYOFWEEK(rental_date) IN (1, 7) THEN 'weekend'         
        ELSE 'workday'     
    END AS DAY_TYPE 
FROM rental;

-- 3. Retrieve film titles and handle potential NULL structural properties 
SELECT 
    title,
    IFNULL(rental_duration, 'Not Available') AS rental_duration
FROM film
ORDER BY title ASC;

-- 4. BONUS: Personalization matrix metrics for customer email target campaign
SELECT 
    CONCAT(first_name, ' ', last_name) AS customer_full_name,
    LOWER(SUBSTRING(email, 1, 3)) AS email_prefix
FROM customer
ORDER BY last_name ASC;

-- CHALLENGE 2
-- 1.1 The total number of films that have been released.
SELECT COUNT(film_id) AS total_films_released
FROM FILM;
-- 1.2 Total films count distributed per distinct rating structure
SELECT 
    rating,
    COUNT(film_id) AS number_of_films
FROM film
GROUP BY rating;

-- 1.3 Films counts grouped per rating tier ordered descending
SELECT rating, COUNT(film_id) AS number_of_films
FROM film
GROUP BY rating
ORDER BY number_of_films DESC;

-- 2.1 Mean duration computed per film tier grouped and ordered descending
SELECT 
    rating,
    ROUND(AVG(length), 2) AS mean_duration
FROM film
GROUP BY rating
ORDER BY mean_duration DESC;

-- 2.2 Isolate and identify specific ratings with mean durations over 2 hours (120 mins)
SELECT 
    rating,
    ROUND(AVG(length), 2) AS mean_duration
FROM film
GROUP BY rating
HAVING mean_duration > 120;

-- 3. BONUS: non-duplicated actor last names from registry
SELECT last_name
FROM actor
GROUP BY last_name
HAVING COUNT(last_name) = 1;





