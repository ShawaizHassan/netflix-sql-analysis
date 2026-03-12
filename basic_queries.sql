-- Level 1 — Beginner Analyst Questions

-- Q1: List all users.

SELECT * FROM users;

-- Q2: Show all content released after 2020.

SELECT *
FROM content
WHERE release_year > 2020;

-- Q3: Find all movies only.

SELECT * 
FROM content
WHERE content_type = 'Movie';

-- Q4: Show all users from India.

SELECT *
FROM users
WHERE country = 'India';

-- Q5: Count total number of users.

SELECT count(user_id) 
AS total_users 
FROM users;

-- Q6: Count total number of content titles.

SELECT COUNT(title) 
AS total_content_titles 
FROM content;

-- Q7: Find the average duration of all movies.

SELECT AVG(duration_mins) AS movies_avg_durations
FROM content
WHERE content_type = 'Movie';

-- Q8: Find the longest movie.

SELECT title, duration_mins
FROM content
WHERE content_type = 'Movie'
ORDER BY duration_mins DESC
LIMIT 1;
