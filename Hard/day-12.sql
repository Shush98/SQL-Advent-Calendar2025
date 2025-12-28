-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH CategoryCounts AS (
    SELECT
        DATE(sent_at) AS date_only,
        sender_id,
        COUNT(*) AS CategoryCount
    FROM
        npn_messages
    GROUP BY
        DATE(sent_at),
        sender_id
), ranking_users AS (
    SELECT
    date_only,
    sender_id,
    RANK() OVER(PARTITION BY date_only ORDER BY CategoryCount DESC) AS rn
    FROM CategoryCounts
)
SELECT date_only, sender_id,rn
FROM ranking_users
WHERE rn = 1;
