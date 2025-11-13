# Data Directory

This directory is for data exports, backups, and temporary data files.

## Structure

```
data/
├── exports/         # CSV exports (gitignored)
├── backups/         # Database backups (gitignored)
└── README.md        # This file
```

## Usage

### Export Data
```bash
# Export members to CSV
psql -U church_admin -d church_db -c "COPY members TO STDOUT WITH CSV HEADER" > data/exports/members.csv
```

### Create Backup
```bash
pg_dump -U church_admin church_db > data/backups/church_db_$(date +%Y%m%d).sql
```

## Note

All files in this directory (except README.md) are ignored by git to prevent committing sensitive data.
