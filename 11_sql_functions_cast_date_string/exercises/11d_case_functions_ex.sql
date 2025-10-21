/* Q1. For each airport get some summary statistics about the flights acitivity:
 *      How many incoming and departing flights per day on average?
 * 	    How many departing flights that are delayed, on_time or too_early per day on average? 
 * 	    How many connecting airports?
 *		Can you come up with some more interesting metrics?
 * 	    Answer all questions with a single query.
 */

SELECT *
FROM airports;

SELECT *
FROM flights;

SELECT sched_dep_time, sched_arr_time, dest,distance, flight_date
CASE 
	WHEN 
END




SELECT flight_date::DATE, 
		origin, 
		dest, 
		arr_delay, 
		CASE 
			WHEN arr_delay < 0 THEN 'early'
			WHEN arr_delay BETWEEN 0 AND 15 THEN 'slightly late'
			WHEN arr_delay BETWEEN 15 AND 60 THEN 'late'
			WHEN arr_delay > 60 THEN 'very late'
		END
FROM flights;
