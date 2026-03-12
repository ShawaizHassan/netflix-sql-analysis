-- Level: 2- Aggregation + GROUP BY
-- Q9: Count how many users belong to each subscription type.

SELECT subscription_type, COUNT(subscription_type) AS total_users
FROM users
GROUP BY subscription_type;

-- Q10: Count how many content titles exist in each genre.

SELECT genre, COUNT(genre) AS content_titles
FROM content
GROUP BY genre;

-- Q11: Find total watch time per user.

SELECT u.user_name, SUM(watch_time_mins) AS total_watch_time_mins
FROM watch_history w
INNER JOIN users u
ON w.user_id = u.user_id
GROUP BY w.user_id;

-- Q12: Find total watch count per content title.

SELECT * FROM watch_history;

SELECT c.title, COUNT(*) AS watch_count
FROM watch_history w
INNER JOIN content c
ON w.content_id = c.content_id
GROUP BY c.content_id, c.title;

-- Q 13: Find average rating for each content title.

SELECT * FROM watch_history;

SELECT c.title, AVG(w.rating) AS avg_rating
FROM watch_history w
INNER JOIN content c
ON w.content_id = c.content_id
GROUP BY c.content_id, c.title;

-- Q14: Show genres with more than 2 content titles.

SELECT genre, COUNT(*) AS total_titles
FROM content
GROUP BY genre
HAVING COUNT(*) > 2;

-- Q 15: Find the most watched genre.
SELECT c.genre, COUNT(*) AS watch_count
FROM watch_history w
INNER JOIN content c
ON w.content_id = c.content_id
GROUP BY c.genre
ORDER BY watch_count DESC
LIMIT 1;

-- Level 3 — JOIN Questions --

-- Q 16: Show user names and titles they watched.


SELECT u.user_name, c.title
FROM watch_history w
INNER JOIN users u ON w.user_id = u.user_id
INNER JOIN content c ON w.content_id = c.content_id;

-- Q 17: Show each watch record with: user_name, title, genre, watch_date, rating

SELECT user_name, title, genre, watch_date, rating
FROM watch_history w
INNER JOIN users u ON w.user_id = u.user_id
INNER JOIN content c ON w.content_id = c.content_id;

-- Q 18: Find all users who watched Stranger Things.

SELECT user_name, title
FROM watch_history w
INNER JOIN users u ON w.user_id = u.user_id
INNER JOIN content c ON w.content_id = c.content_id
WHERE title = 'Stranger Things';

-- Q 19: Find all Premium users and the titles they watched.

SELECT user_name premium_user, title 
FROM watch_history w
INNER JOIN users u ON u.user_id = w.user_id
INNER JOIN content c ON c.content_id = w.content_id
WHERE subscription_type = 'Premium';

-- Q 20: Show total watch time by subscription type.

SELECT subscription_type, SUM(watch_time_mins) AS watchtime_per_subtype
FROM users u
INNER JOIN watch_history w
ON u.user_id = w.user_id
GROUP BY subscription_type;

-- Level 4 — Interview-Style SQL

-- Q 21: Find the top 3 most watched content titles.

SELECT c.title, COUNT(*) AS watch_count
FROM watch_history w
INNER JOIN content c
ON c.content_id = w.content_id
GROUP BY c.content_id, c.title
ORDER BY watch_count DESC
LIMIT 3;

-- Q 22: Find the top 3 users by total watch time.

SELECT user_name AS top3_users_by_watch_time
FROM watch_history w
INNER JOIN users u ON w.user_id = u.user_id
GROUP BY user_name
ORDER BY SUM(watch_time_mins) DESC
LIMIT 3;

-- Q 23: Find the country with the highest total watch activity.

SELECT country AS highest_watch_time, SUM(watch_time_mins) AS total_watch_time
FROM watch_history w
INNER JOIN users u ON w.user_id = u.user_id
GROUP BY country
ORDER BY total_watch_time DESC
LIMIT 1;

-- Q 24: Find content titles whose average rating is above overall average rating.

SELECT title 
FROM watch_history w
INNER JOIN content c ON w.content_id = c.content_id
GROUP BY title
HAVING AVG(rating) > (
		SELECT AVG(rating) AS avg_rating
        FROM watch_history 
);

-- Q 25: Find users who watched more content than the average user.

SELECT u.user_name, COUNT(*) AS watched_count
FROM watch_history w
INNER JOIN users u
ON w.user_id = u.user_id
GROUP BY u.user_id, u.user_name
HAVING COUNT(*) > (
    SELECT AVG(user_watch_count)
    FROM (
        SELECT COUNT(*) AS user_watch_count
        FROM watch_history
        GROUP BY user_id
    ) t
);


-- Q 26: Rank all content titles by total watch count.

SELECT 
	c.title,
	COUNT(*) AS watch_count,
	DENSE_RANK() OVER(ORDER BY COUNT(*) DESC) rank_by_watch_count
FROM watch_history w
INNER JOIN content c 
ON w.content_id = c.content_id
GROUP BY c.content_id, c.title;

-- Q 27: Rank users by total watch time.

SELECT 
	u.user_name,
    SUM(w.watch_time_mins) AS total_watch_time,
    DENSE_RANK() OVER(ORDER BY SUM(w.watch_time_mins) DESC) AS watch_time_rank
FROM watch_history w
INNER JOIN users u
ON w.user_id = u.user_id
GROUP BY u.user_id, u.user_name;

-- Q 28: Find the most watched title within each genre.

SELECT genre, title, watch_count, genre_rank
FROM (
    SELECT
        c.genre,
        c.title,
        COUNT(*) AS watch_count,
        RANK() OVER (
            PARTITION BY c.genre
            ORDER BY COUNT(*) DESC
        ) AS genre_rank
    FROM watch_history w
    INNER JOIN content c
    ON w.content_id = c.content_id
    GROUP BY c.genre, c.title
) t
WHERE genre_rank = 1;

-- Q 29: Show each user’s watch history with a row number ordered by watch_date.

SELECT 
	u.user_name, 
    c.title,
    w.watch_date, 
	ROW_NUMBER() OVER(PARTITION BY u.user_id ORDER BY w.watch_date) AS rows_number
FROM watch_history w 
INNER JOIN users u ON w.user_id = u.user_id
INNER JOIN content c ON w.content_id = c.content_id;

-- Q 30: Find the second most watched content title.

SELECT title, watch_count, title_watch_rank
FROM (
	SELECT
    c.title,
    COUNT(*) AS watch_count,
    RANK() OVER(ORDER BY COUNT(*) DESC) AS title_watch_rank
    FROM watch_history w 
    INNER JOIN content c 
    ON w.content_id = c.content_id
    GROUP BY c.title
) AS t
WHERE title_watch_rank = 2;
