#!/bin/bash
set -e
set -o nounset
set -o pipefail

DB_NAME="church_db"
DB_USER="church_admin"

# Drop the database if it exists
echo "⚠️ Dropping database $DB_NAME..."
psql -U panhiayang -d template1 -c "DROP DATABASE IF EXISTS $DB_NAME;"
echo "✅ Database dropped."

# Drop the user if it exists
echo "⚠️ Dropping user $DB_USER..."
psql -U panhiayang -d template1 -c "DROP ROLE IF EXISTS $DB_USER;"
echo "✅ User dropped."

echo "✅ Cleanup complete!"
