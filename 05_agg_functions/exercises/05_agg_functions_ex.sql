-- Functions for Aggregation Data in SQL

/* Q1.1 What is the total number of rows in the flights table?
 * 		Please provide the query and answer below.
 */ -- the total number of rows are 1658259
SELECT Count(*)
FROM flights;

SELECT * 
FROM flights;

/* Q1.2 What is the total number of unique airlines in the flights table?
 * 		Please provide the query and answer below.
 */ -- There are just 15 unique airlines 
SELECT Count(DISTINCT airline)
FROM flights;

/* Q3. How many airports does Germany have?
 *     Please provide the query and answer below.
 */
SELECT *
FROM airports;

SELECT COUNT(*)
FROM airports
where country='Germany';
/* Q4. How many flights had a departure delay smaller or equal to 0?
 *     Please provide the query and answer below.
 */
SELECT Count(dep_delay) AS dep_delay
FROM flights
WHERE dep_delay <= 0;

SELECT * 
FROM flights;
/* Q5. What's the first day and what's the last day of flight_dates in the flights table?
 *     Please provide the query and answer below.
 */
SELECT MAX(flight_date)
FROM flights;

SELECT Min(flight_date)
FROM flights;

/* Q6. What was the average departure delay of all flights on January 1, 2023.
 *     Please provide the query and answer below.
 */
SELECT avg(dep_delay)
FROM flights
WHERE flight_date = '2023-01-01';

-- wenn die doch 2024 meinen

SELECT avg(dep_delay)
FROM flights
WHERE flight_date = '2024-01-01';
/* Q7.1 How many flights have a missing value (NULL value) as their departure time?
 *      Please provide the query and answer below.
 */ SELECT Count(*)
 FROM flights
 WHERE dep_time is NULL ;
 
 
/* Q7.2 Out of all flights how many flights were cancelled? 
 *      Is this number equal to the number of flights that have a NULL value as their departure time above?
 *      Please provide the query and answer below.
 */ SELECT Count(*)
 FROM flights
 WHERE cancelled = 1 ;

SELECT sum(cancelled)
FROM flights;

/* Q7.3 The number of canceled_flights (Q7.2) is higher than the no_dep_time (Q7.1), 
 * 		which means there are flight records with departure time (flight started) but the flights were stil cancelled.
 * 		Show those canceled flight with departure time.
 */ SELECT
 dep_time,
 cancelled
 FROM flights
 WHERE cancelled = 1
 AND dep_time IS  NOT Null ;
    

/* Q8. What's the total number of flights on January 1, 2023 that have a departure time of NULL or were cancelled?
 *      Please provide the query and answer below.
 */
select *
from flights 
where flight_date = '2024-01-11' and (dep_time is NULL Or cancelled = 1); -- bei 2 conditions immer klammern nutzen

/* Q9. What's the number of airlines that had flights on January 1, 2023 that have a departure time of NULL or were cancelled?
 *      Please provide the query and answer below.
 */
select count(DISTINCT airline)
from flights 
where flight_date  = '2024-01-11' and (dep_time is NULL or cancelled = 1);

/* Q10. Which airport has the lowest altitude?
 *      Please provide the query and answer below.
 */  SELECT *
 FROM airports
 WHERE alt =(SELECT min(alt)FROM airports)  ; 





