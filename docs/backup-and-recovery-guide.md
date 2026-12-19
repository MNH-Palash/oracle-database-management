# Backup and Recovery Guide

## Purpose
This guide outlines backup and recovery planning considerations. It is not a configured backup job or proof of a completed recovery test.

## Planning requirements
- Identify critical databases, schemas, services, and owners.
- Establish RTO and RPO with business service owners.
- Select backup methods appropriate to database size, recovery needs, Oracle version, and configuration.
- Define frequency, retention, encryption, isolated/off-site copies, and access controls.
- Document responsibilities and recovery dependencies.

## Operational controls
- Monitor backup completion and investigate failures.
- Protect backup catalogs, media, and credentials.
- Restrict backup administration access.
- Retain logs according to policy.
- Test restoration in an isolated environment.
- Record actual recovery duration and data-loss point.

## Oracle RMAN
Recovery Manager (RMAN) is Oracle's backup and recovery utility. Capabilities and syntax depend on the installed release and configuration. For Oracle 10g, consult documentation for the exact release and confirm archive-log mode, control-file handling, retention policy, and storage configuration.

This repository intentionally does not provide a ready-to-run production RMAN job. Commands must be designed and tested for the target environment by an authorized DBA.

## Recovery exercise record
| Field | Details |
|---|---|
| Exercise reference | To be assigned |
| Database/environment | To be recorded |
| Scenario | To be recorded |
| Approved RTO/RPO | Service-owner values |
| Recovery point | Restricted reference |
| Start/completion | Actual values |
| Data validation | Checks performed |
| Result | Pass/partial/fail after evaluation |
| Issues/actions | Owners and due dates |

Never test recovery by overwriting production data. Use an isolated environment and obtain authorization.
