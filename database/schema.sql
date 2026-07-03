-- =========================================================
-- Enterprise Analytics Copilot
-- Database Schema
-- Company: NovaMart Retail Pvt. Ltd.
-- Database: SQLite
-- =========================================================

PRAGMA foreign_keys = ON;

CREATE TABLE if not exists Regions (

    region_id INTEGER PRIMARY KEY AUTOINCREMENT,

    city TEXT NOT NULL,

    state TEXT NOT NULL,

    country TEXT NOT NULL,

    postal_code TEXT

);

CREATE TABLE if not exists Categories (

    category_id INTEGER PRIMARY KEY AUTOINCREMENT,

    category_name TEXT NOT NULL UNIQUE,

    description TEXT

);

CREATE TABLE if not exists Suppliers (

    supplier_id INTEGER PRIMARY KEY AUTOINCREMENT,

    supplier_name TEXT NOT NULL,

    contact_person TEXT,

    phone TEXT,

    email TEXT UNIQUE,

    city TEXT,

    rating REAL CHECK(rating BETWEEN 1 AND 5),

    delivery_days INTEGER CHECK(delivery_days > 0)

);

CREATE TABLE if not exists Warehouses (

    warehouse_id INTEGER PRIMARY KEY AUTOINCREMENT,

    warehouse_name TEXT NOT NULL,

    city TEXT,

    capacity INTEGER CHECK(capacity > 0),

    manager_name TEXT

);

