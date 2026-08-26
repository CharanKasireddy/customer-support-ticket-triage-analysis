# Methodology

## Scope

This project demonstrates data-quality, KPI, and process-design methods using 1,000 synthetic customer-support tickets. It does not evaluate a real support team's performance.

## Workflow

1. Preserve the original CSV in a read-only source tab or controlled table.
2. Standardize field names and trim categorical values.
3. Validate expected row count, Ticket ID completeness, duplicate IDs, plan completeness, and allowed priority values.
4. Aggregate tickets by priority, customer plan, and ticket subject.
5. Calculate each priority's share of the total and elevated-priority share within segments.
6. Translate observed patterns into routing, escalation, knowledge-base, and data-collection recommendations.
7. Document limitations before presenting findings.

## KPI definitions

- **Ticket volume:** count of Ticket IDs.
- **Priority share:** tickets in a priority divided by all tickets.
- **Elevated-priority tickets:** records labeled Urgent or High.
- **Elevated-priority rate:** Urgent and High tickets divided by all tickets in the relevant segment.
- **Recurring subject volume:** count of tickets grouped by normalized Ticket Subject.

## Validation

The SQL workflow checks expected row count, missing Ticket IDs, duplicate Ticket IDs, missing plans, missing priorities, and priorities outside the allowed set.

## Interpretation guardrails

The priority labels originate in a synthetic dataset. No causal claims, productivity conclusions, service-level measurements, or customer-experience conclusions should be made without real timestamps, resolution outcomes, and CSAT.
