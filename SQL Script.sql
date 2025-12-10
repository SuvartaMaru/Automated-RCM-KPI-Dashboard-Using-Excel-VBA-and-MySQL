CREATE DATABASE RCM_Automation;
USE RCM_Automation;

CREATE TABLE claims (
    claim_id INT AUTO_INCREMENT PRIMARY KEY,
    claim_date DATE,
    patient_name VARCHAR(100),
    payer_name VARCHAR(100),
    billed_amount DECIMAL(10,2),
    collected_amount DECIMAL(10,2),
    status VARCHAR(50),     -- Paid / Denied / Pending / Resubmitted
    denial_reason VARCHAR(200)
);

INSERT INTO claims (claim_date, patient_name, payer_name, billed_amount, collected_amount, status, denial_reason) VALUES
('2025-01-02', 'John Smith', 'Aetna', 1450, 1450, 'Paid', NULL),
('2025-01-02', 'Priya Shah', 'United Health', 2100, 0, 'Denied', 'Missing Documentation'),
('2025-01-03', 'Amit Patel', 'Cigna', 1750, 1750, 'Paid', NULL),
('2025-01-03', 'Neha Sharma', 'Medicare', 1950, 1000, 'Partial Paid', 'Allowed Less'),
('2025-01-04', 'David Clark', 'Blue Cross', 2600, 2600, 'Paid', NULL),
('2025-01-04', 'Sara Lee', 'Aetna', 1400, 0, 'Denied', 'Eligibility Issue'),
('2025-01-05', 'Rahul Verma', 'Medicare', 2100, 2100, 'Paid', NULL),
('2025-01-06', 'Amit Patel', 'United Health', 1600, 1600, 'Paid', NULL),
('2025-01-06', 'John Smith', 'Blue Cross', 2400, 0, 'Denied', 'Coding Error'),
('2025-01-07', 'Priya Shah', 'Cigna', 2000, 1950, 'Partial Paid', 'Allowed Less'),
('2025-01-07', 'David Clark', 'Medicare', 2500, 2500, 'Paid', NULL),
('2025-01-07', 'Neha Sharma', 'Aetna', 1800, 0, 'Denied', 'Authorization Required'),
('2025-01-08', 'Sara Lee', 'Cigna', 1950, 1950, 'Paid', NULL),
('2025-01-08', 'Rahul Verma', 'Blue Cross', 2300, 2300, 'Paid', NULL),
('2025-01-09', 'Amit Patel', 'United Health', 1650, 0, 'Denied', 'Invalid NPI'),
('2025-01-09', 'John Smith', 'Medicare', 2100, 2100, 'Paid', NULL),
('2025-01-10', 'Neha Sharma', 'Aetna', 1400, 1390, 'Partial Paid', 'Allowed Less'),
('2025-01-10', 'Sara Lee', 'Blue Cross', 2500, 0, 'Denied', 'Claim Filed Late'),
('2025-01-10', 'Priya Shah', 'United Health', 1600, 1600, 'Paid', NULL),
('2025-01-11', 'Rahul Verma', 'Aetna', 1550, 1550, 'Paid', NULL),
('2025-01-11', 'David Clark', 'Medicare', 2200, 0, 'Denied', 'Insurance Expired'),
('2025-01-11', 'Amit Patel', 'Cigna', 1700, 0, 'Denied', 'Coding Error');

SELECT 
    COUNT(*) AS Total_Claims,
    SUM(CASE WHEN status = 'Paid' THEN 1 ELSE 0 END) AS Clean_Claims,
    (SUM(CASE WHEN status = 'Paid' THEN 1 ELSE 0 END) / COUNT(*))*100 AS Clean_Claim_Rate
FROM claims;

SELECT 
    (SUM(CASE WHEN status = 'Denied' THEN 1 ELSE 0 END) / COUNT(*))*100 AS Denial_Rate
FROM claims;

SELECT
    SUM(collected_amount)/SUM(billed_amount) * 100 AS Collection_Efficiency
FROM claims;

SELECT denial_reason, COUNT(*) AS Count
FROM claims
WHERE status = 'Denied'
GROUP BY denial_reason;

SELECT payer_name, SUM(collected_amount) AS Total_Collected
FROM claims
GROUP BY payer_name
ORDER BY Total_Collected DESC;

SELECT DATE_FORMAT(claim_date,'%Y-%m') AS Month, SUM(collected_amount) AS Total_Collected
FROM claims
GROUP BY Month;