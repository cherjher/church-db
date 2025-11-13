# Configuration

## Setup

1. Copy `database.yml` to `database.local.yml`
2. Update credentials in `database.local.yml`
3. Never commit `*.local.yml` files (they're in `.gitignore`)

## Files

- `database.yml` - Template configuration (committed to git)
- `database.local.yml` - Your local configuration (ignored by git)
