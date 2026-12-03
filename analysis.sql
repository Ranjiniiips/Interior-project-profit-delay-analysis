use hospital_analytics;
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    client_name VARCHAR(100),
    project_type VARCHAR(50),
    team_name VARCHAR(50),
    quotation_value INT,
    actual_cost INT,
    revisions INT,
    planned_days INT,
    actual_days INT
);
INSERT INTO projects VALUES
(1, 'Sharma', '2BHK', 'Sharma Team', 850000, 680000, 1, 45, 48),
(2, 'Priya', 'Kitchen', 'Prasad Team', 350000, 310000, 4, 20, 25),
(3, 'Verma', 'Office', 'Sharma Team', 1200000, 950000, 2, 60, 75),
(4, 'Anita', 'Villa', 'Prasad Team', 2500000, 2000000, 0, 90, 92),
(5, 'Rahul', '2BHK', 'Sharma Team', 900000, 780000, 3, 45, 58),
(6, 'Meena', 'Kitchen', 'Prasad Team', 400000, 350000, 2, 22, 24),
(7, 'Karan', 'Office', 'Prasad Team', 1100000, 880000, 1, 55, 58),
(8, 'Divya', '3BHK', 'Sharma Team', 1500000, 1250000, 5, 70, 90),
(9, 'Arjun', 'Kitchen', 'Sharma Team', 320000, 285000, 3, 18, 28),
(10, 'Sneha', '2BHK', 'Prasad Team', 820000, 650000, 0, 40, 42),
(11, 'Vikram', 'Villa', 'Sharma Team', 2800000, 2400000, 4, 100, 115),
(12, 'Pooja', 'Office', 'Prasad Team', 950000, 760000, 1, 50, 52),
(13, 'Nithin', 'Kitchen', 'Sharma Team', 380000, 335000, 2, 20, 27),
(14, 'Lakshmi', '3BHK', 'Prasad Team', 1400000, 1100000, 1, 65, 68),
(15, 'Aditya', '2BHK', 'Sharma Team', 880000, 740000, 3, 48, 60),
(16, 'Kavya', 'Kitchen', 'Prasad Team', 360000, 315000, 4, 19, 26),
(17, 'Manish', 'Office', 'Sharma Team', 1050000, 900000, 2, 58, 70),
(18, 'Ritu', 'Villa', 'Prasad Team', 2600000, 2100000, 1, 95, 98),
(19, 'Suresh', '3BHK', 'Sharma Team', 1350000, 1150000, 3, 68, 80),
(20, 'Geeta', '2BHK', 'Prasad Team', 860000, 690000, 0, 42, 45);

-- 1. Profit and Profit % for each project
SELECT 
    project_id, client_name, project_type, team_name,
    quotation_value - actual_cost AS profit,
    ROUND((quotation_value - actual_cost) * 100.0 / quotation_value, 2) AS profit_percent,
    actual_days - planned_days AS delay_days
FROM projects;

-- 2. Average Profit % by Project Type
SELECT 
    project_type,
    COUNT(*) AS total_projects,
    ROUND(AVG((quotation_value - actual_cost) * 100.0 / quotation_value), 2) AS avg_profit_percent
FROM projects
GROUP BY project_type
ORDER BY avg_profit_percent ASC;

-- 3. Average Delay by Team
SELECT 
    team_name,
    ROUND(AVG(actual_days - planned_days), 1) AS avg_delay_days,
    COUNT(*) AS total_projects
FROM projects
GROUP BY team_name;

-- 4. Profit by Revisions - This is your main finding
SELECT 
    revisions,
    COUNT(*) AS total_projects,
    ROUND(AVG((quotation_value - actual_cost) * 100.0 / quotation_value), 2) AS avg_profit_percent,
    ROUND(AVG(actual_days - planned_days), 1) AS avg_delay_days
FROM projects
GROUP BY revisions
ORDER BY revisions;

-- 5. RED / YELLOW / GREEN Risk Flag
SELECT 
    project_id, client_name, project_type, team_name, revisions,
    actual_days - planned_days AS delay_days,
    CASE 
        WHEN revisions > 3 AND (actual_days - planned_days) > 10 THEN 'RED - At Risk'
        WHEN revisions >= 2 OR (actual_days - planned_days) > 7 THEN 'YELLOW - Watch'
        ELSE 'GREEN - On Track'
    END AS risk_status
FROM projects
ORDER BY delay_days DESC;
