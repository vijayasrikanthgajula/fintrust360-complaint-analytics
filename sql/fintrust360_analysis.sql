-- ============================================================================
-- FinTrust 360 — Financial Customer Complaints & Response Analytics
-- Author: Vijaya Srikanth Gajula
-- Dataset: customer_complaints (4,975 deduplicated complaint records)
-- Note: Open complaints are excluded when calculating timely response rates
--       and average response time (in days).
-- ============================================================================

-- 1. Total Complaints, Open vs. Closed Breakdown, and Overall SLA KPIs
SELECT
    COUNT(*) AS total_complaints,
    SUM(CASE WHEN response_status = 'Open' THEN 1 ELSE 0 END) AS open_complaints,
    SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END) AS closed_complaints,
    ROUND(
        SUM(CASE WHEN response_status = 'Closed' AND timely_response = 'Yes' THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END), 0), 2
    ) AS timely_response_rate_pct,
    ROUND(
        AVG(CASE WHEN response_status = 'Closed' THEN response_days END), 2
    ) AS avg_response_time_days
FROM customer_complaints;

-- 2. Monthly Complaint Trends (Volume, Closed Count, Timely %, Avg Response Days)
SELECT
    SUBSTR(date_received, 1, 7) AS year_month,
    COUNT(*) AS total_complaints,
    SUM(CASE WHEN response_status = 'Open' THEN 1 ELSE 0 END) AS open_complaints,
    SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END) AS closed_complaints,
    ROUND(
        SUM(CASE WHEN response_status = 'Closed' AND timely_response = 'Yes' THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END), 0), 2
    ) AS timely_response_rate_pct,
    ROUND(AVG(CASE WHEN response_status = 'Closed' THEN response_days END), 2) AS avg_response_days
FROM customer_complaints
GROUP BY SUBSTR(date_received, 1, 7)
ORDER BY year_month;

-- 3. Complaints & Response SLA by Financial Product
SELECT
    financial_product,
    COUNT(*) AS total_complaints,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_complaints), 2) AS share_of_total_pct,
    SUM(CASE WHEN response_status = 'Open' THEN 1 ELSE 0 END) AS open_complaints,
    SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END) AS closed_complaints,
    ROUND(
        SUM(CASE WHEN response_status = 'Closed' AND timely_response = 'Yes' THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END), 0), 2
    ) AS timely_response_rate_pct,
    ROUND(AVG(CASE WHEN response_status = 'Closed' THEN response_days END), 2) AS avg_response_days
FROM customer_complaints
GROUP BY financial_product
ORDER BY total_complaints DESC;

-- 4. Most Frequently Reported Customer Issues (Top 10 Issue Categories)
SELECT
    issue_category,
    COUNT(*) AS total_complaints,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_complaints), 2) AS share_of_total_pct,
    SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END) AS closed_complaints,
    ROUND(
        SUM(CASE WHEN response_status = 'Closed' AND timely_response = 'Yes' THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END), 0), 2
    ) AS timely_response_rate_pct,
    ROUND(AVG(CASE WHEN response_status = 'Closed' THEN response_days END), 2) AS avg_response_days
FROM customer_complaints
GROUP BY issue_category
ORDER BY total_complaints DESC
LIMIT 10;

-- 5. Complaints & Operational Performance by Company
SELECT
    company_name,
    COUNT(*) AS total_complaints,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_complaints), 2) AS share_of_total_pct,
    SUM(CASE WHEN response_status = 'Open' THEN 1 ELSE 0 END) AS open_complaints,
    SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END) AS closed_complaints,
    ROUND(
        SUM(CASE WHEN response_status = 'Closed' AND timely_response = 'Yes' THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END), 0), 2
    ) AS timely_response_rate_pct,
    ROUND(AVG(CASE WHEN response_status = 'Closed' THEN response_days END), 2) AS avg_response_days
FROM customer_complaints
GROUP BY company_name
ORDER BY timely_response_rate_pct DESC;

-- 6. Complaints & SLA Metrics by Customer State
SELECT
    state,
    COUNT(*) AS total_complaints,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_complaints), 2) AS share_of_total_pct,
    SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END) AS closed_complaints,
    ROUND(
        SUM(CASE WHEN response_status = 'Closed' AND timely_response = 'Yes' THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END), 0), 2
    ) AS timely_response_rate_pct,
    ROUND(AVG(CASE WHEN response_status = 'Closed' THEN response_days END), 2) AS avg_response_days
FROM customer_complaints
GROUP BY state
ORDER BY total_complaints DESC;

-- 7. Timely-Response Percentages by Company & Financial Product Matrix
SELECT
    company_name,
    financial_product,
    COUNT(*) AS closed_complaints,
    SUM(CASE WHEN timely_response = 'Yes' THEN 1 ELSE 0 END) AS timely_closed,
    ROUND(SUM(CASE WHEN timely_response = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS timely_response_pct,
    ROUND(AVG(response_days), 2) AS avg_response_days
FROM customer_complaints
WHERE response_status = 'Closed'
GROUP BY company_name, financial_product
ORDER BY company_name, timely_response_pct ASC;

-- 8. Average Response Time & Resolution Outcome Distribution (Closed Complaints)
SELECT
    company_response,
    COUNT(*) AS closed_complaints,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_complaints WHERE response_status = 'Closed'), 2) AS pct_of_closed,
    ROUND(AVG(response_days), 2) AS avg_response_days,
    MIN(response_days) AS min_days,
    MAX(response_days) AS max_days
FROM customer_complaints
WHERE response_status = 'Closed'
GROUP BY company_response
ORDER BY closed_complaints DESC;

-- 9. Submission Channel Efficiency (Volume, Timely %, and Turnaround Time)
SELECT
    submission_channel,
    COUNT(*) AS total_complaints,
    SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END) AS closed_complaints,
    ROUND(
        SUM(CASE WHEN response_status = 'Closed' AND timely_response = 'Yes' THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN response_status = 'Closed' THEN 1 ELSE 0 END), 0), 2
    ) AS timely_response_rate_pct,
    ROUND(AVG(CASE WHEN response_status = 'Closed' THEN response_days END), 2) AS avg_response_days
FROM customer_complaints
GROUP BY submission_channel
ORDER BY total_complaints DESC;

-- 10. SLA Breach Analysis (Closed Complaints Exceeding 15-Day Response Due Date)
SELECT
    financial_product,
    company_name,
    COUNT(*) AS late_closed_complaints,
    ROUND(AVG(response_days - 15), 2) AS avg_days_overdue
FROM customer_complaints
WHERE response_status = 'Closed' AND timely_response = 'No'
GROUP BY financial_product, company_name
ORDER BY late_closed_complaints DESC
LIMIT 12;
