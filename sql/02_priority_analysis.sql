-- Customer Support Ticket Triage Analysis
-- Replace the table reference below with the BigQuery table created from the source CSV.

-- 1. Overall priority distribution
SELECT
  INITCAP(LOWER(TRIM(`Priority Hint`))) AS priority,
  COUNT(*) AS ticket_count,
  ROUND(100 * SAFE_DIVIDE(COUNT(*), SUM(COUNT(*)) OVER ()), 1) AS pct_of_tickets
FROM `your-project.your_dataset.support_tickets`
GROUP BY priority
ORDER BY
  CASE priority
    WHEN 'Urgent' THEN 1
    WHEN 'High' THEN 2
    WHEN 'Medium' THEN 3
    WHEN 'Low' THEN 4
    ELSE 5
  END;

-- 2. Priority by customer plan
SELECT
  TRIM(`Customer Plan`) AS customer_plan,
  INITCAP(LOWER(TRIM(`Priority Hint`))) AS priority,
  COUNT(*) AS ticket_count,
  ROUND(
    100 * SAFE_DIVIDE(
      COUNT(*),
      SUM(COUNT(*)) OVER (PARTITION BY TRIM(`Customer Plan`))
    ),
    1
  ) AS pct_within_plan
FROM `your-project.your_dataset.support_tickets`
GROUP BY customer_plan, priority
ORDER BY customer_plan, ticket_count DESC;

-- 3. Most common ticket subjects
SELECT
  TRIM(`Ticket Subject`) AS ticket_subject,
  COUNT(*) AS ticket_count,
  COUNTIF(UPPER(TRIM(`Priority Hint`)) IN ('URGENT', 'HIGH')) AS elevated_ticket_count,
  ROUND(
    100 * SAFE_DIVIDE(
      COUNTIF(UPPER(TRIM(`Priority Hint`)) IN ('URGENT', 'HIGH')),
      COUNT(*)
    ),
    1
  ) AS elevated_priority_pct
FROM `your-project.your_dataset.support_tickets`
GROUP BY ticket_subject
ORDER BY ticket_count DESC, ticket_subject
LIMIT 20;
