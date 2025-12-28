-- SQL Advent Calendar - Day 15
-- Title: The Grinch's Mischief Tracker
-- Difficulty: hard
--
-- Question:
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--

-- Table Schema:
-- Table: grinch_mischief_log
--   log_date: DATE
--   mischief_score: INTEGER
--

-- My Solution:

SELECT curr.log_date as CURRENT_LOG_DATE,
       curr.mischief_score,
       COALESCE(prev.mischief_score,45) as PREVIOUS_MISCHIEF_SCORE,
       (curr.mischief_score - prev.mischief_score) as SCORE_DIFF
FROM grinch_mischief_log curr LEFT JOIN grinch_mischief_log prev
ON DATE(prev.log_date,'+1 days') = curr.log_date;
