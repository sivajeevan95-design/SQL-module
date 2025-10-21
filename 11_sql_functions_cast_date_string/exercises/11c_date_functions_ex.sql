/* Exercises
 * Now it's time to put what you've learned into practice.
 * The following exercises need to be solved using the flights and airports table from the PostgreSQL database 
 * you've already worked with.
 * Challenge your understanding and try to come up with the correct solution.
 *
 *
 * 1. What's the current date?
 *    Please provide the query below.
 */
SELECT NOW() AS timestamp_with_time_zone;
/* 2.1 Return the current timestamp and truncate it to the current month.
 *     Please provide the query below.
 */   
SELECT NOW() AS timestamp_with_time_zone,
DATE_TRUNC('month',now()) AS yearmonth;

SELECT date_trunc('month', CURRENT_TIMESTAMP);
/* 2.2 Return a sorted list of all unique flight dates available in the flights table.
 *     Please provide the query below.
 */   
SELECT DISTINCT flight_date 
FROM flights
ORDER BY flight_date desc
/* 2.3 Return a sorted list of all unique flight dates available in the flights table and add 30 days and 12 hours to each date.
 *     Please provide the query below.
 */   

SELECT DISTINCT flight_date, MAKE_INTERVAL(days => 30) AS ten_months_interval , MAKE_INTERVAL(mins => 720) AS ten_mins_interval
FROM flights
ORDER BY flight_date desc

/* 3.1 Return the hour of the current timestamp.
 *     Please provide the query below.
 */
SELECT NOW() AS timestamp_with_time_zone,
DATE_TRUNC('hour',now()) AS hour;
/* 3.2 Sum up all unique days of the flight dates available in the flights table.
 *     Please provide the query below.
 */
select sum(DATE_PART('day', flight_date)) AS sum_unique_days
from (select distinct flight_date from flights) as unique_flight_date;
/* 3.3 Split all unique flight dates into three separate columns: year, month, day. 
 *     Use these columns in an outer query and recreate an ordered list of all flight_dates.
 */

WITH timestamp_split AS (
	SELECT DISTINCT flight_date, 
			DATE_PART('day', flight_date)::INT AS flight_day,
			DATE_PART('month', flight_date)::INT AS flight_month,
			DATE_PART('year', flight_date)::INT AS flight_year
FROM flights
)
SELECT MAKE_DATE(flight_year, flight_month, flight_day) AS recreated_datetime
FROM timestamp_split
ORDER BY recreated_datetime;
