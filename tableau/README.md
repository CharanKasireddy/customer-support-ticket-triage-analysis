# Tableau dashboard specification

## Recommended dashboard

**Title:** Customer Support Ticket Triage Overview

### KPI cards

- Total tickets
- Urgent tickets and percentage
- High-priority tickets and percentage
- Elevated-priority rate

### Required views

1. **Priority distribution:** horizontal bars ordered Urgent, High, Medium, Low.
2. **Priority by customer plan:** stacked bars showing each plan's priority mix.
3. **Top ticket subjects:** sorted bars with an elevated-priority percentage label.
4. **Routing recommendation panel:** concise operating actions tied to the selected segment.

### Filters

- Customer Plan
- Priority Hint
- Ticket Subject

### QA requirements

- Totals must reconcile to 1,000 tickets.
- Percentages must use the correct denominator.
- Priority colors must remain consistent across all views.
- The dashboard must label the dataset as synthetic.
- Do not display response-time, resolution-time, SLA, or CSAT metrics because those fields are absent.
