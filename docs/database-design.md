# Database Design

## Purpose
This demonstration models a small fictional organization tracking departments, employees, IT assets, and maintenance activities. All names and records are fictional.

## Entities
| Entity | Purpose |
|---|---|
| DEPARTMENTS | Organizational department names |
| EMPLOYEES | Sample employee records and department relationships |
| IT_ASSETS | Technology asset inventory |
| ASSET_MAINTENANCE | Maintenance activity for an asset |

## Relationships
- One department can have many employees.
- One employee can be associated with many assets.
- One asset can have many maintenance records.

## Design considerations
- Primary keys uniquely identify rows.
- Foreign keys maintain referential integrity.
- Required fields use `NOT NULL`.
- Unique constraints prevent duplicate department names and asset tags.
- Sequences generate identifiers in a manner compatible with older Oracle versions such as Oracle 10g.
- Date fields use Oracle `DATE`.

This is a compact portfolio schema, not a complete enterprise asset-management system. It does not include application security, audit policy, encryption design, partitioning, high availability, or external integrations.
