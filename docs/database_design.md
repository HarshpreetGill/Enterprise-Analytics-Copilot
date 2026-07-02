# Database Design - Layer 1

## Overview

Layer 1 defines the core relational database schema for the Enterprise Analytics Copilot. It contains the foundational entities required for data ingestion, storage, querying, and analytics.

---

# Entity Relationship Summary

```
Customers ─────┐
               │
               ▼
            Orders ─────────► Order_Items ◄──────── Products
               │
               ▼
            Payments

Products ─────► Categories

Customers ─────► Addresses
```

---

# Table Specifications

## 1. Customers

### Purpose
Stores customer profile information used for sales analysis, customer segmentation, and business insights.

### Columns

| Column | Type | Constraints | Description |
|---------|------|-------------|-------------|
| customer_id | INTEGER | Primary Key | Unique customer identifier |
| first_name | TEXT | NOT NULL | Customer first name |
| last_name | TEXT | NOT NULL | Customer last name |
| email | TEXT | UNIQUE | Email address |
| phone | TEXT | | Contact number |
| registration_date | DATE | | Account creation date |

### Relationships

- One customer can place many orders.
- One customer can have multiple addresses.

---

## 2. Addresses

### Purpose

Stores customer shipping and billing addresses.

### Columns

| Column | Type | Constraints | Description |
|---------|------|-------------|-------------|
| address_id | INTEGER | Primary Key | Address identifier |
| customer_id | INTEGER | Foreign Key | References Customers |
| city | TEXT | | City |
| state | TEXT | | State |
| country | TEXT | | Country |
| postal_code | TEXT | | ZIP / Postal code |

### Relationships

- Many addresses belong to one customer.

---

## 3. Categories

### Purpose

Stores product categories.

### Columns

| Column | Type | Constraints | Description |
|---------|------|-------------|-------------|
| category_id | INTEGER | Primary Key | Category identifier |
| category_name | TEXT | UNIQUE | Category name |

### Relationships

- One category contains many products.

---

## 4. Products

### Purpose

Stores product catalog information.

### Columns

| Column | Type | Constraints | Description |
|---------|------|-------------|-------------|
| product_id | INTEGER | Primary Key | Product identifier |
| category_id | INTEGER | Foreign Key | References Categories |
| product_name | TEXT | NOT NULL | Product name |
| unit_price | REAL | | Selling price |
| stock_quantity | INTEGER | | Available inventory |

### Relationships

- Many products belong to one category.
- One product can appear in many order items.

---

## 5. Orders

### Purpose

Stores customer orders.

### Columns

| Column | Type | Constraints | Description |
|---------|------|-------------|-------------|
| order_id | INTEGER | Primary Key | Order identifier |
| customer_id | INTEGER | Foreign Key | References Customers |
| order_date | DATE | NOT NULL | Date of purchase |
| order_status | TEXT | | Pending / Shipped / Delivered |
| total_amount | REAL | | Total order value |

### Relationships

- One customer places many orders.
- One order contains many order items.
- One order can have one or more payment records.

---

## 6. Order_Items

### Purpose

Stores the individual products included in each order.

### Columns

| Column | Type | Constraints | Description |
|---------|------|-------------|-------------|
| order_item_id | INTEGER | Primary Key | Order item identifier |
| order_id | INTEGER | Foreign Key | References Orders |
| product_id | INTEGER | Foreign Key | References Products |
| quantity | INTEGER | | Quantity purchased |
| unit_price | REAL | | Price at purchase time |

### Relationships

- Many order items belong to one order.
- Many order items reference one product.

---

## 7. Payments

### Purpose

Stores payment information for customer orders.

### Columns

| Column | Type | Constraints | Description |
|---------|------|-------------|-------------|
| payment_id | INTEGER | Primary Key | Payment identifier |
| order_id | INTEGER | Foreign Key | References Orders |
| payment_date | DATE | | Payment date |
| payment_method | TEXT | | Card, UPI, Net Banking, Cash |
| payment_status | TEXT | | Paid, Failed, Refunded |
| amount | REAL | | Payment amount |

