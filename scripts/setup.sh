#!/bin/bash

set -e
set -o nounset
set -o pipefail

# -------------------------
# Cleanup on error
# -------------------------
trap 'echo "❌ Error occurred at line $LINENO: $BASH_COMMAND"; ./cleanup.sh; exit 1' ERR

# -------------------------
# Config variables
# -------------------------
DB_NAME="church_db"
DB_USER="church_admin"
DB_PASS="church_password"
SCHEMA_FILE="sql/schema/schema.sql"
DATA_FILE="sql/seed/sample_data.sql"

# -------------------------
# 1. Create user if not exists
# -------------------------
USER_EXISTS=$(psql -U panhiayang -d template1 -tAc "SELECT 1 FROM pg_roles WHERE rolname='$DB_USER'")
if [ "$USER_EXISTS" = "1" ]; then
    echo "User $DB_USER already exists."
else
    echo "Creating user $DB_USER..."
    psql -U panhiayang -d template1 -c "CREATE USER $DB_USER WITH PASSWORD '$DB_PASS';"
fi

# -------------------------
# 2. Create database if not exists
# -------------------------
DB_EXISTS=$(psql -U panhiayang -d template1 -tAc "SELECT 1 FROM pg_database WHERE datname='$DB_NAME'")
if [ "$DB_EXISTS" = "1" ]; then
    echo "Database $DB_NAME already exists."
else
    echo "Creating database $DB_NAME..."
    psql -U panhiayang -d template1 -c "CREATE DATABASE $DB_NAME OWNER $DB_USER;"
fi

# -------------------------
# 3. Grant privileges
# -------------------------
echo "Granting privileges..."
psql -U panhiayang -d template1 -c "GRANT ALL PRIVILEGES ON DATABASE $DB_NAME TO $DB_USER;"

# -------------------------
# 4. Run schema & sample data
# -------------------------
echo "Running schema.sql..."
psql -U $DB_USER -d $DB_NAME -f $SCHEMA_FILE

echo "Running sample_data.sql..."
psql -U $DB_USER -d $DB_NAME -f $DATA_FILE

echo "✅ Project setup complete!"
