-- SQL Advent Calendar - Day 24
-- Title: New Year Goals - User Type Analysis
-- Difficulty: hard
--
-- Question:
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--

-- Table Schema:
-- Table: user_goals
--   user_id: INT
--   user_type: VARCHAR
--   goal_id: INT
--   goal_status: VARCHAR
--

-- My Solution:

WITH completed_goal_count AS (SELECT user_type, user_id, COUNT(DISTINCT goal_id) AS goal_count
FROM user_goals
WHERE goal_status = 'Completed'
GROUP BY user_type, user_id)

SELECT user_type, AVG(goal_count)
FROM completed_goal_count
GROUP BY user_type;
