create database ISPL1 ;
 use ISPL1;
 -- SEASON TABLE
CREATE TABLE Season (
    Season_ID INT PRIMARY KEY AUTO_INCREMENT,
    Year YEAR NOT NULL,
    Start_Date DATE,
    End_Date DATE
);

desc Season;

-- TEAM TABLE

CREATE TABLE Team (
    Team_ID INT PRIMARY KEY AUTO_INCREMENT,
    Team_Name VARCHAR(100) NOT NULL,
    Captain VARCHAR(100),
    Coach VARCHAR(100),
    Home_City VARCHAR(100)
);

desc Team;

-- PLAYER TABLE

CREATE TABLE Player (
  
  Player_ID INT PRIMARY KEY AUTO_INCREMENT,
    Player_Name VARCHAR(100) NOT NULL,
    Age INT,
    Role ENUM('Batsman','Bowler','All-Rounder','Wicket-Keeper'),
    Team_ID INT,
    FOREIGN KEY (Team_ID) REFERENCES Team(Team_ID)
);
desc player;

-- MATCH TABLE

CREATE TABLE Match_Details (
    Match_ID INT PRIMARY KEY AUTO_INCREMENT,
    Season_ID INT,
    Match_Date DATE,
    Venue VARCHAR(100),
    Team1_ID INT,
    Team2_ID INT,
    Winner_Team_ID INT,
    FOREIGN KEY (Season_ID) REFERENCES Season(Season_ID),
    FOREIGN KEY (Team1_ID) REFERENCES Team(Team_ID),
    FOREIGN KEY (Team2_ID) REFERENCES Team(Team_ID),
    FOREIGN KEY (Winner_Team_ID) REFERENCES Team(Team_ID)
);

desc match_details;

-- PERFORMANCE TABLE

CREATE TABLE Performance (
    Performance_ID INT PRIMARY KEY AUTO_INCREMENT,
    Match_ID INT,
    Player_ID INT,
    Runs_Scored INT,
    Wickets_Taken INT,
    Catches INT,
    Strike_Rate DECIMAL(5,2),
    FOREIGN KEY (Match_ID) REFERENCES Match_Details(Match_ID),
    FOREIGN KEY (Player_ID) REFERENCES Player(Player_ID)
);

desc performance;

-- SPONSOR TABLE

CREATE TABLE Sponsor (
    Sponsor_ID INT PRIMARY KEY AUTO_INCREMENT,
    Sponsor_Name VARCHAR(100),
    Team_ID INT,
    FOREIGN KEY (Team_ID) REFERENCES Team(Team_ID)
);

desc sponsor;

INSERT INTO Season (Year, Start_Date, End_Date) VALUES
(2024, '2024-01-10', '2024-02-20'),
(2025, '2025-01-15', '2025-02-25');

SELECT * FROM Season;

INSERT INTO Team (Team_Name, Captain, Coach, Home_City) VALUES
('Majhi Mumbai', 'Vijay Pawle', 'Sanjay Khamkhar', 'Mumbai'),
('Tigers of Kolkata', 'Prathamesh Pawar', 'Hakim Shaikh', 'Kolkata'),
('Chennai Singams', 'Player1', 'Karunakar Kotian', 'Chennai'),
('Falcon Risers Hyderabad', 'Irfan Umair', 'Chetan Padiyar', 'Hyderabad'),
('Srinagar Ke Veer', 'Suvronil Roy', 'Shantanu Gaichor', 'Srinagar'),
('Bangalore Strikers', 'Irfan Patel', 'Vishant More', 'Bangalore');

SELECT * FROM team;

-- Majhi Mumbai (Team_ID = 1)
INSERT INTO Player (Player_Name, Age, Role, Team_ID) VALUES
('Vijay Pawle', 28, 'Batsman', 1),
('Abhishek Kumar Dalhor', 26, 'All-Rounder', 1),
('Ankur Singh', 25, 'Bowler', 1),
('Rohit Sharma', 27, 'Batsman', 1),
('Sandeep Rao', 26, 'Wicket-Keeper', 1),
('Manoj Joshi', 27, 'Batsman', 1),
('Arjun Mehta', 28, 'Bowler', 1),
('Kunal Yadav', 26, 'All-Rounder', 1),
('Siddharth Patil', 27, 'Batsman', 1),
('Rakesh Kumar', 25, 'Bowler', 1),
('Ajay Singh', 26, 'All-Rounder', 1);

