# Customer Support Ticket Triage Analysis

## Business task
Identify how a support operation can prioritize and route incoming tickets more consistently using ticket priority, customer plan, and recurring subject patterns.

## Tools
Google Sheets • BigQuery • Tableau

## Dataset
1,000 synthetic support tickets from Datablist. Fields include Ticket ID, Customer Plan, Ticket Subject, Ticket Text, and Priority Hint. Results demonstrate an analytical workflow and are not real operational performance.

## Process
1. Imported and preserved raw data in Google Sheets.
2. Checked row count, missing IDs, duplicate IDs, customer-plan completeness, and priority-hint completeness.
3. Built formula-driven KPIs and plan/priority tables.
4. Created a BigQuery external table from the Google Sheet and used selective aggregation queries.

## Findings
- 1,000 tickets were analyzed.
- 247 tickets (24.7%) were Urgent and 259 were High priority.
- High was the largest priority category.

## Recommendations
1. Route Urgent tickets to an immediate escalation queue.
2. Apply distinct routing rules to Urgent/High versus Medium/Low tickets.
3. Turn recurring subjects into help-center articles, guided intake, or automation rules.

## Limitation
The dataset has no resolution-status, response-time, or CSAT field; this project does not claim service-level or satisfaction results.

Source: https://www.datablist.com/learn/csv/download-sample-csv-files
