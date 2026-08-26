# Data dictionary

| Field | Type | Definition | Analytical use |
|---|---|---|---|
| Ticket ID | String or integer | Unique identifier for a support request | Row-level key and duplicate validation |
| Customer Plan | String | Customer's service or subscription tier | Segmenting demand and priority mix |
| Ticket Subject | String | Short category or summary of the request | Identifying recurring issues and self-service opportunities |
| Ticket Text | String | Free-text description of the request | Context for future text classification; not used for automated claims here |
| Priority Hint | String | Synthetic priority label: Urgent, High, Medium, or Low | Queue segmentation and escalation design |

## Required future fields

A production analysis should also capture created timestamp, first-response timestamp, resolution timestamp, status, assigned owner, channel, escalation flag, reopen flag, and CSAT.
