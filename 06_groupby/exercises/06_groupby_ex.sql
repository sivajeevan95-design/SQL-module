-- GROUP BY Exercises

/* Q1.1 Which country has the highest number of airports?
 *       Please provide the query and answer below.
 */SELECT *
fROM flights;

SELECT count(name) AS no_of_airports, Max(country)
FROM airports
Group BY country
ORDER BY count(name) desc 


--SELECT *
	   COUNT(*) AS total_years
FROM airports
GROUP BY country

 /* Q1.2 Change the query of Q1, so that we also see the timezone along with the country.
 *       Please provide the query and answer below.
 */
SELECT count(name) AS no_of_airports, Max(country), tz
FROM airports
Group BY country, tz --- Ich muss bei groupby auch noch tz mit angeben
ORDER BY count(name) desc  

/* Q2. Which city has the highest number of airports?
         Hint: there are many cities with the same name.
 *       Please provide the query and answer below.
 */
SELECT count(city ) AS no_of_airports, Max(city) AS Cities
FROM airports
Group BY country, city
ORDER BY count(city) desc 

 /* Q3. What's the average altitude of airports per country?
 *       Please provide the query and answer below.
 */
 SELECT  avg(alt), country
 FROM airports
 GROUP BY country
 ORDER BY avg(alt) desc

/* Q4. Only show airports of the US. Which city of the US has the highest number of airports?
 * 		 (bonus: Which city of the US has the airport with the highest altitude?) 
 *       Please provide the query and answer below.
 */
SELECT count(country), city, MAx(alt) AS Altitude
FROM airports
WHERE country  = 'United States'
GROUP BY country,city 
--ORDER BY MAX(alt)DESC, 
ORDER BY count(city)DESC

/* Q5. Which plane has flown the most flights? Provide the plane number, the airline it belongs to, and how often was it in the air?
 *      Hint: cancelled is not "in the air"
 *      Please provide the query and answer below.
 */
SELECT tail_number  AS plane_number, count(*) AS flights
FROM flights
WHERE tail_number IS NOT NULL 
GROUP BY tail_number 
ORDER BY flights DESC

SELECT count(tail_number) AS plane_number, tail_number --count(*) AS flights --- Paddys ansatz 
FROM flights
GROUP BY tail_number 
ORDER BY count(tail_number) DESC  

/* Q6. How many planes have flown just a single flight?
 * 		Please provide the query and answer below.
 */

SELECT tail_number AS planes, count(*) AS flight
FROM flights
GROUP BY tail_number 
HAVING count(*) = 1
ORDER BY count(*), tail_number

/* Q7. Let's understand our airlines a bit better...
* Please summarize in one table the following performance metrics per airline:
* - the nr of total flights
* - the average time in the air per flight
* - the average distance flown per flight
* - the maximum delay on arriving
*/
SELECT airline, count(*) AS flight, avg(air_time) AS avg_airtime, avg(distance) AS avg_distance, max(arr_delay) AS arr_delay 
FROM flights
GROUP BY airline 
ORDER BY count(*) desc