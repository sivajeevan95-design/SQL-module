/* # JOINS - Exercises */

/* JOINS with Tables: 'flights' and 'airports'  */

/* Q1. What was the longest flight? (not using JOIN yet) 
 * Hint: NULL values are the first in a descending ORDER BY. You might need a filter for that.
 */
SELECT * FROM flights;
SELECT * FROM airports;

SELECT flight_number, tail_number, distance
FROM flights
ORDER BY distance DESC; 

SELECT flight_number, tail_number, air_time
FROM flights
WHERE air_time IS NOT null
ORDER BY air_time DESC;


/* Q2. From which airport the longest flight? (now with JOIN)
 * Hint: NULL values are the first in a descending ORDER BY. You might need a filter for that.
 */

SELECT airports.faa, tail_number, origin, air_time
FROM flights
JOIN airports
ON flights.origin = airports.faa
WHERE air_time IS NOT null
ORDER BY air_time DESC;

SELECT a.name AS origin_airport,
       f.distance,
       f.flight_number,
       f.tail_number
FROM flights AS f
JOIN airports AS a
  		ON f.origin = a.faa
WHERE f.distance IS NOT NULL
ORDER BY f.distance DESC
;

/* Q3. The table 'flights' is about domestic flights in US. 
 * 		Let's double-check! 
 * 		Find unique country names for all departures.
 */
SELECT *
FROM flights
ORDER BY flight_date asc

SELECT * 
FROM airports;

SELECT DISTINCT airports.country, faa, origin 
FROM flights
JOIN airports
ON flights.origin = airports.faa
WHERE country ='United States'
ORDER BY country;

SELECT DISTINCT airports.country, faa, origin, dest
FROM flights 
JOIN airports
ON flights.origin = airports.faa
GROUP BY airports.country
ORDER BY country desc;

SELECT 
    airports.country, 
    COUNT(*) AS total_flights
FROM flights
JOIN airports
    ON flights.origin = airports.faa
GROUP BY airports.country
ORDER BY airports.country DESC;
/* Q4. How many departures per 'country' happened on the first day of our data? (Bonus: on the first month)
 * 
 * 		Hints: 
 * 			- some listed flights were cancelled, let's filter them out
 * 			- 'timestamp' and 'date' types can be compared to (filtered on) strings representing a date, for example to '2020-12-31'
 * 			- to find the first date you can check the MIN(flight_date)
 */ 
  
SELECT airports.country, count (*) AS number_for_dept
FROM flights
JOIN airports
ON flights.origin=airports.faa
WHERE cancelled=0 AND flight_date= (SELECT min(flight_date) FROM flights)
GROUP BY country
ORDER BY number_for_dept ASC;

/* Q5. Which airport and in which city had the most departures during the first month?
 * 
 * 		Hints: 
 			- filter out cancelled flights
			- filter for flight_date BETWEEN 'start-date' AND 'end-date'
			- use LIMIT to focus on the highest departures, but also check whether only one airport has the most
 */

SELECT airports.name, airports.city, count(*)AS c --count(flights.dep_time) AS coun
FROM flights
JOIN  airports
ON flights.origin = airports.faa
WHERE cancelled = 0 AND flight_date BETWEEN '2024-01-01' AND '2024-01-31'
GROUP BY  airports.name, airports.city
ORDER BY c desc



/* Q6. To which city/cities does the airport with the second most arrivals over all time belong?
 * 
 * 		Hint: 
 			- similar to the LIMIT clause limiting a number of rows the clause OFFSET skips a number of rows
 */
SELECT airports.city, airports.name, flights.dest, count(*) AS second_most_arrivals
FROM flights
JOIN airports
ON flights.origin = airports.faa
WHERE cancelled = 0
GROUP BY airports.city, airports.name, flights.dest 
ORDER BY second_most_arrivals DESC
OFFSET 1;

/* Q7. Filter the data to one date and count all rows for that day so that your result set has two columns: flight_date, total_flights.  
 * 		Repeat this step, but this time only include data from another date.
 * 		Combine the two result sets using UNION.
 */

