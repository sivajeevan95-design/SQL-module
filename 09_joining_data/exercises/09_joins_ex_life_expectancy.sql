/* # JOINS - Exercises */
/* JOINS with Tables: 'life_expectancy' and 'regions'  */

/* Q1. Please calculate the average life expectancy for each country.
 * 	 		Include the names of the region and of the country.
 * 			Include information what are the first and last year considered.
 */ 

SELECT *
FROM life_expectancy;

SELECT * 
FROM regions

SELECT countries.country, AVG(life_expectancy), region 
FROM countries
JOIN regions
ON life_expectancy.country = regions.country
GROUP BY life_expectancy.country, region 

SELECT * 
FROM countries


SELECT life_expectancy.country, AVG(life_expectancy) AS avg_life_expectancy , region, MIN(year) as first_year,
	   MAX(year) as last_year
FROM life_expectancy
JOIN regions
ON life_expectancy.country = regions.country
GROUP BY life_expectancy.country, region 

/* Q2. Please calculate the average life expectancy per region. 
 * 			Include the number of countries that were considered, the years for period_start and period_end 
 * 			in your output.
 * 			Which region has the highest? 
 * 			
 * 			Note: We compressed a lot of countries and different years.
 */ 

SELECT  AVG(life_expectancy), MIN(year) as period_start,
	   MAX(year) as period_end, regions.region
FROM life_expectancy
JOIN regions
ON life_expectancy.country = regions.country
GROUP BY  regions.region 
ORDER BY avg(life_expectancy) desc

/* Q3. What was the average life expectancy per region in year 2024
 */ 
SELECT region, AVG(life_expectancy)
FROM life_expectancy
JOIN regions
ON life_expectancy.country = regions.country
WHERE YEAR= '2024'
GROUP BY  regions.region 
ORDER BY avg(life_expectancy) desc


/* Q4. Present the global development of the average life expectancy over time.
 */ 

SELECT YEAR, avg(life_expectancy) AS GLOBAL_avg_life_expectancy
FROM life_expectancy
GROUP BY YEAR 
ORDER BY YEAR DESC;



/* BONUS: Should be done with JOIN only, without Window functions (not covered yet)
 * Show country and life expectancy this and last year, add column showing the change in %
 */







-- what if we need it per region
