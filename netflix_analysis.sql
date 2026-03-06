-- Netflix Content SQL Analysis 
-- Author: Hannah Durden
-- This project analyzes Netflix content trends using SQL.

-- Business Questions:
-- 1. What type of content does Netflix have the most of?
-- 2. Which countries produce the most Netflix titles?
-- 3. How has Netflix content grown over time?
-- 4. What are the most common content ratings

-- Count number of titles by type
SELECT type, COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY type;

-- Top 10 countries producing Netflix content
SELECT country, COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

-- Content added per year
SELECT release_year, COUNT(*) AS titles_added
FROM netflix_titles
GROUP BY release_year
ORDER BY release_year;

-- Most common content ratings
SELECT rating, COUNT(*) AS rating_count
FROM netflix_titles
GROUP BY rating
ORDER BY rating_count DESC;

-- Average number of titles released per year
SELECT release_year, COUNT(*) AS titles_per_year
FROM netflix_titles
GROUP BY release_year
HAVING COUNT(*) > 50
ORDER BY titles_per_year DESC;