-- Tigers of Kolkata (Team_ID = 2)
INSERT INTO Player (Player_Name, Age, Role, Team_ID) VALUES
('Prathamesh Pawar', 27, 'Batsman', 2),
('Raju Mukhiya', 29, 'Bowler', 2),
('Bhavesh Pawar', 24, 'All-Rounder', 2),
('Manoj Tiwari', 28, 'Batsman', 2),
('Sahil Mehta', 26, 'Wicket-Keeper', 2),
('Ankit Sharma', 27, 'Bowler', 2),
('Rohit Verma', 28, 'Batsman', 2),
('Vikas Singh', 26, 'All-Rounder', 2),
('Tarun Das', 27, 'Batsman', 2),
('Aditya Rao', 25, 'Bowler', 2),
('Karan Malik', 26, 'All-Rounder', 2);

-- Chennai Singams (Team_ID = 3)

INSERT INTO Player (Player_Name, Age, Role, Team_ID) VALUES
('Arjun Reddy', 29, 'Batsman', 3),
('Karthik Iyer', 28, 'Batsman', 3),
('Suresh Kumar', 27, 'All-Rounder', 3),
('Praveen Raj', 26, 'Bowler', 3),
('Vikram Menon', 30, 'Wicket-Keeper', 3),
('Raghav Subramani', 25, 'Bowler', 3),
('Ajay Narayan', 27, 'All-Rounder', 3),
('Santosh Ramesh', 28, 'Batsman', 3),
('Deepak Nair', 26, 'Bowler', 3),
('Manoj Krishna', 27, 'All-Rounder', 3),
('Ramesh Babu', 29, 'Batsman', 3);


-- Falcon Risers Hyderabad (Team_ID = 4)
INSERT INTO Player (Player_Name, Age, Role, Team_ID) VALUES
('Irfan Umair', 27, 'All-Rounder', 4),
('Vicky Bhoir', 25, 'Batsman', 4),
('Vishwajit Thakur', 26, 'Bowler', 4),
('Rohan Sharma', 28, 'Batsman', 4),
('Akash Verma', 27, 'Wicket-Keeper', 4),
('Ravi Kumar', 28, 'Bowler', 4),
('Nikhil Joshi', 26, 'Batsman', 4),
('Saurabh Patil', 27, 'All-Rounder', 4),
('Manish Yadav', 28, 'Batsman', 4),
('Pradeep Singh', 25, 'Bowler', 4),
('Harish Kumar', 26, 'All-Rounder', 4);

-- Srinagar Ke Veer (Team_ID = 5)
INSERT INTO Player (Player_Name, Age, Role, Team_ID) VALUES
('Suvronil Roy', 29, 'All-Rounder', 5),
('Sagar Ali', 27, 'Batsman', 5),
('PlayerX', 26, 'Bowler', 5),
('Rizwan Khan', 28, 'Batsman', 5),
('Arif Sheikh', 26, 'Wicket-Keeper', 5),
('Imran Shah', 27, 'Bowler', 5),
('Aman Verma', 28, 'Batsman', 5),
('Faizan Ali', 26, 'All-Rounder', 5),
('Mohit Kumar', 27, 'Batsman', 5),
('Siddharth Khan', 25, 'Bowler', 5),
('Rohit Sheikh', 26, 'All-Rounder', 5);

-- Bangalore Strikers (Team_ID = 6)
INSERT INTO Player (Player_Name, Age, Role, Team_ID) VALUES
('Irfan Patel', 28, 'Bowler', 6),
('Anand Baghel', 27, 'All-Rounder', 6),
('Ashiq Ali Shamsu', 26, 'Batsman', 6),
('Raghav Joshi', 27, 'Batsman', 6),
('Deepak Rao', 26, 'Wicket-Keeper', 6),
('Rohit Mehta', 27, 'Bowler', 6),
('Manoj Singh', 28, 'Batsman', 6),
('Vikram Patil', 26, 'All-Rounder', 6),
('Aditya Sharma', 27, 'Batsman', 6),
('Kunal Rao', 25, 'Bowler', 6),
('Sandeep Kumar', 26, 'All-Rounder', 6);
SELECT * FROM player;