### Relationships

- Many payment records can be associated with one order.

---

# Relationship Summary

| Parent | Child | Relationship |
|---------|-------|--------------|
| Customers | Orders | One-to-Many |
| Customers | Addresses | One-to-Many |
| Categories | Products | One-to-Many |
| Orders | Order_Items | One-to-Many |
| Products | Order_Items | One-to-Many |
| Orders | Payments | One-to-Many |

---

# Design Notes

- All primary keys use surrogate integer identifiers.
- Foreign keys enforce referential integrity.
- Order totals are stored for reporting efficiency.
- Product prices in `Order_Items` preserve historical pricing.
- This schema is normalized to approximately Third Normal Form (3NF).
- Additional analytical tables, views, and materialized summaries will be introduced in later implementation layers without altering these core transactional entities.

---

**Document Version:** Layer 1  
**Status:** Approved for Database Implementation

---

# Database Design Standards

The Enterprise Analytics Copilot database follows a set of standardized design principles to ensure consistency, maintainability, and compatibility with AI-driven SQL generation.

## Naming Conventions

- All table names use plural nouns (e.g., `Products`, `Customers`, `Orders`).
- Every primary key is named `<table>_id` (e.g., `product_id`, `customer_id`).
- Foreign keys use the same name as the referenced primary key.
- Column names use `snake_case`.
- All SQL keywords are written in uppercase.

## Primary Keys

- Every table contains a single primary key.
- Primary keys use `INTEGER PRIMARY KEY AUTOINCREMENT`.

## Foreign Keys

- Foreign keys are used wherever relationships exist.
- SQLite foreign key enforcement is enabled using:

```sql
PRAGMA foreign_keys = ON;
```

## Constraints

The following constraints are used throughout the database:

- `NOT NULL` for mandatory fields.
- `UNIQUE` for values that must remain unique (emails, SKU, category names).
- `CHECK` constraints for valid ranges and business rules.
- `DEFAULT` values where appropriate.

Examples:

- Product prices must be greater than zero.
- Supplier ratings must be between 1 and 5.
- Delivery days must be greater than zero.

## Data Types

The database primarily uses:

| Type | Usage |
|------|-------|
| INTEGER | IDs, counts |
| TEXT | Names, addresses, descriptions |
| REAL | Prices, salaries, ratings |
| DATE | Calendar dates |
| DATETIME | Timestamps |

## Indexing Strategy

Indexes will be created on frequently queried columns, including:

- `category_id`
- `supplier_id`
- `customer_id`
- `employee_id`
- `product_id`
- `order_date`

This improves query performance for analytical workloads.

---

# Audit Columns

Every table in the database will contain the following audit fields:

| Column | Type | Purpose |
|---------|------|---------|
| created_at | DATETIME | Records when a row was created |
| updated_at | DATETIME | Records when a row was last modified |

Default Value:

```sql
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
```

These fields enable:

- Time-based analytics
- Data auditing
- Business trend analysis
- Historical reporting

---

# Database Layers

The database will be implemented incrementally to simplify development and testing.

## Layer 1 (Foundation Tables)

- Regions
- Categories
- Suppliers
- Warehouses
- Stores

## Layer 2 (Master Tables)

- Products
- Customers
- Employees

## Layer 3 (Operational Tables)

- Inventory
- Orders

## Layer 4 (Transaction Tables)

- OrderItems
- Payments
- Returns

## Layer 5 (Business Intelligence Tables)

- Promotions
- SalesTargets

---

# Development Workflow

The database is being developed using an incremental approach.

Each phase follows the workflow:

1. Design
2. Documentation
3. SQL Implementation
4. Testing
5. Git Commit

This approach minimizes errors, improves maintainability, and closely follows enterprise software development practices.