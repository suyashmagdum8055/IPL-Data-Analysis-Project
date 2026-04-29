CREATE TABLE matches (
    id INT PRIMARY KEY,
    city TEXT,
    date DATE,
    season INT,
    matchnumber TEXT,
    team1 TEXT,
    team2 TEXT,
    venue TEXT,
    tosswinner TEXT,
    tossdecision TEXT,
    winningteam TEXT,
    margin INT,
    wonby TEXT,
    player_of_match TEXT
);

CREATE TABLE deliveries (
    id INT,
    innings INT,
    overs INT,
    ballnumber INT,
    batter TEXT,
    bowler TEXT,
    nonstriker TEXT,
    extratype TEXT,
    batsmanrun INT,
    extrasrun INT,
    totalrun INT,
    iswicketdelivery INT,
    playerout TEXT,
    kind TEXT,
    fieldersinvolved TEXT,
    battingteam TEXT
);

DROP TABLE IF EXISTS matches;

CREATE TABLE matches (
    id INT PRIMARY KEY,
    city TEXT,
    date DATE,
    season INT,
    matchnumber TEXT,
    team1 TEXT,
    team2 TEXT,
    venue TEXT,
    tosswinner TEXT,
    tossdecision TEXT,
    winningteam TEXT,
    margin INT,
    wonby TEXT,
    player_of_match TEXT,
    team1players TEXT,
    team2players TEXT,
    umpire1 TEXT,
    umpire2 TEXT,
    totalrun INT
);


DROP TABLE IF EXISTS matches;

CREATE TABLE matches (
    id INT PRIMARY KEY,
    city TEXT,
    date TEXT,
    season INT,
    matchnumber TEXT,
    team1 TEXT,
    team2 TEXT,
    venue TEXT,
    tosswinner TEXT,
    tossdecision TEXT,
    winningteam TEXT,
    margin INT,
    wonby TEXT,
    player_of_match TEXT,
    umpire1 TEXT,
    umpire2 TEXT,
    totalrun INT
);

SELECT 
    winningteam,
    COUNT(*) as total_wins,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) as win_percentage
FROM ipl_matches 
WHERE winningteam IS NOT NULL 
GROUP BY winningteam 
ORDER BY total_wins DESC 
LIMIT 10;

-- 1. Top 10 Batsmen (Most Runs)
SELECT batter, SUM(batsmanrun) AS total_runs
FROM deliveries
GROUP BY batter
ORDER BY total_runs DESC
LIMIT 10;

--2. Top 10 Bowlers (Most Wickets)  
SELECT bowler, COUNT(*) AS wickets
FROM deliveries
WHERE iswicketdelivery = 1
GROUP BY bowler
ORDER BY wickets DESC
LIMIT 10;

-- 3. Team Win Count
SELECT winningteam, COUNT(*) AS wins
FROM ipl_matches
GROUP BY winningteam
ORDER BY wins DESC;

-- 4.Toss Impact (Important 🔥)
SELECT 
    ROUND(
        COUNT(*) FILTER (WHERE tosswinner = winningteam) * 100.0 / COUNT(*),
        2
    ) AS toss_win_percentage
FROM ipl_matches;

-- 5. Matches Played Per Venue
SELECT venue, COUNT(*) AS total_matches
FROM ipl_matches
GROUP BY venue
ORDER BY total_matches DESC;

-- 6. Matches Per Season
SELECT season, COUNT(*) AS total_matches
FROM ipl_matches
GROUP BY season
ORDER BY season;

-- 7. Strike Rate (Advanced )
SELECT batter,
       SUM(batsmanrun) AS runs,
       COUNT(*) AS balls,
       ROUND(SUM(batsmanrun) * 100.0 / COUNT(*), 2) AS strike_rate
FROM deliveries
GROUP BY batter
HAVING COUNT(*) > 100
ORDER BY strike_rate DESC
LIMIT 10;

-- 8. Economy Rate (Bowler Performance)
SELECT bowler,
       SUM(totalrun) AS runs_given,
       COUNT(*)/6.0 AS overs,
       ROUND(SUM(totalrun) / (COUNT(*)/6.0), 2) AS economy
FROM deliveries
GROUP BY bowler
HAVING COUNT(*) > 120
ORDER BY economy ASC
LIMIT 10;

-- 9. Most Sixes
SELECT batter, COUNT(*) AS sixes
FROM deliveries
WHERE batsmanrun = 6
GROUP BY batter
ORDER BY sixes DESC
LIMIT 10;

-- 10. Death Over Performance (16-20 overs)
SELECT batter, SUM(batsmanrun) AS runs
FROM deliveries
WHERE overs BETWEEN 16 AND 20
GROUP BY batter
ORDER BY runs DESC
LIMIT 10;

-- 11. Head-to-Head (Team vs Team)
SELECT team1, team2, COUNT(*) AS matches
FROM ipl_matches
GROUP BY team1, team2
ORDER BY matches DESC;

-- 12. Win % Per Team (PRO LEVEL)

SELECT team,
       COUNT(*) FILTER (WHERE team = winningteam) * 100.0 / COUNT(*) AS win_percentage
FROM (
    SELECT team1 AS team, winningteam FROM ipl_matches
    UNION ALL
    SELECT team2 AS team, winningteam FROM ipl_matches
) t
GROUP BY team
ORDER BY win_percentage DESC;