-- Insert Match Details for Season 1 (2024)
INSERT INTO Match_Details (Season_ID, Match_Date, Venue, Team1_ID, Team2_ID, Winner_Team_ID) VALUES
(1, '2024-01-15', 'Wankhede Stadium, Mumbai', 1, 2, 2),  -- Tigers of Kolkata beat Majhi Mumbai
(1, '2024-01-18', 'M. A. Chidambaram Stadium, Chennai', 3, 4, 4),
(1, '2024-01-21', 'Eden Gardens, Kolkata', 2, 5, 2),
(1, '2024-01-25', 'M. Chinnaswamy Stadium, Bangalore', 6, 1, 1),
(1, '2024-01-29', 'Rajiv Gandhi Stadium, Hyderabad', 4, 6, 4),
(1, '2024-02-05', 'Eden Gardens, Kolkata', 2, 1, 2); 
 -- Final: Tigers of Kolkata beat Majhi Mumbai

-- Insert Match Details for Season 2 (2025)
INSERT INTO Match_Details (Season_ID, Match_Date, Venue, Team1_ID, Team2_ID, Winner_Team_ID) VALUES
(2, '2025-01-17', 'Wankhede Stadium, Mumbai', 1, 5, 1),
(2, '2025-01-20', 'M. Chinnaswamy Stadium, Bangalore', 6, 2, 2),
(2, '2025-01-24', 'Eden Gardens, Kolkata', 2, 4, 2),
(2, '2025-01-28', 'Sher-i-Kashmir Stadium, Srinagar', 5, 3, 5),
(2, '2025-02-02', 'Rajiv Gandhi Stadium, Hyderabad', 4, 6, 4),
(2, '2025-02-10', 'Wankhede Stadium, Mumbai', 1, 5, 1); 
 -- Final: Majhi Mumbai beat Srinagar Ke Veer
 select * from match_details;
 
-- PERFORMANCE

-- SEASON 1 (2024)
-- Match 1: Majhi Mumbai (1) vs Tigers of Kolkata (2) | Winner: Tigers of Kolkata
INSERT INTO Performance (Match_ID, Player_ID, Runs_Scored, Wickets_Taken, Catches, Strike_Rate) VALUES
(1, 1, 45, 0, 1, 142.85),
(1, 2, 25, 1, 0, 120.00),
(1, 5, 18, 0, 1, 110.00),
(1, 12, 60, 0, 2, 150.00),
(1, 13, 15, 2, 0, 100.00),
(1, 14, 10, 3, 0, 85.00);

-- Match 2: Chennai Singams (3) vs Falcon Risers Hyderabad (4) | Winner: Falcon Risers Hyderabad
INSERT INTO Performance (Match_ID, Player_ID, Runs_Scored, Wickets_Taken, Catches, Strike_Rate) VALUES
(2, 21, 52, 0, 1, 138.00),
(2, 22, 28, 1, 0, 120.00),
(2, 31, 40, 0, 1, 140.00),
(2, 33, 18, 3, 0, 110.00),
(2, 34, 12, 2, 0, 100.00);

-- Match 3: Tigers of Kolkata (2) vs Srinagar Ke Veer (5) | Winner: Tigers of Kolkata
INSERT INTO Performance (Match_ID, Player_ID, Runs_Scored, Wickets_Taken, Catches, Strike_Rate) VALUES
(3, 12, 78, 0, 1, 155.00),
(3, 14, 25, 2, 1, 125.00),
(3, 52, 45, 0, 1, 135.00),
(3, 53, 30, 1, 0, 120.00),
(3, 54, 12, 3, 0, 95.00);

