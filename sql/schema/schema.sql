-- Families
CREATE TABLE families (
    family_id SERIAL PRIMARY KEY,
    family_name TEXT NOT NULL,
    address TEXT,
    phone_number TEXT
);

-- Members
CREATE TABLE members (
    member_id SERIAL PRIMARY KEY,
    family_id INT REFERENCES families(family_id) NOT NULL,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    join_date DATE,
    status TEXT CHECK(status IN ('active','inactive')) DEFAULT 'active'
);

-- Income Categories
CREATE TABLE income_categories (
    category_id SERIAL PRIMARY KEY,
    category_name TEXT NOT NULL
);

-- Expense Categories
CREATE TABLE expense_categories (
    category_id SERIAL PRIMARY KEY,
    category_name TEXT NOT NULL
);

-- Income
CREATE TABLE income (
    income_id SERIAL PRIMARY KEY,
    member_id INT REFERENCES members(member_id),
    category_id INT REFERENCES income_categories(category_id),
    amount NUMERIC(10,2) NOT NULL,
    date_received DATE NOT NULL
);

-- Expenses
CREATE TABLE expenses (
    expense_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES expense_categories(category_id),
    description TEXT,
    amount NUMERIC(10,2) NOT NULL,
    date_spent DATE NOT NULL
);