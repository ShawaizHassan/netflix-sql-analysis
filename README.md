# Netflix SQL Analysis

This project simulates a Netflix-style database and explores real-world analytics questions using SQL.

It is designed to strengthen SQL fundamentals while also practicing interview-style analytics queries such as joins, aggregations, ranking, subqueries, and window functions.

## Database Schema

The project contains 3 tables:

### 1. users
Stores user information such as:
- user_id
- user_name
- country
- subscription_type
- join_date

### 2. content
Stores Netflix content information such as:
- content_id
- title
- genre
- content_type
- release_year
- duration_mins

### 3. watch_history
Stores user watch activity such as:
- watch_id
- user_id
- content_id
- watch_date
- watch_time_mins
- rating

## SQL Concepts Practiced

This project covers:

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate functions (COUNT, SUM, AVG, MAX)
- INNER JOIN
- Subqueries
- Ranking functions
- Window functions
- Interview-style analytics queries

## Example Business Questions Solved

- Which content titles are watched the most?
- Which users spend the most time watching content?
- Which country has the highest total watch activity?
- Which titles have above-average ratings?
- Which title is the second most watched?
- What is the most watched title within each genre?

## Files in This Repository

- `database_setup.sql` → database creation and sample data
- `basic_queries.sql` → beginner and intermediate SQL queries
- `advanced_queries.sql` → advanced analytics and window function queries

## Schema Diagram

<img width="523" height="215" alt="image" src="https://github.com/user-attachments/assets/feee8c98-05e4-45b2-80a0-20f8811f05c0" />


## Sample Query

```sql
SELECT 
    c.title,
    COUNT(*) AS watch_count,
    DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) AS rank_by_watch_count
FROM watch_history w
INNER JOIN content c
ON w.content_id = c.content_id
GROUP BY c.content_id, c.title;
