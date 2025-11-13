# Church Finance SQL Project

A PostgreSQL database system for managing church finances, including member tracking, income/expense recording, and financial reporting.

## 📋 Overview

This project provides a complete database solution for church financial management with:
- **Member Management**: Track active and inactive church members
- **Income Tracking**: Record tithes, offerings, and donations by member and category
- **Expense Management**: Track church expenses across multiple categories
- **Financial Reporting**: Pre-built queries for financial analysis and monthly summaries

## 🗂️ Project Structure

```
church-finance-sql/
├── schema.sql           # Database schema (tables, constraints, sequences)
├── sample_data.sql      # Sample data for testing and demonstration
├── queries.sql          # Example queries for financial reports
├── setup.sh            # Automated setup script
├── cleanup.sh          # Database cleanup/reset script
└── README.md           # This file
```

## 📊 Database Schema

### Tables

1. **members** - Church member information
   - `member_id` (PK), `first_name`, `last_name`, `join_date`, `status`
   
2. **income_categories** - Types of income (tithes, offerings, donations, etc.)
   - `category_id` (PK), `category_name`
   
3. **income** - Income transaction records
   - `income_id` (PK), `member_id` (FK), `category_id` (FK), `amount`, `date_received`
   
4. **expense_categories** - Types of expenses (utilities, salaries, maintenance, etc.)
   - `category_id` (PK), `category_name`
   
5. **expenses** - Expense transaction records
   - `expense_id` (PK), `category_id` (FK), `description`, `amount`, `date_spent`

## 🚀 Quick Start

### Prerequisites

- PostgreSQL 12 or higher installed
- Access to create databases and users (typically `postgres` superuser)

### Option 1: Automated Setup (Recommended)

1. **Make scripts executable:**
   ```bash
   chmod +x setup.sh cleanup.sh
   ```

2. **Run the setup script:**
   ```bash
   ./setup.sh
   ```
   
   This script will:
   - Create the `church` database
   - Create the `church_admin` user
   - Apply the schema
   - Load sample data

### Option 2: Manual Setup

1. **Create the database and user:**
   ```bash
   psql -U postgres
   ```
   
   Inside psql, run:
   ```sql
   -- Create the database
   CREATE DATABASE church;
   
   -- Create the user with password
   CREATE USER church_admin WITH PASSWORD 'dhac';
   
   -- Grant privileges
   GRANT ALL PRIVILEGES ON DATABASE church TO church_admin;
   
   -- Exit psql
   \q
   ```

2. **Apply the database schema:**
   ```bash
   psql -U church_admin -d church -f schema.sql
   ```

3. **Load sample data:**
   ```bash
   psql -U church_admin -d church -f sample_data.sql
   ```

4. **Run example queries:**
   ```bash
   psql -U church_admin -d church -f queries.sql
   ```

## 📝 Usage Examples

### Connect to the Database

```bash
psql -U church_admin -d church
```

### Sample Queries

The `queries.sql` file includes:

- **Total Income**: Sum of all income by category
- **Total Expenses**: Sum of all expenses by category
- **Monthly Summary**: Income and expenses grouped by month
- **Top Contributors**: Members with highest total giving
- **Category Analysis**: Breakdown by income/expense categories

Run all queries:
```bash
psql -U church_admin -d church -f queries.sql
```

Or run individual queries inside psql:
```sql
-- View all members
SELECT * FROM members;

-- Total income for the year
SELECT SUM(amount) as total_income FROM income;

-- Expenses by category
SELECT ec.category_name, SUM(e.amount) as total
FROM expenses e
JOIN expense_categories ec ON e.category_id = ec.category_id
GROUP BY ec.category_name;
```

## 🧹 Cleanup and Reset

To remove the database and start fresh:

```bash
./cleanup.sh
```

This will drop the `church` database and `church_admin` user. You can then run `./setup.sh` again to start over.

## 🔒 Security Notes

- **Default Password**: The default password `'dhac'` is for development only
- **Production Use**: Change the password before deploying to production:
  ```sql
  ALTER USER church_admin WITH PASSWORD 'your_secure_password';
  ```
- **Access Control**: Limit database access to authorized users only

## 🛠️ Troubleshooting

### Permission Denied on Scripts
```bash
chmod +x setup.sh cleanup.sh
```

### Connection Refused
- Ensure PostgreSQL is running: `brew services start postgresql` (macOS)
- Check if PostgreSQL is listening: `pg_isready`

### Authentication Failed
- Verify the password in the connection string matches the user password
- Check `pg_hba.conf` for authentication settings

### Script Exit Code 126
This means the script lacks execute permissions. Run `chmod +x` on the script file.

## 📈 Future Enhancements

Potential additions to consider:
- Budget tracking and variance analysis
- Multi-year financial comparisons
- Pledge tracking and fulfillment
- Automated receipt generation
- Role-based access control
- Audit logging for financial transactions

## 📄 License

This project is provided as-is for educational and church management purposes.

## 🤝 Contributing

Feel free to submit issues or pull requests to improve this project.

## setting up Jupyter Notebook with pandas.bigquery
```bash
pip install psycopg2-binary pandas jupyter
```

## Get the Jupyter extension if not already then run
```bash
pip install pandas psycopg2-binary matplotlib seaborn
```