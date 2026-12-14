-- Q1
SELECT
    circle,
    COUNT(*) AS subscriber_count,
    SUM(churned) AS churned_subscribers
FROM subscribers
GROUP BY circle
ORDER BY circle;

-- Q2
SELECT
    circle,
    COUNT(*) AS subscriber_count,
    SUM(churned) AS churned_subscribers
FROM subscribers
GROUP BY circle
ORDER BY circle;

-- Q3
let 
    Source = MySQL.Database(
        "localhost",
        "recharge_usage_db"
    ),
    subscribers = Source{[Schema="recharge_usage_db", Item="subscribers"]}[Data],
    FilteredRows = Table.SelectRows(
        subscribers,
        each [circle] = selected_circle
    )
in
    FilteredRows;
    
-- Q4 

USE recharge_usage_db;

INSERT IGNORE INTO subscribers
(
    subscriber_id,
    circle,
    plan_inr,
    data_gb_used,
    recharge_date,
    churned
)
VALUES
('S0201', 'Gujarat',      239, 12.5, '2026-10-01', 0),
('S0202', 'Maharashtra',  299, 25.0, '2026-10-03', 1),
('S0203', 'Rajasthan',    149,  8.5, '2026-10-05', 0),
('S0204', 'MP',           479, 35.0, '2026-10-07', 0),
('S0205', 'Gujarat',      719, 48.5, '2026-10-09', 1),
('S0206', 'Maharashtra',  239, 18.0, '2026-10-11', 0),
('S0207', 'Rajasthan',    299, 22.5, '2026-10-13', 0),
('S0208', 'MP',           149,  5.0, '2026-10-15', 1),
('S0209', 'Gujarat',      479, 40.0, '2026-10-17', 0),
('S0210', 'Maharashtra',  719, 55.5, '2026-10-19', 0),
('S0211', 'Rajasthan',    239, 15.0, '2026-10-21', 1),
('S0212', 'MP',           299, 28.5, '2026-10-23', 0),
('S0213', 'Gujarat',      149,  6.5, '2026-10-25', 0),
('S0214', 'Maharashtra',  479, 38.0, '2026-10-27', 1),
('S0215', 'Rajasthan',    719, 52.0, '2026-10-29', 0),
('S0216', 'MP',           239, 17.5, '2026-10-30', 0),
('S0217', 'Gujarat',      299, 24.0, '2026-10-31', 1),
('S0218', 'Maharashtra',  149,  9.5, '2026-10-28', 0),
('S0219', 'Rajasthan',   479, 43.5, '2026-10-26', 0),
('S0220', 'MP',           719, 58.0, '2026-10-24', 1);

-- Verify total subscribers
SELECT COUNT(*) AS total_subscribers
FROM subscribers;

-- Verify the newly inserted subscribers
SELECT *
FROM subscribers
WHERE subscriber_id BETWEEN 'S0201' AND 'S0220'
ORDER BY subscriber_id;
    
    
    

