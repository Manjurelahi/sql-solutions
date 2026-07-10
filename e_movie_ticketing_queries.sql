/*
An online movie ticket booking system facilitates the purchasing of movie tickets to its customers. 
E-ticketing systems allow customers to browse through movies currently playing and book seats, anywhere and anytime.
 
Our ticket booking service should meet the following requirements:
 
- It should be able to list the cities where affiliate cinemas are located.
- Each cinema can have multiple halls and each hall can run one movie show at a time.
- Each Movie will have multiple shows.
- Once the customer selects a movie, the service should display the cinemas running that movie and its available shows.
*/

SELECT movie.movie_name, cinema.name, cinema.city, TO_CHAR(movie.show_time, 'HH12:MI AM') as movie_time
FROM cinema
INNER JOIN shows
ON cinema.id = shows.cinema_id
INNER JOIN movie
ON shows.id = movie.show_id
WHERE movie.movie_name = 'Bahubali'
ORDER BY cinema.name ASC, cinema.city ASC, movie.show_time DESC;