SELECT count(*) AS total_flights, flight_date
FROM flights
WHERE flight_date = '2024-02-10'
GROUP BY flight_date
UNION 
SELECT count(*) AS total_flights, flight_date
FROM flights
WHERE flight_date = '2024-01-23'
GROUP BY flight_date
ORDER BY flight_date, total_flights;

--> UNION combines the distinct results of two or more SELECT statements


/* Q8. The last query can be optimized, right?
 * 		Rewrite the query above so that you get the same output, but this time you are not allowed to use UNION.
 * 
 * 		Hint: we can use a filter to get only the data for those 2 days. 
 */
  
SELECT count(*) AS total_flights, flight_date
FROM flights
WHERE flight_date = '2024-02-10'
GROUP BY flight_date

SELECT count(*) AS total_flights, flight_date
FROM flights
WHERE flight_date = '2024-01-23' Or flight_date = '2024-02-10'
GROUP BY flight_date
ORDER BY flight_date, total_flights;

SELECT 
		COUNT(*) AS total_flights,
		TO_char(flight_date, 'YYYY-MM') AS MONTH
FROM flights
WHERE flight_date between '2024-01-01' AND '2024-03-31'
GROUP BY flight_date
ORDER BY month;

/* Q9. Show flights with a departure delay of more than 30 minutes over all time?
 *      How big was the delay?
 * 	    What was the plane's tail number?
 * 	    On which date and in which city did the plane depart?   
 * 	    Answer all questions with a single query.
 */

SELECT flights.dep_delay, flights.tail_number, airports.city
FROM flights
JOIN airports
ON flights.origin = airports.faa
WHERE cancelled = 0 AND dep_delay > 30
GROUP BY airports.city, flights.dep_delay, flights.tail_number, flights.flight_date
ORDER BY flights.dep_delay

SELECT flights.dep_delay, flights.tail_number, airports.city
FROM flights
JOIN airports
ON flights.origin = airports.faa
WHERE cancelled = 0 AND dep_delay > 30
GROUP BY airports.city, flights.dep_delay, flights.tail_number, flights.flight_date
ORDER BY flights.dep_delay

/* Q10. Per airport, over all time, show
 *		- the city and the airport name
 * 		- how many flights had a departure delay of more than 30 minutes?
 *      - what was the average arrival delay for these flights?
 * 		- how many unique airplanes were involved?
 */
 */

SELECT airports.name,airports.city, 
       avg(flights.arr_delay) AS avg_arr_delay,
       count(DISTINCT flights.tail_number) AS unique_airplanes,
       count(*) AS flights_with_delay_over_30min
FROM flights
JOIN airports 
ON flights.origin = airports.faa
WHERE dep_delay > 30
GROUP BY airports.name, airports.city 
ORDER BY flights_with_delay_over_30min desc;

SELECT airports.name,airports.city, 
       avg(flights.dep_delay) AS avg_dep_delay
FROM flights
JOIN airports 
ON flights.origin = airports.faa
GROUP BY airports.name, airports.city 
ORDER BY avg_dep_delay  desc;

/* Q11. Find city names with :
 * 		- the most daily total departures
 * 		- the most daily unique planes departed
 * 		- the most daily unique airlines
 *
 * Use VIEWs to create the final join query:
 * 		1. VIEW calculating counts (departures, tails, airlines) per flight date and city. (Hint: filter out cancelled flights)
 * 		2. VIEW (querying from the 1st view) finding the max daily values over all for counts of departures, tails and airlines
 * 		3. In the final query join the 1st view to the 2nd on the max values 
 *    		Hint #1: the ON takes OR keywords
 *    		Hint #2: to tackle the case that the same airport has highscores on multiple days add a group by city and aggregate the metrics.
 * 
 * OPTIONAL: to count the number of the airports in a city STRING_AGG(DISTINCT origin, ', ')
 */

SELECT *
FROM airports;
