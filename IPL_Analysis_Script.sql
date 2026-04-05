CREATE DATABASE ipl_analysis;

CREATE TABLE ipl_matches (
 id INT,
 season INT,
 city VARCHAR(50),
 match_date DATE,
 team1 VARCHAR(50),
 team2 VARCHAR(50),
 toss_winner VARCHAR(50),
 toss_decision VARCHAR(50),
 result VARCHAR(50),
 winner VARCHAR(50),
 win_by_runs INT,
 win_by_wickets INT,
 player_of_match VARCHAR(50),
 venue VARCHAR(50)
);

-- Import CSV file into MySQL.

SELECT * FROM ipl_matches LIMIT 10;

SELECT * FROM ipl_analysis.ipl_matches;

-- Total matches played by each team
SELECT team1 AS team, COUNT(*) matches_played
FROM ipl_matches
GROUP BY team1;

-- Win count per team
SELECT winner, COUNT(*) AS wins
FROM ipl_matches
GROUP BY winner
ORDER BY wins DESC;

-- Toss impact on match result
SELECT 
 COUNT(*) AS ipl_matches,
 SUM(CASE WHEN toss_winner = winner THEN 1 ELSE 0 END) AS toss_win_match_win
FROM ipl_matches;

-- Matches won each season
SELECT season, winner, COUNT(*) wins
FROM ipl_matches
GROUP BY season, winner;

-- Top players with most awards:
SELECT player_of_match, COUNT(*) as awards
FROM ipl_matches
GROUP BY player_of_match
ORDER BY awards DESC;
