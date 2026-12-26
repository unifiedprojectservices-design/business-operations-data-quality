-- Business Operations & Data Quality Analyzer
-- Query 1: Count all work orders
SELECT COUNT(*) AS total_work_orders
FROM 'work_orders.csv';

-- Query 2: Calculate average actual hours by department
SELECT department,
       AVG(actual_hours) AS average_actual_hours
FROM 'work_orders.csv'
GROUP BY department;

-- Query 3: Count defects by department
SELECT department,
       SUM(defects) AS total_defects
FROM 'work_orders.csv'
GROUP BY department
ORDER BY total_defects DESC;

-- Query 4: Calculate defects per work order by department
-- Adjusts total defects for the number of work orders

SELECT department,
       COUNT(*) AS total_work_orders,
       SUM(defects) AS total_defects,
       ROUND(
           SUM(defects) * 1.0 / COUNT(*), 2
       ) AS defects_per_work_order
FROM 'work_orders.csv'
GROUP BY department
ORDER BY defects_per_work_order DESC;

-- Query 5: Analyze planned vs. actual labor hours by department
SELECT department,
       SUM(planned_hours) AS total_planned_hours,
       SUM(actual_hours) AS total_actual_hours,
       SUM(actual_hours) - SUM(planned_hours) AS hours_variance,
       ROUND(
           (SUM(actual_hours) - SUM(planned_hours))
           * 100.0 / NULLIF(SUM(planned_hours), 0), 2
       ) AS variance_percent
FROM 'work_orders.csv'
GROUP BY department
ORDER BY variance_percent DESC;

-- Query 6: Check original data for duplicate work-order IDs
SELECT work_order_id,
       COUNT(*) AS occurrence_count
FROM 'work_orders.csv'
GROUP BY work_order_id
HAVING COUNT(*) > 1;

-- Query 7: Verify duplicate detection with an intentional duplicate
-- Expected result: work_order_id 1002, occurrence_count 2
WITH test_data AS (
    SELECT work_order_id
    FROM 'work_orders.csv'
    UNION ALL
    SELECT 1002 AS work_order_id
)
SELECT work_order_id,
       COUNT(*) AS occurrence_count
FROM test_data
GROUP BY work_order_id
HAVING COUNT(*) > 1;

-- Query 8: Check for missing required values
SELECT *
FROM 'work_orders.csv'
WHERE work_order_id IS NULL
   OR department IS NULL
   OR planned_hours IS NULL
   OR actual_hours IS NULL
   OR cost IS NULL
   OR status IS NULL
   OR defects IS NULL;

-- Query 9: Verify missing department detection
-- Expected: work_order_id 1011, department NULL
WITH test_data AS (
    SELECT work_order_id, department
    FROM 'work_orders.csv'
    UNION ALL
    SELECT 1011 AS work_order_id,
           NULL AS department
)
SELECT work_order_id, department
FROM test_data
WHERE department IS NULL;

-- Query 10: Detect invalid negative numerical values
SELECT *
FROM 'work_orders.csv'
WHERE planned_hours < 0
   OR actual_hours < 0
   OR cost < 0
   OR defects < 0;

-- Query 11: Verify detection of negative labor hours
-- Expected result: work_order_id 1012, actual_hours -5
WITH test_data AS (
    SELECT work_order_id, actual_hours
    FROM 'work_orders.csv'

    UNION ALL

    SELECT 1012 AS work_order_id,
           -5 AS actual_hours
)
SELECT work_order_id, actual_hours
FROM test_data
WHERE actual_hours < 0;