-- Match 4: Bangalore Strikers (6) vs Majhi Mumbai (1) | Winner: Majhi Mumbai
INSERT INTO Performance (Match_ID, Player_ID, Runs_Scored, Wickets_Taken, Catches, Strike_Rate) VALUES
(4, 61, 42, 1, 1, 130.00),
(4, 62, 38, 0, 1, 128.00),
(4, 1, 55, 0, 0, 145.00),
(4, 3, 10, 3, 0, 85.00),
(4, 2, 20, 2, 1, 100.00);

-- Match 5: Falcon Risers Hyderabad (4) vs Bangalore Strikers (6) | Winner: Falcon Risers Hyderabad
INSERT INTO Performance (Match_ID, Player_ID, Runs_Scored, Wickets_Taken, Catches, Strike_Rate) VALUES
(5, 31, 65, 0, 1, 155.00),
(5, 32, 40, 0, 0, 130.00),
(5, 33, 18, 3, 0, 110.00),
(5, 61, 20, 2, 1, 105.00),
(5, 64, 28, 0, 0, 125.00);

-- Match 6 (Final): Tigers of Kolkata (2) vs Majhi Mumbai (1) | Winner: Tigers of Kolkata
INSERT INTO Performance (Match_ID, Player_ID, Runs_Scored, Wickets_Taken, Catches, Strike_Rate) VALUES
(6, 12, 75, 0, 1, 160.00),
(6, 13, 22, 2, 0, 115.00),
(6, 14, 18, 1, 1, 110.00),
(6, 1, 55, 0, 0, 145.00),
(6, 3, 12, 3, 0, 85.00);

--  SEASON 2 (2025)

-- Match 7: Majhi Mumbai (1) vs Srinagar Ke Veer (5) | Winner: Majhi Mumbai
INSERT INTO Performance (Match_ID, Player_ID, Runs_Scored, Wickets_Taken, Catches, Strike_Rate) VALUES
(7, 1, 68, 0, 1, 170.00),
(7, 2, 32, 1, 0, 128.00),
(7, 3, 14, 2, 1, 100.00),
(7, 51, 45, 0, 0, 145.00),
(7, 52, 22, 1, 1, 125.00),
(7, 54, 10, 3, 0, 90.00);

-- Match 8: Bangalore Strikers (6) vs Tigers of Kolkata (2) | Winner: Tigers of Kolkata
INSERT INTO Performance (Match_ID, Player_ID, Runs_Scored, Wickets_Taken, Catches, Strike_Rate) VALUES
(8, 61, 52, 0, 1, 150.00),
(8, 62, 30, 1, 0, 130.00),
(8, 12, 65, 0, 1, 155.00),
(8, 13, 25, 2, 0, 120.00),
(8, 14, 12, 3, 0, 100.00);

-- Match 9: Tigers of Kolkata (2) vs Falcon Risers Hyderabad (4) | Winner: Tigers of Kolkata
INSERT INTO Performance (Match_ID, Player_ID, Runs_Scored, Wickets_Taken, Catches, Strike_Rate) VALUES
(9, 12, 74, 0, 1, 162.00),
(9, 13, 15, 1, 0, 110.00),
(9, 32, 48, 0, 1, 140.00),
(9, 33, 10, 3, 0, 95.00),
(9, 31, 22, 1, 1, 115.00);

-- Match 10: Srinagar Ke Veer (5) vs Chennai Singams (3) | Winner: Srinagar Ke Veer
INSERT INTO Performance (Match_ID, Player_ID, Runs_Scored, Wickets_Taken, Catches, Strike_Rate) VALUES
(10, 51, 55, 0, 1, 150.00),
(10, 52, 33, 1, 0, 135.00),
(10, 53, 20, 2, 1, 120.00),
(10, 21, 42, 0, 0, 132.00),
(10, 23, 15, 2, 0, 110.00);

-- Match 11: Falcon Risers Hyderabad (4) vs Bangalore Strikers (6) | Winner: Falcon Risers Hyderabad
INSERT INTO Performance (Match_ID, Player_ID, Runs_Scored, Wickets_Taken, Catches, Strike_Rate) VALUES
(11, 31, 60, 0, 1, 158.00),
(11, 32, 36, 1, 0, 135.00),
(11, 33, 12, 3, 1, 95.00),
(11, 61, 45, 0, 0, 140.00),
(11, 63, 20, 2, 0, 115.00);

