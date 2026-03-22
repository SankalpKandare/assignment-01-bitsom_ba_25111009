-- ============================================================
-- schema_design.sql
-- Part 1.2 — Normalized Schema Design (3NF)
-- Based on: orders_flat.csv
-- ============================================================

-- Drop tables if they exist (for re-runs)
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS sales_reps CASCADE;

-- ============================================================
-- Table 1: customers
-- Eliminates repeating customer info across order rows
-- ============================================================
CREATE TABLE customers (
    customer_id   VARCHAR(10)  PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email         VARCHAR(150) NOT NULL,
    city          VARCHAR(50)  NOT NULL
);

INSERT INTO customers (customer_id, customer_name, email, city) VALUES
('C001', 'Rohan Mehta',   'rohan@gmail.com',  'Mumbai'),
('C002', 'Priya Sharma',  'priya@gmail.com',  'Delhi'),
('C003', 'Amit Verma',    'amit@gmail.com',   'Bangalore'),
('C004', 'Sneha Iyer',    'sneha@gmail.com',  'Chennai'),
('C005', 'Vikram Singh',  'vikram@gmail.com', 'Mumbai'),
('C006', 'Neha Gupta',    'neha@gmail.com',   'Delhi'),
('C007', 'Arjun Nair',    'arjun@gmail.com',  'Bangalore'),
('C008', 'Kavya Rao',     'kavya@gmail.com',  'Hyderabad');

-- ============================================================
-- Table 2: products
-- Eliminates repeating product info across order rows
-- ============================================================
CREATE TABLE products (
    product_id   VARCHAR(10)   PRIMARY KEY,
    product_name VARCHAR(100)  NOT NULL,
    category     VARCHAR(50)   NOT NULL,
    unit_price   DECIMAL(10,2) NOT NULL
);

INSERT INTO products (product_id, product_name, category, unit_price) VALUES
('P001', 'Laptop',        'Electronics', 55000.00),
('P002', 'Mouse',         'Electronics',   800.00),
('P003', 'Desk Chair',    'Furniture',    8500.00),
('P004', 'Notebook',      'Stationery',    120.00),
('P005', 'Headphones',    'Electronics',  3200.00),
('P006', 'Standing Desk', 'Furniture',   22000.00),
('P007', 'Pen Set',       'Stationery',    250.00),
('P008', 'Webcam',        'Electronics',  2100.00);

-- ============================================================
-- Table 3: sales_reps
-- Eliminates repeating sales rep info across order rows
-- ============================================================
CREATE TABLE sales_reps (
    sales_rep_id    VARCHAR(10)  PRIMARY KEY,
    sales_rep_name  VARCHAR(100) NOT NULL,
    email           VARCHAR(150) NOT NULL,
    office_address  VARCHAR(200) NOT NULL
);

INSERT INTO sales_reps (sales_rep_id, sales_rep_name, email, office_address) VALUES
('SR01', 'Deepak Joshi', 'deepak@corp.com', 'Mumbai HQ, Nariman Point, Mumbai - 400021'),
('SR02', 'Anita Desai',  'anita@corp.com',  'Delhi Office, Connaught Place, New Delhi - 110001'),
('SR03', 'Ravi Kumar',   'ravi@corp.com',   'South Zone, MG Road, Bangalore - 560001');

-- ============================================================
-- Table 4: orders
-- Central fact table linking all entities
-- ============================================================
CREATE TABLE orders (
    order_id     VARCHAR(10)   PRIMARY KEY,
    customer_id  VARCHAR(10)   NOT NULL REFERENCES customers(customer_id),
    product_id   VARCHAR(10)   NOT NULL REFERENCES products(product_id),
    sales_rep_id VARCHAR(10)   NOT NULL REFERENCES sales_reps(sales_rep_id),
    quantity     INT           NOT NULL CHECK (quantity > 0),
    order_date   DATE          NOT NULL
);

INSERT INTO orders (order_id, customer_id, product_id, sales_rep_id, quantity, order_date) VALUES
('ORD1027', 'C002', 'P004', 'SR02', 4,  '2023-11-02'),
('ORD1114', 'C001', 'P007', 'SR01', 2,  '2023-08-06'),
('ORD1153', 'C006', 'P007', 'SR01', 3,  '2023-02-14'),
('ORD1002', 'C002', 'P005', 'SR02', 1,  '2023-01-17'),
('ORD1118', 'C006', 'P007', 'SR02', 5,  '2023-11-10'),
('ORD1132', 'C003', 'P007', 'SR02', 5,  '2023-03-07'),
('ORD1037', 'C002', 'P007', 'SR03', 2,  '2023-03-06'),
('ORD1075', 'C005', 'P003', 'SR03', 3,  '2023-04-18'),
('ORD1083', 'C006', 'P007', 'SR01', 2,  '2023-07-03'),
('ORD1091', 'C001', 'P006', 'SR01', 3,  '2023-07-24'),
('ORD1045', 'C003', 'P001', 'SR03', 1,  '2023-05-15'),
('ORD1060', 'C004', 'P002', 'SR01', 2,  '2023-06-01'),
('ORD1070', 'C005', 'P008', 'SR02', 1,  '2023-06-20'),
('ORD1080', 'C007', 'P004', 'SR03', 6,  '2023-07-10'),
('ORD1099', 'C008', 'P005', 'SR02', 2,  '2023-08-25');
