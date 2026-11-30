-- ## Challenge 1

-- 1. You need to use SQL built-in functions to gain insights relating to the duration of movies:
	-- - 1.1 Determine the **shortest and longest movie durations** and name the values as `min_duration` and `max_duration`.
    SELECT MIN(length) AS min_duration, MAX(length) AS max_duration
    FROM film;
	-- - 1.2. Express the **average movie duration in hours and minutes**. Don't use decimals.
    SELECT FLOOR(AVG(length)/60)AS hours, FLOOR(AVG(length)%60) AS minutes
    FROM film;

      -- - *Hint: Look for floor and round functions.*
-- 2. You need to gain insights related to rental dates:
	-- - 2.1 Calculate the **number of days that the company has been operating**.
    SELECT max(rental_date) AS last_day, min(rental_date) AS first_day,
    datediff(max(rental_date),min(rental_date)) AS operating_days
    FROM rental;
      -- - *Hint: To do this, use the `rental` table, and the `DATEDIFF()` function to subtract the earliest date in the `rental_date` column from the latest date.*
	-- - 2.2 Retrieve rental information and add two additional columns to show the **month and weekday of the rental**. Return 20 rows of results.
SELECT*, monthname(rental_date),elt(dayofweek(rental_date), 'monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday') as day_of_week
FROM rental
LIMIT 20;


	-- - 2.3 *Bonus: Retrieve rental information and add an additional column called `DAY_TYPE` with values **'weekend' or 'workday'**, depending on the day of the week.*
    SELECT*, If(dayofweek(rental_date)>5,'weekend','workday')AS day_type
FROM rental;
      -- - *Hint: use a conditional expression.*
-- 3. You need to ensure that customers can easily access information about the movie collection. To achieve this, retrieve the **film titles and their rental duration**. If any rental duration value is **NULL, replace** it with the string **'Not Available'**. Sort the results of the film title in ascending order.
   -- - *Please note that even if there are currently no null values in the rental duration column, the query should still be written to handle such cases in the future.*
   -- - *Hint: Look for the `IFNULL()` function.*
SELECT title, IFNULL(rental_duration,'Not Available') AS rental_duration_value
FROM film
ORDER BY title ASC ;
-- 4. *Bonus: The marketing team for the movie rental company now needs to create a personalized email campaign for customers. To achieve this, you need to retrieve the **concatenated first and last names of customers**, along with the **first 3 characters of their email** address, so that you can address them by their first name and use their email address to send personalized recommendations. The results should be ordered by last name in ascending order to make it easier to use the data.*
SELECT concat(first_name,' ',last_name) as names,substring(email,1,3) as personal
FROM customer
ORDER BY last_name;

## Challenge 2

-- 1. Next, you need to analyze the films in the collection to gain some more insights. Using the `film` table, determine:
	-- - 1.1 The **total number of films** that have been released.
    SELECT count(film_id)
    FROM film;
	-- - 1.2 The **number of films for each rating**.
    SELECT count(DISTINCT(rating)) AS NB_Rating
    FROM film;
	-- - 1.3 The **number of films for each rating, sorting** the results in descending order of the number of films.
    SELECT rating, count(film_id) as total
    FROM film
    GROUP BY rating
    ORDER BY total DESC;
	-- This will help you to better understand the popularity of different film ratings and adjust purchasing decisions accordingly.
-- 2. Using the `film` table, determine:
   -- - 2.1 The **mean film duration for each rating**, and sort the results in descending order of the mean duration. Round off the average lengths to two decimal places. This will help identify popular movie lengths for each category.
SELECT rating, ROUND(AVG(length),2) AS avg_length
FROM film
GROUP BY rating
ORDER BY avg_length DESC;

	-- - 2.2 Identify **which ratings have a mean duration of over two hours** in order to help select films for customers who prefer longer movies.
SELECT rating, ROUND(AVG(length),2) AS avg_length, FLOOR(AVG(length)/60) AS h_duration
FROM film
GROUP BY rating
HAVING AVG(length)>120
ORDER BY avg_length DESC;
-- 3. *Bonus: determine which last names are not repeated in the table `actor`.*
SELECT distinct(last_name) AS nb_last_name, count(last_name) AS counter
FROM actor
GROUP BY nb_last_name
HAVING counter =1
ORDER BY nb_last_name;