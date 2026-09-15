# Customer Support Ticket Triage Analysis

> Business-analysis workflow using Google Sheets, BigQuery, and Tableau

**Recruiter quick view:** [Run the quality checks](sql/01_quality_checks.sql) · [Review the KPI analysis](sql/02_priority_analysis.sql) · [Read the methodology](docs/methodology.md) · [Review the dashboard specification](tableau/README.md)

## Executive summary

Analyzed **1,000 synthetic customer-support tickets** to design a clearer triage workflow. The dataset contained **247 Urgent tickets (24.7%)** and **259 High-priority tickets**, meaning **506 cases (50.6%)** required elevated handling.

**Recommendation:** use immediate escalation for Urgent tickets, accelerated routing for High-priority tickets, and standard or self-service queues for lower-priority requests.

## Business question

How can a support operation prioritize and route incoming tickets more consistently using priority, customer plan, and recurring ticket-subject patterns?

## Repository contents

| Path | Purpose |
|---|---|
| [`sql/01_quality_checks.sql`](sql/01_quality_checks.sql) | Validates row count, IDs, duplicates, missing values, and priority categories |
| [`sql/02_priority_analysis.sql`](sql/02_priority_analysis.sql) | Produces priority, plan, and subject-level KPI tables |
| [`docs/data_dictionary.md`](docs/data_dictionary.md) | Defines the source fields and analytical use |
| [`docs/methodology.md`](docs/methodology.md) | Documents the workflow, metric definitions, assumptions, and limitations |
| [`tableau/README.md`](tableau/README.md) | Defines the dashboard design and required views |
| [`sheets/README.md`](sheets/README.md) | Documents spreadsheet cleaning and validation steps |

## Tools and skills demonstrated

| Tool | How it was used |
|---|---|
| Google Sheets | Preserved source data, validated records, and built formula-driven KPI summaries |
| BigQuery | Performed repeatable quality checks and priority, plan, and subject aggregations |
| Tableau | Designed an executive triage dashboard specification |
| Business analysis | Defined requirements, KPI logic, escalation rules, process improvements, and limitations |

## Key findings

| Metric | Result | Business implication |
|---|---:|---|
| Tickets analyzed | 1,000 | Supports a workflow demonstration |
| Urgent tickets | 247 (24.7%) | Requires an immediate escalation path |
| High-priority tickets | 259 | Requires faster routing than standard tickets |
| Urgent + High | 506 (50.6%) | Elevated work represents approximately half of the queue |

## Recommendations

1. Route Urgent tickets to a dedicated owner with a defined response expectation.
2. Separate Urgent and High-priority tickets from standard queues.
3. Use recurring subjects to prioritize knowledge-base articles and guided intake forms.
4. Add timestamps, owner, status, resolution time, first-response time, and CSAT to future data collection.
5. Review priority calibration regularly because excessive Urgent and High classifications can reduce the value of the triage system.

## Reproduce the SQL analysis

1. Download the synthetic customer-support CSV from the [documented source](https://www.datablist.com/learn/csv/download-sample-csv-files).
2. Load it into BigQuery.
3. Replace the placeholder table reference in each SQL file with the created table.
4. Run `01_quality_checks.sql` before using the analytical outputs.
5. Run `02_priority_analysis.sql` to generate dashboard-ready summaries.

## Limitations

- The dataset is synthetic and does not represent an operating support organization.
- It lacks timestamps, owner, status, response time, resolution time, and CSAT.
- Recommendations demonstrate an analytical and process-design approach; they do not measure service-level improvement or establish causation.
- Source data is not redistributed in this repository; use the source link to obtain a fresh copy.

## Source

[Datablist sample CSV files](https://www.datablist.com/learn/csv/download-sample-csv-files)
