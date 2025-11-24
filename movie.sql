-- ---------------------------------------------------------
-- 1. SHOW ALL DATABASES
-- ---------------------------------------------------------
SHOW DATABASES;

-- ---------------------------------------------------------
-- 2. CREATE A NEW DATABASE (IF NOT EXISTS)
-- ---------------------------------------------------------
CREATE DATABASE IF NOT EXISTS movies;

-- ---------------------------------------------------------
-- 3. USE THE DATABASE
-- ---------------------------------------------------------
USE movies;

-- ---------------------------------------------------------
-- 4. SHOW ALL TABLES
-- ---------------------------------------------------------
SHOW TABLES;

-- ---------------------------------------------------------
-- 5. CHECK TABLE STRUCTURES
-- ---------------------------------------------------------
DESCRIBE movies;
DESCRIBE ratings;
DESCRIBE users;

-- ---------------------------------------------------------
-- ---------------------------------------------------------
-- 7. SQL TASKS
-- ---------------------------------------------------------

-- 7.1 TOP-RATED GENRES BY AGE GROUP
SELECT 
    u.age,
    m.genres,
    AVG(r.rating) AS avg_rating
FROM ratings r
JOIN users u ON r.userId = u.userId
JOIN movies m ON r.movieId = m.movieId
GROUP BY u.age, m.genres
ORDER BY avg_rating DESC;

-- 7.2 TOP 10 HIGHEST-RATED MOVIES
SELECT 
    m.title,
    AVG(r.rating) AS avg_rating,
    COUNT(r.rating) AS rating_count
FROM ratings r
JOIN movies m ON r.movieId = m.movieId
GROUP BY m.title
HAVING rating_count > 10
ORDER BY avg_rating DESC
LIMIT 10;

-- 7.3 MOST ACTIVE USERS (MOST MOVIE RATINGS)
SELECT 
    userId,
    COUNT(*) AS total_ratings
FROM ratings
GROUP BY userId
ORDER BY total_ratings DESC
LIMIT 10;

-- 7.4 TOP GENRES BY AGE & GENDER
SELECT 
    u.age,
    u.gender,
    m.genres,
    COUNT(*) AS total_ratings,
    AVG(r.rating) AS avg_rating
FROM ratings r
JOIN users u ON r.userId = u.userId
JOIN movies m ON r.movieId = m.movieId
GROUP BY u.age, u.gender, m.genres
ORDER BY total_ratings DESC;

-- 7.5 COUNT USERS WHO RATED MORE THAN 500 MOVIES
SELECT 
    COUNT(*) AS users_above_500
FROM (
    SELECT 
        userId,
        COUNT(*) AS total_ratings
    FROM ratings
    GROUP BY userId
    HAVING total_ratings > 500
) AS sub;

-- 7.6 AVERAGE RATING PER MOVIE
SELECT
    m.movieId,
    m.title,
    AVG(r.rating) AS avg_rating,
    COUNT(r.rating) AS total_ratings
FROM ratings r
JOIN movies m ON r.movieId = m.movieId
GROUP BY m.movieId, m.title
ORDER BY avg_rating DESC;

-- 7.7 MOST COMMON GENRE COMBINATIONS
SELECT 
    genres,
    COUNT(*) AS count_genre_combo
FROM movies
GROUP BY genres
ORDER BY count_genre_combo DESC;

-- 7.8 MOVIES RATED > 4.5 LAST YEAR
SET @one_year_ago = DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

SELECT 
    m.title,
    r.rating,
    FROM_UNIXTIME(r.timestamp) AS rating_date
FROM ratings r
JOIN movies m ON r.movieId = m.movieId
WHERE r.rating > 4.5
  AND FROM_UNIXTIME(r.timestamp) >= @one_year_ago
ORDER BY r.rating DESC;

-- ---------------------------------------------------------
-- 8. DONE
-- ---------------------------------------------------------
