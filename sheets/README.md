# Google Sheets workflow

1. Import the source CSV into a tab named `Raw_Data` and do not overwrite it.
2. Create a `Clean_Data` tab with standardized headers and trimmed categorical fields.
3. Apply data validation to Priority Hint using Urgent, High, Medium, and Low.
4. Use conditional formatting to flag missing Ticket IDs, duplicates, and blank required fields.
5. Create PivotTables for priority distribution, priority by customer plan, and top ticket subjects.
6. Reconcile PivotTable totals to the 1,000-row source.
7. Export dashboard-ready summaries after completing the quality checks.

## Suggested validation formulas

- Missing Ticket ID: `=COUNTBLANK(A2:A)`
- Duplicate Ticket IDs: `=COUNTIF(A:A,A2)>1`
- Missing plan: `=COUNTBLANK(B2:B)`
- Invalid priority: `=COUNTIF({"Urgent","High","Medium","Low"},E2)=0`

Record each cleaning action in a `Process_Log` tab with date, field, issue, action, and verification result.
