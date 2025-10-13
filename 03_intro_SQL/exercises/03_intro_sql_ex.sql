/* Q1. Select the first 20 rows of all columns in the 'flights' table.
 *      Please provide the query below.
 */
select *
from flights
limit 20;


SELECT *
FROM airports;

/* Q2. Select the first 20 rows the 'flights' table with columns that have
 * 	   - the date of the flight,
 * 	   - the airport code of the origin airport
 * 	   - the airport code of the destination airport
 * 	   - information whether the flight was cancelled or not
 *     Please provide the query below.
 */
SELECT flight_date,
	   origin,
	   dest,
	   cancelled
FROM flights
limit 20;

/* Q3. What's the name of the airport that is shown in the first row when sorting by airport code descending?
 * 	   Hint: the whole row is too much information, show only the necessary fields.
 *     Please provide the query and answer below.
 */

select name
FROM airports
order by faa desc
limit 1;


/* Q4. Return a list of all unique countries with an airport in this table. 
 * 	   What does that tell you about the airports table?
 *     Please provide the query below.
 */

select distinct country
from airports


/* Q5. Select the country, city and name of all airports. 
 * 	    Sort city in ascending and name in descending order.
 * 		What's the name of the airport that is listed last?
 *      Hint: somethimes you need to put things upside down to see what is at the bottom.
 *      Please provide the query below.
 */

select country, name, city
from airports
order by city desc, name ASC
LIMIT 1;

/* Q6. Which airport has the lowest altitude?
 *      Please provide the query and answer below.
 */

SELECT name,
alt
FROM airports
ORDER BY alt ASC
LIMIT 1;
/* Q7. Which airport would have the lowest altitude if we transformed all positive altitudes into negative altitudes and vice versa?
 *     Hint: How can you mathematically make a 10 to -10? 
 * 	   Please provide the query and answer below.
 */

SELECT alt,
	   name,
	   alt * -1 AS alt_new
FROM airports 
ORDER BY alt_new ASC 
LIMIT 1; 

 /* Q8. Give each column selected in the query below a more descriptive name using aliasing.
 * 		If you're not sure what the column means, check out this documentation: https://cran.r-project.org/web/packages/nycflights13/nycflights13.pdf
 */
SELECT faa AS airport_code,
	   lat AS location_of_airport,
	   lon AS LOCATION_of_airport,
	   alt AS Altitude,
	   tz AS Timezone,
	   dst AS Daylight_savings_timezone
FROM airports;


SELECT *
FROM flights;

-- BONUS: probably obsolete

 /* Q9. Create a column that turns dep_delay into a categorical variable with one of 5 categories.
 * Depending on the delay a flight will be either:
 * '>15 min Early', '<=15 min Early', 'On time', '<=15 min Delayed' or '>15 min Delayed'.
 */

SELECT dep_delay,
       CASE WHEN dep_delay < -15 THEN '>15 min Early'
            WHEN dep_delay BETWEEN -15 AND -1 THEN '<=15 min Early'
            WHEN dep_delay = 0 THEN 'On time'
            WHEN dep_delay BETWEEN 1 AND 15 THEN '<=15 min Delayed'
            WHEN dep_delay > 15 THEN '>15 min Delayed'
       END AS dep_delay_category
FROM flights;