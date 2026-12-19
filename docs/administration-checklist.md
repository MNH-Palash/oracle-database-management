# Oracle Database Administration Checklist

Use as a planning aid. Mark items complete only after reviewing evidence from the relevant environment.

## Instance and availability
- [ ] Confirm database and listener availability through approved monitoring.
- [ ] Review alert logs and diagnostic messages.
- [ ] Monitor capacity and storage trends.
- [ ] Maintain an inventory of instances, owners, and dependencies.

## Accounts and access
- [ ] Review accounts and assigned privileges.
- [ ] Disable accounts no longer required, following approval.
- [ ] Restrict administrative privileges to authorized personnel.
- [ ] Review authentication policies.
- [ ] Protect connection details and credentials.

## Storage and objects
- [ ] Monitor tablespace and datafile utilization.
- [ ] Review growth and capacity forecasts.
- [ ] Investigate invalid objects.
- [ ] Review schema ownership and object privileges.
- [ ] Maintain change records for schema modifications.

## Backup and recovery
- [ ] Monitor backup completion and investigate failures.
- [ ] Protect backup media and repository access.
- [ ] Verify backup integrity according to policy.
- [ ] Perform documented restore/recovery tests.
- [ ] Keep recovery procedures current.

## Performance and governance
- [ ] Review workload and response-time trends.
- [ ] Inspect execution plans before recommending query/index changes.
- [ ] Check blocking sessions and resource contention.
- [ ] Maintain change approvals and incident records.
- [ ] Review operational procedures periodically.
