USE sakila;

Select min(length) as min_duration, max(length) as max_duration
From film;

Select 
    FLOOR(AVG(length) / 60) AS hours,
    ROUND(AVG(length) % 60) AS minutes
From film;

Select DATEDIFF( max(rental_date) ,min(rental_date)) AS days_operating
From rental;

Select *,
	date_format(rental_date,'%M') as month,
	date_format(rental_date,'%W') as weekday
From rental
Limit 20;     
    
Select title, 
		IFNULL(rental_duration, 'Not Available') as rental_duration
From film
Order by title ASC;

Select count(*) from film;

Select rating, count(*) as film_ratings
From film
Group by rating;

Select rating, count(*) as film_ratings
From film
Group by rating
Order by film_ratings DESC;

Select rating, round(AVG(length), 2) as popular_movie_lengths
From film
Group by rating
Order by popular_movie_lengths DESC;

Select rating, round(AVG(length), 2) as popular_movie_lengths
From film
Group by rating
Having popular_movie_lengths > 120
Order by popular_movie_lengths DESC;




