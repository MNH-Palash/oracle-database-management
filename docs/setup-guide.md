# Setup Guide

## Requirements
- An authorized Oracle Database test instance.
- A dedicated development schema/user.
- SQL*Plus, Oracle SQL Developer, or Toad.
- Permission to create tables, sequences, and indexes in the test schema.

The scripts are written with Oracle 10g-era compatibility in mind. Exact behavior depends on database configuration and privileges.

## Recommended execution order
1. Review `sql/01_schema.sql`.
2. Connect to the approved test schema.
3. Execute the schema script.
4. Review and execute `sql/02_sample_data.sql`.
5. Run read-only examples in `sql/03_operational_queries.sql`.
6. Run `sql/05_validation.sql`.
7. Review `sql/04_index_examples.sql` separately before creating indexes.

In SQL*Plus, from a connected session, a typical script command is `@sql/01_schema.sql`. In Toad or another graphical client, open the script, confirm the active connection/schema, review statements, and execute only in a development environment.

## Cleanup
The schema script creates objects and intentionally does not include an automatic destructive reset. Inspect dependencies and remove demo objects manually only in the test schema using an approved process.

## Troubleshooting
- `ORA-00942`: confirm object existence and privileges.
- `ORA-00001`: check duplicate values violating a key.
- `ORA-02291` / `ORA-02292`: check parent/child relationships.
- Sequence errors: confirm sequence existence and permissions.
