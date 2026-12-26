-- Business Operations & Data Quality Analyzer
-- Query 1: Count all work orders
SELECT COUNT(*) AS total_work_orders
FROM work_orders;

-- Query 2: Calculate average actual hours by department
SELECT department,
       AVG(actual_hours) AS average_actual_hours
FROM work_orders
GROUP BY department;

-- Query 3: Count defects by department
SELECT department,
       SUM(defects) AS total_defects
FROM work_orders
GROUP BY department
ORDER BY total_defects DESC;
