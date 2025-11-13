-- Families
INSERT INTO families (family_name, address, phone_number) VALUES
('Lee Family','123 Main St, Hometown, USA','555-1234'),
('Yang Family','456 Oak Ave, Hometown, USA','555-5678'),
('Vang Family','789 Pine Rd, Hometown, USA','555-8765'),
('Thao Family','321 Maple St, Hometown, USA','555-4321');

-- Members (matching schema.sql structure)
INSERT INTO members (family_id, first_name, last_name, join_date, status) VALUES
(1, 'John','Lee','2021-05-10','active'),
(3, 'Mary','Vang','2022-03-15','active'),
(2, 'David','Yang','2023-01-20','active'),
(4, 'Sarah','Thao','2020-11-01','active');

-- Income categories
INSERT INTO income_categories (category_name) VALUES
('Tithe'),
('Offering'),
('Love Offering'),
('Donation'),
('Fundraiser');

-- Expense categories
INSERT INTO expense_categories (category_name) VALUES
('Mortgage'),
('Salaries'),
('Utilities'),
('Maintenance'),
('Outreach');

-- Income
INSERT INTO income (member_id, category_id, amount, date_received) VALUES
(1,1,150.00,'2024-01-07'),
(2,1,200.00,'2024-01-07'),
(3,2,75.00,'2024-01-07'),
(4,3,50.00,'2024-01-08'),
(1,4,100.00,'2024-01-09'),
(4,5,100.00,'2024-01-10'),
(2,2,80.00,'2024-01-10'),
(3,1,120.00,'2024-01-11'),
(1,3,60.00,'2024-01-12'),
(2,4,90.00,'2024-01-12'),
(3,5,110.00,'2024-01-13');


-- Expenses 
INSERT INTO expenses (category_id, description, amount, date_spent) VALUES
(1,'January Mortgage Payment',1200.00,'2024-01-05'),
(2,'Staff Salaries for January',3000.00,'2024-01-10'),
(3,'Electricity Bill',250.00,'2024-01-12'),
(4,'Church Maintenance Supplies',150.00,'2024-01-15'),
(5,'Community Outreach Event',500.00,'2024-01-20'),
(1,'February Mortgage Payment',1200.00,'2024-02-05'),
(2,'Staff Salaries for February',3000.00,'2024-02-10'),
(3,'Water Bill',100.00,'2024-02-12'),
(4,'Groundskeeping Services',200.00,'2024-02-15'),
(5,'Charity Drive Expenses',400.00,'2024-02-20');   