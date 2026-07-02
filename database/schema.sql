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

