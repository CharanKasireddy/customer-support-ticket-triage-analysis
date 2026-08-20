# Customer Support Ticket Triage Analysis

> Business-analysis project using Google Sheets, BigQuery, and Tableau

## Executive summary

Analyzed **1,000 synthetic customer-support tickets** to design a clearer, more consistent ticket-triage workflow. The analysis found that **247 tickets (24.7%)** were marked Urgent and **259** were marked High priority, indicating that nearly half of the queue required elevated handling.

**Recommendation:** use a tiered operating model—immediate escalation for Urgent tickets, accelerated routing for High tickets, and structured self-service or standard queues for lower-priority requests.

## Business question

How can a support operation prioritize and route incoming tickets more consistently using priority, customer plan, and recurring ticket-subject patterns?

## Tools and skills demonstrated

| Tool | How it was used |
|---|---|
| Google Sheets | Preserved source data, completed data-quality checks, and built formula-driven KPI tables |
| Google BigQuery | Created an external table and performed selective aggregations |
| Tableau | Structured the analysis for visual reporting and stakeholder review |
| Business analysis | Documented workflow, summarized findings, and translated patterns into routing recommendations |

## Dataset

The analysis uses **1,000 synthetic support tickets** from Datablist. Core fields include Ticket ID, Customer Plan, Ticket Subject, Ticket Text, and Priority Hint.

Because the dataset is synthetic and does not contain resolution status, response time, or CSAT, this project demonstrates an analytical and operational-design workflow—not actual support-team performance.

## Analytical workflow

1. **Preserve the raw source.** Retained the original data before any transformations.
2. **Validate data quality.** Checked row count, missing Ticket IDs, duplicate IDs, Customer Plan completeness, and Priority Hint completeness.
3. **Create accessible summaries.** Built KPI tables and priority-by-plan views in Google Sheets.
4. **Aggregate with SQL.** Used BigQuery to summarize ticket volume and priority patterns.
5. **Translate analysis into action.** Defined routing, escalation, and knowledge-base recommendations tied to the observed priority mix.

## Key findings

| Metric | Result | Business implication |
|---|---:|---|
| Tickets analyzed | 1,000 | Sufficient sample for a workflow demonstration |
| Urgent tickets | 247 (24.7%) | Needs a dedicated, immediate escalation path |
| High-priority tickets | 259 | Requires faster routing than standard tickets |
| Largest priority category | High | The operating model should explicitly protect capacity for high-impact work |

## Recommendations

1. **Create an immediate escalation queue for Urgent tickets.** Route these tickets to an owner with a defined response expectation.
2. **Use priority-based routing rules.** Separate Urgent/High tickets from Medium/Low tickets so high-impact cases receive earlier attention.
3. **Turn recurring subjects into self-service improvements.** Use subject patterns to identify candidates for help-center articles, guided intake forms, or automation rules.
4. **Add operational fields in a future dataset.** Resolution time, first-response time, owner, status, and CSAT would enable queue-performance and service-level analysis.

## Limitations

- The data is synthetic and should not be interpreted as real customer behavior.
- The dataset lacks timestamps, resolution status, first-response time, and CSAT.
- The analysis identifies workflow opportunities; it does not quantify service-level improvement or causation.

## Source

[Datablist sample CSV files](https://www.datablist.com/learn/csv/download-sample-csv-files)
