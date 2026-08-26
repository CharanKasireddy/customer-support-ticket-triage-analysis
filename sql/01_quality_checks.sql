-- Customer Support Ticket Triage Analysis
-- Replace the table reference below with the BigQuery table created from the source CSV.

DECLARE expected_rows INT64 DEFAULT 1000;

WITH quality AS (
  SELECT
    COUNT(*) AS row_count,
    COUNTIF(`Ticket ID` IS NULL OR TRIM(CAST(`Ticket ID` AS STRING)) = '') AS missing_ticket_ids,
    COUNT(*) - COUNT(DISTINCT CAST(`Ticket ID` AS STRING)) AS duplicate_ticket_ids,
    COUNTIF(`Customer Plan` IS NULL OR TRIM(`Customer Plan`) = '') AS missing_customer_plans,
    COUNTIF(`Priority Hint` IS NULL OR TRIM(`Priority Hint`) = '') AS missing_priorities,
    COUNTIF(UPPER(TRIM(`Priority Hint`)) NOT IN ('URGENT', 'HIGH', 'MEDIUM', 'LOW')) AS invalid_priorities
  FROM `your-project.your_dataset.support_tickets`
)
SELECT * FROM quality;

ASSERT (
  SELECT COUNT(*)
  FROM `your-project.your_dataset.support_tickets`
) = expected_rows AS 'Unexpected source row count';

ASSERT (
  SELECT COUNT(*) - COUNT(DISTINCT CAST(`Ticket ID` AS STRING))
  FROM `your-project.your_dataset.support_tickets`
) = 0 AS 'Duplicate Ticket IDs detected';

ASSERT (
  SELECT COUNTIF(`Ticket ID` IS NULL OR TRIM(CAST(`Ticket ID` AS STRING)) = '')
  FROM `your-project.your_dataset.support_tickets`
) = 0 AS 'Missing Ticket IDs detected';
