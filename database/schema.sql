-- =========================================================
-- Enterprise Analytics Copilot
-- Database Schema
-- Company: NovaMart Retail Pvt. Ltd.
-- Database: SQLite
-- =========================================================

PRAGMA foreign_keys = ON;

CREATE TABLE Regions (

    region_id INTEGER PRIMARY KEY AUTOINCREMENT,

    city TEXT NOT NULL,

    state TEXT NOT NULL,

    country TEXT NOT NULL,

    postal_code TEXT

);

CREATE TABLE Categories (

    category_id INTEGER PRIMARY KEY AUTOINCREMENT,

    category_name TEXT NOT NULL UNIQUE,

    description TEXT

);

CREATE TABLE Suppliers (

    supplier_id INTEGER PRIMARY KEY AUTOINCREMENT,

    supplier_name TEXT NOT NULL,

    contact_person TEXT,

    phone TEXT,

    email TEXT UNIQUE,

    city TEXT,

    rating REAL CHECK(rating BETWEEN 1 AND 5),

    delivery_days INTEGER CHECK(delivery_days > 0)

);

CREATE TABLE Warehouses (

    warehouse_id INTEGER PRIMARY KEY AUTOINCREMENT,

    warehouse_name TEXT NOT NULL,

    city TEXT,

    capacity INTEGER CHECK(capacity > 0),

    manager_name TEXT

);

CREATE TABLE Stores (

    store_id INTEGER PRIMARY KEY AUTOINCREMENT,

    store_name TEXT NOT NULL,

    region_id INTEGER NOT NULL,

    address TEXT,

    opening_date DATE,

    manager_name TEXT,

    FOREIGN KEY(region_id)

        REFERENCES Regions(region_id)

);

-- =========================================================
-- Products
-- =========================================================

CREATE TABLE Products (

    product_id INTEGER PRIMARY KEY AUTOINCREMENT,

    product_name TEXT NOT NULL,

    category_id INTEGER NOT NULL,

    supplier_id INTEGER NOT NULL,

    brand TEXT,

    sku TEXT NOT NULL UNIQUE,

    unit_price REAL NOT NULL
        CHECK(unit_price > 0),

    cost_price REAL NOT NULL
        CHECK(cost_price > 0),

    is_active INTEGER NOT NULL DEFAULT 1
        CHECK(is_active IN (0,1)),

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(category_id)
        REFERENCES Categories(category_id),

    FOREIGN KEY(supplier_id)
        REFERENCES Suppliers(supplier_id)

);

-- =========================================================
-- Customers
-- =========================================================

CREATE TABLE Customers (

    customer_id INTEGER PRIMARY KEY AUTOINCREMENT,

    first_name TEXT NOT NULL,

    last_name TEXT NOT NULL,

    email TEXT UNIQUE,

    phone TEXT UNIQUE,

    gender TEXT
        CHECK(gender IN ('Male','Female','Other')),

    date_of_birth DATE,

    region_id INTEGER NOT NULL,

    registration_date DATE NOT NULL,

    loyalty_points INTEGER DEFAULT 0
        CHECK(loyalty_points >= 0),

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(region_id)
        REFERENCES Regions(region_id)

);

-- =========================================================
-- Employees
-- =========================================================

CREATE TABLE Employees (

    employee_id INTEGER PRIMARY KEY AUTOINCREMENT,

    first_name TEXT NOT NULL,

    last_name TEXT NOT NULL,

    email TEXT UNIQUE,

    phone TEXT UNIQUE,

    designation TEXT NOT NULL
        CHECK(designation IN
        (
        'Cashier',
        'Sales Executive',
        'Store Manager',
        'Inventory Manager'
        )),

    salary REAL
        CHECK(salary > 0),

    hire_date DATE NOT NULL,

    store_id INTEGER NOT NULL,

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(store_id)
        REFERENCES Stores(store_id)

);

-- =========================================================
-- Indexes
-- =========================================================

CREATE INDEX idx_products_category
ON Products(category_id);

CREATE INDEX idx_products_supplier
ON Products(supplier_id);

CREATE INDEX idx_customers_region
ON Customers(region_id);

CREATE INDEX idx_employees_store
ON Employees(store_id);

