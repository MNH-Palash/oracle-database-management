# Oracle Database Management Portfolio

A practical portfolio demonstrating relational database design, Oracle SQL, administration concepts, performance review, backup planning, and recovery documentation.

## Scope
Examples use a small fictional operations database and align with the technologies listed in the portfolio owner's résumé: Oracle Database (including Oracle 10g), SQL, and Toad.

**Important:** Core SQL examples use Oracle 10g-era compatible syntax. Review and test scripts only in an authorized, non-production schema. This repository contains no employer data, credentials, production exports, or live database connection.

## Contents
- `docs/database-design.md` — entities, relationships, and integrity
- `docs/setup-guide.md` — safe setup and execution order
- `docs/administration-checklist.md` — routine DBA checks
- `docs/performance-review-guide.md` — evidence-based performance review
- `docs/backup-and-recovery-guide.md` — backup and recovery planning
- `sql/01_schema.sql` — demo tables and sequences
- `sql/02_sample_data.sql` — fictional records
- `sql/03_operational_queries.sql` — read-only reporting queries
- `sql/04_index_examples.sql` — optional index examples
- `sql/05_validation.sql` — validation queries

## Demonstration environment
- Oracle Database 10g-compatible SQL examples
- SQL
- SQL*Plus, Oracle SQL Developer, or Toad (where available)

## Professional context and limitations
The portfolio owner's résumé describes experience administering Oracle databases and working with Oracle 10g, Toad, and SQL, including database optimization and disaster recovery. This repository provides independent illustrative examples; it is not a copy of an employer database, a production deployment, or proof that these particular scripts were used professionally.

## Safety
Use only authorized systems. Never commit passwords, connection strings, private keys, customer data, or internal database exports. Test DDL/DML in a disposable development environment and obtain approval before production changes.