CREATE TABLE if not exists Stores (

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

CREATE TABLE IF NOT EXISTS Products (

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

CREATE TABLE IF NOT EXISTS Customers (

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

CREATE TABLE IF NOT EXISTS Employees (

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

CREATE INDEX IF NOT EXISTS idx_products_category
ON Products(category_id);

CREATE INDEX IF NOT EXISTS idx_products_supplier
ON Products(supplier_id);

CREATE INDEX IF NOT EXISTS idx_customers_region
ON Customers(region_id);

CREATE INDEX IF NOT EXISTS idx_employees_store
ON Employees(store_id);


-- =========================================================
-- Inventory 
-- Inventory represents the stock of a specific product in a specific warehouse.
-- =========================================================

CREATE TABLE Inventory (

    inventory_id INTEGER PRIMARY KEY AUTOINCREMENT,

    warehouse_id INTEGER NOT NULL,

    product_id INTEGER NOT NULL,

    quantity_available INTEGER NOT NULL
        CHECK(quantity_available >= 0),

    reorder_level INTEGER NOT NULL
        CHECK(reorder_level >= 0),

    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP,

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(warehouse_id)
        REFERENCES Warehouses(warehouse_id),

    FOREIGN KEY(product_id)
        REFERENCES Products(product_id)
);

-- =========================================================
-- Orders
-- =========================================================

CREATE TABLE Orders (

    order_id INTEGER PRIMARY KEY AUTOINCREMENT,

    customer_id INTEGER NOT NULL,

    employee_id INTEGER NOT NULL,

    store_id INTEGER NOT NULL,

    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    total_amount REAL NOT NULL
        CHECK(total_amount >= 0),

    order_status TEXT NOT NULL
        CHECK(order_status IN
        (
            'Pending',
            'Completed',
            'Cancelled',
            'Returned'
        )),

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(customer_id)
        REFERENCES Customers(customer_id),

    FOREIGN KEY(employee_id)
        REFERENCES Employees(employee_id),

    FOREIGN KEY(store_id)
        REFERENCES Stores(store_id)
);

CREATE INDEX if not exists idx_inventory_product
ON Inventory(product_id);

CREATE INDEX if not exists idx_inventory_warehouse
ON Inventory(warehouse_id);

CREATE INDEX if not exists idx_orders_customer
ON Orders(customer_id);

CREATE INDEX if not exists idx_orders_employee
ON Orders(employee_id);

CREATE INDEX if not exists idx_orders_store
ON Orders(store_id);

CREATE INDEX if not exists idx_orders_date
ON Orders(order_date);

-- =========================================================
-- OrderItems
-- =========================================================

CREATE TABLE OrderItems (

    order_item_id INTEGER PRIMARY KEY AUTOINCREMENT,

    order_id INTEGER NOT NULL,

    product_id INTEGER NOT NULL,

    quantity INTEGER NOT NULL
        CHECK(quantity > 0),

    unit_price REAL NOT NULL
        CHECK(unit_price >= 0),

    discount REAL DEFAULT 0
        CHECK(discount >= 0),

    subtotal REAL NOT NULL
        CHECK(subtotal >= 0),

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(order_id)
        REFERENCES Orders(order_id),

    FOREIGN KEY(product_id)
        REFERENCES Products(product_id)

);

-- =========================================================
-- Payments
-- =========================================================

CREATE TABLE Payments (

    payment_id INTEGER PRIMARY KEY AUTOINCREMENT,

    order_id INTEGER NOT NULL,

    payment_method TEXT NOT NULL
        CHECK(payment_method IN
        (
            'Cash',
            'Card',
            'UPI',
            'Net Banking'
        )),

    payment_status TEXT NOT NULL
        CHECK(payment_status IN
        (
            'Pending',
            'Completed',
            'Failed',
            'Refunded'
        )),

    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    transaction_reference TEXT UNIQUE,

    amount REAL NOT NULL
        CHECK(amount >= 0),

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(order_id)
        REFERENCES Orders(order_id)

);

-- =========================================================
-- Returns
-- =========================================================

CREATE TABLE Returns (

    return_id INTEGER PRIMARY KEY AUTOINCREMENT,

    order_item_id INTEGER NOT NULL,

    return_date DATE NOT NULL,

    reason TEXT,

    refund_amount REAL
        CHECK(refund_amount >= 0),

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(order_item_id)
        REFERENCES OrderItems(order_item_id)

);

CREATE INDEX if not exists idx_orderitems_order
ON OrderItems(order_id);

CREATE INDEX if not exists  idx_orderitems_product
ON OrderItems(product_id);

CREATE INDEX if not exists idx_payments_order
ON Payments(order_id);

CREATE INDEX if not exists idx_returns_orderitem
ON Returns(order_item_id);

-- =========================================================
-- Promotions
-- =========================================================

CREATE TABLE Promotions (

    promotion_id INTEGER PRIMARY KEY AUTOINCREMENT,

    promotion_name TEXT NOT NULL,

    discount_percent REAL NOT NULL
        CHECK(discount_percent BETWEEN 0 AND 100),

    start_date DATE NOT NULL,

    end_date DATE NOT NULL,

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP

);

-- =========================================================
-- PromotionProducts
-- =========================================================

CREATE TABLE PromotionProducts (

    promotion_product_id INTEGER PRIMARY KEY AUTOINCREMENT,

    promotion_id INTEGER NOT NULL,

    product_id INTEGER NOT NULL,

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(promotion_id)
        REFERENCES Promotions(promotion_id),

    FOREIGN KEY(product_id)
        REFERENCES Products(product_id),

    UNIQUE(promotion_id, product_id)

);

-- =========================================================
-- SalesTargets
-- =========================================================

CREATE TABLE SalesTargets (

    target_id INTEGER PRIMARY KEY AUTOINCREMENT,

    employee_id INTEGER NOT NULL,

    target_month DATE NOT NULL,

    target_amount REAL NOT NULL
        CHECK(target_amount >= 0),

    achieved_amount REAL DEFAULT 0
        CHECK(achieved_amount >= 0),

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(employee_id)
        REFERENCES Employees(employee_id)

);

CREATE INDEX IF NOT EXISTS idx_sales_targets_employee
ON SalesTargets(employee_id);

CREATE INDEX IF NOT EXISTS idx_promotion_products_product
ON PromotionProducts(product_id);

CREATE INDEX IF NOT EXISTS idx_promotion_products_promotion
ON PromotionProducts(promotion_id);