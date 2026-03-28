# Clinical Trial Management System (CTMS)

Final project for the Database Systems course (MS Data Science, Monroe College).
A normalized Oracle database modeling the operational layer of clinical trials:
sponsors, sites, investigators, studies, participants, consent records, visits,
and adverse events.

## Repository structure

```
.
├── README.md
├── CTMS_Final_Report.docx        # Full project report
├── docs/
│   ├── er_diagram.png            # ER diagram (rendered)
│   └── er_diagram.svg            # ER diagram (source)
└── sql/
    ├── schema.sql                # DDL — tables, PKs, FKs, constraints
    ├── sample_data.sql           # INSERT statements
    └── reset.sql                 # DROP statements (re-run safely)
```

## How to deploy (Oracle)

```sql
@sql/reset.sql        -- only if a previous version exists
@sql/schema.sql
@sql/sample_data.sql
```

## Schema at a glance

9 tables, normalized to 3NF:

- `sponsor`, `site`, `investigator`
- `study` ── sponsored by ──► `sponsor`
- `study_site` (M:N resolver between `study` and `site`, holds enrollment target + PI)
- `participant` ── enrolled at ──► `study_site` (composite FK)
- `consent` (versioned), `visit`, `adverse_event` ── all hang off `participant`

See `CTMS_Final_Report.docx` for full design rationale, ER diagram, and the
domain reasoning behind each modeling choice (versioned consent, no-PHI design,
separation of clinical severity from the regulatory SAE flag, etc.).

## License

Coursework — academic use only.
