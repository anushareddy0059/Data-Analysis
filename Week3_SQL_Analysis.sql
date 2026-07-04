-- Week 3: SQL Analysis

-- Query 1: Total Number of Titles
-- Question: How many titles are available on Netflix?
SELECT COUNT(*) AS Total_Titles
FROM netflix;

-- Query 2: Movies vs TV Shows
-- Question: How many Movies and TV Shows are available?
SELECT type,
       COUNT(*) AS Total
FROM netflix
GROUP BY type;

-- Query 3: Top 10 Content Ratings
-- Question: Which content ratings are the most common?
SELECT rating,
       COUNT(*) AS Total
FROM netflix
GROUP BY rating
ORDER BY Total DESC
LIMIT 10;

-- Query 4: Top 10 Countries
-- Question: Which countries contribute the most Netflix titles?
SELECT country,
       COUNT(*) AS Total
FROM netflix
GROUP BY country
ORDER BY Total DESC
LIMIT 10;

-- Query 5: Titles Released by Year
-- Question: How many titles were released each year?
SELECT release_year,
       COUNT(*) AS Total
FROM netflix
GROUP BY release_year
ORDER BY release_year DESC;

-- Query 6: Top 10 Directors
-- Question: Which directors have directed the most Netflix titles?
SELECT director,
       COUNT(*) AS Total
FROM netflix
WHERE director IS NOT NULL
GROUP BY director
ORDER BY Total DESC
LIMIT 10;

-- Query 7: Top 10 Genres
-- Question: Which genres appear most frequently?
SELECT listed_in,
       COUNT(*) AS Total
FROM netflix
GROUP BY listed_in
ORDER BY Total DESC
LIMIT 10;

-- Query 8: Titles Released After 2015
-- Question: How many titles were released after 2015?
SELECT COUNT(*) AS Titles_After_2015
FROM netflix
WHERE release_year > 2015;

-- Query 9: Latest Release Year (Subquery)
-- Question: Which titles belong to the latest release year?
SELECT title,
       release_year
FROM netflix
WHERE release_year = (
    SELECT MAX(release_year)
    FROM netflix
);

-- Query 10: Average Release Year
-- Question: What is the average release year of Netflix titles?
SELECT AVG(release_year) AS Average_Release_Year
FROM netflix;

-- Create ratings_info table
CREATE TABLE ratings_info (
    rating TEXT PRIMARY KEY,
    audience TEXT
);

-- Insert data into ratings_info
INSERT INTO ratings_info (rating, audience) VALUES
('G', 'General Audience'),
('PG', 'Parental Guidance'),
('PG-13', 'Parents Strongly Cautioned'),
('R', 'Restricted'),
('NC-17', 'Adults Only'),
('TV-Y', 'Children'),
('TV-Y7', 'Older Children'),
('TV-G', 'General Audience'),
('TV-PG', 'Parental Guidance'),
('TV-14', 'Teens'),
('TV-MA', 'Mature Audience'),
('NR', 'Not Rated'),
('UR', 'Unrated');

-- Query 11: JOIN Example
-- Question: What audience category corresponds to each Netflix rating?

SELECT
    n.title,
    n.rating,
    r.audience
FROM netflix AS n
INNER JOIN ratings_info AS r
ON n.rating = r.rating
LIMIT 10;