-- Match 12 (Final): Majhi Mumbai (1) vs Srinagar Ke Veer (5) | Winner: Majhi Mumbai
INSERT INTO Performance (Match_ID, Player_ID, Runs_Scored, Wickets_Taken, Catches, Strike_Rate) VALUES
(12, 1, 82, 0, 1, 180.00),
(12, 2, 25, 1, 0, 125.00),
(12, 3, 10, 2, 0, 95.00),
(12, 51, 58, 0, 1, 155.00),
(12, 54, 18, 2, 0, 110.00);

SELECT * FROM Performance;

-- Insert Sponsors for all ISPL Teams
INSERT INTO Sponsor (Sponsor_Name, Team_ID) VALUES
('Reliance Digital', 1),       -- Majhi Mumbai
('Royal Bengal Group', 2),     -- Tigers of Kolkata
('Apollo Tyres', 3),           -- Chennai Singams
('SpiceJet Airlines', 4),      -- Falcon Risers Hyderabad
('Himalayan Spring Water', 5), -- Srinagar Ke Veer
('Infosys Technologies', 6);   -- Bangalore Strikers

SELECT * FROM Sponsor;

-- SUBQUERY
-- Players who played matches in 2024 season
SELECT Player_Name
FROM Player
WHERE Player_ID IN (
    SELECT Player_ID
    FROM Performance
    WHERE Match_ID IN (
        SELECT Match_ID FROM Match_Details WHERE Season_ID = 1
    )
);

-- Teams with more than 3 bowler
SELECT Team_ID, Team_Name
FROM Team
WHERE Team_ID IN (
    SELECT Team_ID
    FROM Player
    WHERE Role = 'Bowler'
    GROUP BY Team_ID
    HAVING COUNT(*) > 3
);

-- Players who played matches in 2024 season
SELECT Player_Name
FROM Player
WHERE Player_ID IN (
    SELECT Player_ID
    FROM Performance
    WHERE Match_ID IN (
        SELECT Match_ID FROM Match_Details WHERE Season_ID = 1
    )
);

-- Players older than the average player age
SELECT Player_Name, Age
FROM Player
WHERE Age > (SELECT AVG(Age) FROM Player);

## JOINS

SELECT Player.Player_Name,Team.Team_Name FROM PlayeR JOIN Team ON Player.Team_ID = Team.Team_ID;
SELECT Team.Team_Name,Sponsor.Sponsor_Name FROM TeaM JOIN Sponsor ON Team.Team_ID = Sponsor.Team_ID;
SELECT Match_Details.Match_ID, Match_Details.Venue, Team.Team_Name AS Winner FROM Match_Details JOIN Team ON Match_Details.Winner_Team_ID = Team.Team_ID;
SELECT Player.Player_Name, Performance.Runs_Scored, Performance.Wickets_Taken FROM Player JOIN Performance ON Player.Player_ID = Performance.Player_ID;

## VIEWS
CREATE VIEW Top_Scorers AS
SELECT P.Player_Name, SUM(Perf.Runs_Scored) AS Total_Runs
FROM Performance Perf
JOIN Player P ON Perf.Player_ID = P.Player_ID
GROUP BY P.Player_Name
ORDER BY Total_Runs DESC;

CREATE VIEW Match_Summary AS
SELECT M.Match_ID, M.Match_Date, V.Team_Name AS Winner, M.Venue
FROM Match_Details M
JOIN Team V ON M.Winner_Team_ID = V.Team_ID;

CREATE VIEW Team_Sponsors AS
SELECT T.Team_Name, S.Sponsor_Name
FROM Sponsor S
JOIN Team T ON S.Team_ID = T.Team_ID;

CREATE VIEW Bowler_Stats AS
SELECT P.Player_Name, SUM(Wickets_Taken) AS Total_Wickets
FROM Performance Perf
JOIN Player P ON Perf.Player_ID = P.Player_ID
WHERE P.Role = 'Bowler'
GROUP BY P.Player_Name
ORDER BY Total_Wickets DESC;