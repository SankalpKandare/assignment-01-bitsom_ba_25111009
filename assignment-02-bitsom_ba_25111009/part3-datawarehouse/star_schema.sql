-- ============================================================
-- star_schema.sql
-- Part 3.1 — Data Warehouse Star Schema
-- Based on: retail_transactions.csv
-- ============================================================

DROP TABLE IF EXISTS fact_sales CASCADE;
DROP TABLE IF EXISTS dim_date CASCADE;
DROP TABLE IF EXISTS dim_store CASCADE;
DROP TABLE IF EXISTS dim_product CASCADE;

-- ============================================================
-- Dimension Table 1: dim_date
-- ============================================================
CREATE TABLE dim_date (
    date_id      SERIAL        PRIMARY KEY,
    full_date    DATE          NOT NULL UNIQUE,
    day          INT           NOT NULL,
    month        INT           NOT NULL,
    month_name   VARCHAR(20)   NOT NULL,
    quarter      INT           NOT NULL,
    year         INT           NOT NULL
);

INSERT INTO dim_date (full_date, day, month, month_name, quarter, year) VALUES
('2023-01-15', 15, 1,  'January',   1, 2023),
('2023-02-05', 5,  2,  'February',  1, 2023),
('2023-02-20', 20, 2,  'February',  1, 2023),
('2023-03-31', 31, 3,  'March',     1, 2023),
('2023-06-12', 12, 6,  'June',      2, 2023),
('2023-07-04', 4,  7,  'July',      3, 2023),
('2023-08-09', 9,  8,  'August',    3, 2023),
('2023-08-15', 15, 8,  'August',    3, 2023),
('2023-08-29', 29, 8,  'August',    3, 2023),
('2023-10-26', 26, 10, 'October',   4, 2023),
('2023-12-08', 8,  12, 'December',  4, 2023),
('2023-12-12', 12, 12, 'December',  4, 2023);

-- ============================================================
-- Dimension Table 2: dim_store
-- ============================================================
CREATE TABLE dim_store (
    store_id    SERIAL       PRIMARY KEY,
    store_name  VARCHAR(100) NOT NULL,
    store_city  VARCHAR(50)  NOT NULL
);

INSERT INTO dim_store (store_name, store_city) VALUES
('Chennai Anna',    'Chennai'),
('Delhi South',     'Delhi'),
('Bangalore MG',    'Bangalore'),
('Pune FC Road',    'Pune'),
('Mumbai Central',  'Mumbai');

-- ============================================================
-- Dimension Table 3: dim_product
-- ============================================================
CREATE TABLE dim_product (
    product_id    SERIAL       PRIMARY KEY,
    product_name  VARCHAR(100) NOT NULL,
    category      VARCHAR(50)  NOT NULL
);

INSERT INTO dim_product (product_name, category) VALUES
('Speaker',             'Electronics'),
('Tablet',              'Electronics'),
('Phone',               'Electronics'),
('Smartwatch',          'Electronics'),
('Atta 10kg',           'Grocery'),
('Jeans',               'Clothing'),
('Biscuits',            'Grocery'),
('Laptop',              'Electronics'),
('T-Shirt',             'Clothing'),
('Rice 5kg',            'Grocery');

-- ============================================================
-- Fact Table: fact_sales
-- ============================================================
CREATE TABLE fact_sales (
    sale_id        SERIAL        PRIMARY KEY,
    transaction_id VARCHAR(20)   NOT NULL UNIQUE,
    date_id        INT           NOT NULL REFERENCES dim_date(date_id),
    store_id       INT           NOT NULL REFERENCES dim_store(store_id),
    product_id     INT           NOT NULL REFERENCES dim_product(product_id),
    customer_id    VARCHAR(10),
    units_sold     INT           NOT NULL CHECK (units_sold > 0),
    unit_price     DECIMAL(12,2) NOT NULL,
    total_revenue  DECIMAL(14,2) NOT NULL
);

INSERT INTO fact_sales (transaction_id, date_id, store_id, product_id, customer_id, units_sold, unit_price, total_revenue) VALUES
('TXN5000', 9,  1, 1,  'CUST045', 3,  49262.78, 147788.34),
('TXN5001', 12, 1, 2,  'CUST021', 11, 23226.12, 255487.32),
('TXN5002', 2,  1, 3,  'CUST019', 20, 48703.39, 974067.80),
('TXN5003', 3,  2, 2,  'CUST007', 14, 23226.12, 325165.68),
('TXN5004', 1,  1, 4,  'CUST004', 10, 58851.01, 588510.10),
('TXN5005', 7,  3, 5,  'CUST027', 12, 52464.00, 629568.00),
('TXN5006', 4,  4, 4,  'CUST025', 6,  58851.01, 353106.06),
('TXN5007', 10, 4, 6,  'CUST041', 16, 2317.47,  37079.52),
('TXN5008', 11, 3, 7,  'CUST030', 9,  27469.99, 247229.91),
('TXN5009', 8,  3, 4,  'CUST020', 3,  58851.01, 176553.03),
('TXN5010', 6,  5, 8,  'CUST012', 2,  55000.00, 110000.00),
('TXN5011', 5,  2, 9,  'CUST033', 8,  1500.00,  12000.00);
