# Database Performance Review Guide

## Objective
A measured approach to investigating database performance. Adding an index or changing a query does not automatically improve performance.

## Investigation sequence
1. Confirm the symptom, affected users/service, and time window.
2. Determine whether the issue is database-wide or workload-specific.
3. Review monitoring, alert logs, and workload history.
4. Identify relevant SQL and inspect execution plans.
5. Check statistics freshness and data-volume assumptions.
6. Examine waits, blocking, resource pressure, and storage latency using authorized tools.
7. Test one proposed change at a time in a non-production environment.
8. Compare measurements and document the result.

## Query review principles
- Select only required columns.
- Use appropriate filtering and join predicates.
- Check data types and join conditions.
- Use bind variables where appropriate.
- Validate results after query rewrites.

## Index considerations
Indexes can improve some reads but add storage and write-maintenance overhead. Confirm query patterns, selectivity, existing indexes, execution plans, and insert/update/delete impact. Test with representative data and obtain change approval.

## Evidence record
| Field | Record |
|---|---|
| Environment | Authorized environment |
| Issue and impact | Observed symptom |
| Time window | Date/time/time zone |
| SQL reference | Approved identifier |
| Baseline | Measured value |
| Finding | Evidence-based observation |
| Proposed change | Change and rationale |
| Test result | Measured result |
| Owner / approval | Responsible person |
| Follow-up | Monitoring date |

Do not publish confidential SQL, customer data, credentials, or sensitive business logic.
