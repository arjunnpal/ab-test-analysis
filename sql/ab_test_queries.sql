-- SQL Queries for A/B Test Analysis

-- 1. Count users in each group
SELECT Group, COUNT(*) AS TotalUsers
FROM ab_test_data
GROUP BY Group;

-- 2. Average CTR per group
SELECT Group, AVG(Clicked*1.0/Visits) AS AvgCTR
FROM ab_test_data
GROUP BY Group;

-- 3. Conversion rate per group
SELECT Group, SUM(Clicked)*1.0/COUNT(*) AS ConversionRate
FROM ab_test_data
GROUP BY Group;

-- 4. Export this data and perform t-test in Python.
