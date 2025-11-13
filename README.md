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
church-db/
├── config/              # Configuration files
│   ├── database.yml     # Database configuration template
│   └── README.md        # Config documentation
├── data/                # Data files (exports, backups - gitignored)
├── docs/                # Additional documentation
├── notebooks/           # Jupyter notebooks for analysis
│   └── sample.ipynb     # Sample data exploration notebook
├── scripts/             # Setup and utility scripts
│   ├── setup.sh         # Automated database setup
│   └── cleanup.sh       # Database cleanup/reset script
├── sql/                 # SQL files
│   ├── schema/          # Database schema definitions
│   │   └── schema.sql   # Main schema file
│   ├── seed/            # Sample/seed data
│   │   └── sample_data.sql
│   └── query/           # Example queries and reports
│       └── queries.sql
├── tests/               # Test files
├── .gitignore           # Git ignore rules
├── requirements.txt     # Python dependencies
└── README.md            # This file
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
   chmod +x scripts/setup.sh scripts/cleanup.sh
   ```

2. **Run the setup script:**
   ```bash
   ./scripts/setup.sh
   ```
   
   This script will:
   - Create the `church_db` database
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
   CREATE DATABASE church_db;
   
   -- Create the user with password
   CREATE USER church_admin WITH PASSWORD 'church_password';
   
   -- Grant privileges
   GRANT ALL PRIVILEGES ON DATABASE church_db TO church_admin;
   
   -- Exit psql
   \q
   ```

2. **Apply the database schema:**
   ```bash
   psql -U church_admin -d church_db -f sql/schema/schema.sql
   ```

3. **Load sample data:**
   ```bash
   psql -U church_admin -d church_db -f sql/seed/sample_data.sql
   ```

4. **Run example queries:**
   ```bash
   psql -U church_admin -d church_db -f sql/query/queries.sql
   ```

## 📝 Usage Examples

### Connect to the Database

```bash
psql -U church_admin -d church_db
```

### Sample Queries

The `sql/query/queries.sql` file includes:

- **Total Income**: Sum of all income by category
- **Total Expenses**: Sum of all expenses by category
- **Monthly Summary**: Income and expenses grouped by month
- **Top Contributors**: Members with highest total giving
- **Category Analysis**: Breakdown by income/expense categories

Run all queries:
```bash
psql -U church_admin -d church_db -f sql/query/queries.sql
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
./scripts/cleanup.sh
```

This will drop the `church_db` database and `church_admin` user. You can then run `./scripts/setup.sh` again to start over.

## 🔒 Security Notes

- **Default Password**: The default password `'church_password'` is for development only
- **Production Use**: Change the password before deploying to production:
  ```sql
  ALTER USER church_admin WITH PASSWORD 'your_secure_password';
  ```
- **Configuration**: Use `config/database.local.yml` for your local credentials (never commit this file)
- **Access Control**: Limit database access to authorized users only

## 🛠️ Troubleshooting

### Permission Denied on Scripts
```bash
chmod +x scripts/setup.sh scripts/cleanup.sh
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

## 📊 Data Analysis with Jupyter

### Setup Python Environment

1. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

2. **Start Jupyter:**
   ```bash
   jupyter notebook
   ```

3. **Open the sample notebook:**
   - Navigate to `notebooks/sample.ipynb`
   - Follow the examples for data exploration and visualization