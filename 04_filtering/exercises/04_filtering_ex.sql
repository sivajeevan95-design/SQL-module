-- SQL - Filtering data with the WHERE clause

-- remark: we don't always specify if you have to select distinct values or all. decide what makes more sense :)

/* Q1. Return list of all airports in Canada.
 *     Please provide the query below.
 */
   SELECT country,
   city
   FROM airports
   WHERE country = 'Canada';

SELECT *
FROM airports;

/* Q2. Return list of all airports that are above 500 and below 1500 altitude.
 *     Please provide the query below.
 */

SELECT *
FROM airports
WHERE alt > 500 and alt < 1500
ORDER BY alt;

/* Q3. Return list of all flights that had a departure delay smaller or equal to 0.
 *     Please provide the query below.
 */

SELECT *
FROM flights
WHERE dep_delay <= 0
ORDER BY dep_delay;


/* Q4. Return list of all flights that have a missing value (NULL value) as their departure time.
 *      Please provide the query below.
 */

SELECT *
FROM flights
WHERE dep_time IS NULL;

/* Q5. Return list of all airports from BENELUX countries.
 *      Please provide the query below.
 */

SELECT * 
FROM airports;

  SELECT *
   FROM airports
   WHERE country = 'Belgium' AND country = 'Netherland';
  
  SELECT country,
	   name
FROM airports
WHERE country IN ('Belgium', 'Netherlands', 'Luxembourg');
   

/* Q6. Return list of all airports from BENELUX countries that are below 0 altitude.
 *      Please provide the query below.
 */
  SELECT country,
	   name
FROM airports
WHERE alt < 0 and country IN ('Belgium', 'Netherlands', 'Luxembourg');

 /*Q7. How can we quickly change the query from Q6. and see what other airports have altitude below 0?
 * 	  Hint: we need to revert something.
 * 		Please provide the query and answer below
 */
SELECT country,
	   name,
	   alt
FROM airports
WHERE alt < 0
ORDER BY country;

/* Q8. Return list of all flights on December 31, 2023 that have a departure time of NULL or were cancelled.
 *      Please provide the query below.
 */
select *
from flights 
where flight_date = '2023-12-31' and dep_time is null or cancelled =1;
