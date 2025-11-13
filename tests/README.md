# Tests

This directory contains test files for the church database project.

## Structure

```
tests/
├── test_schema.sql      # Schema validation tests
├── test_queries.sql     # Query correctness tests
└── test_data.py         # Python unit tests for data processing
```

## Running Tests

### SQL Tests
```bash
psql -U church_admin -d church_db_test -f tests/test_schema.sql
```

### Python Tests
```bash
pytest tests/
```

## TODO

- Add schema validation tests
- Add data integrity tests
- Add query performance tests
