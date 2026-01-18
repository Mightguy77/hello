-- GadgetGrid Database Schema
-- Tech Accessories Inventory & Sales Management System

CREATE DATABASE IF NOT EXISTS gadgetgrid;
USE gadgetgrid;

-- Users Table (Admin, Employee, Customer)
CREATE TABLE users (
    userId INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255),
    role INT NOT NULL COMMENT '1=Admin, 2=Employee, 3=Customer',
    status ENUM('pending', 'active', 'rejected', 'inactive') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Product Categories Table
CREATE TABLE categories (
    categoryId INT AUTO_INCREMENT PRIMARY KEY,
    categoryName VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Products Table
CREATE TABLE products (
    productId INT AUTO_INCREMENT PRIMARY KEY,
    categoryId INT NOT NULL,
    productName VARCHAR(150) NOT NULL,
    description TEXT,
    specifications TEXT,
    price DECIMAL(10,2) NOT NULL,
    quantity INT DEFAULT 0,
    offerPercent DECIMAL(5,2) DEFAULT 0,
    image VARCHAR(255),
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (categoryId) REFERENCES categories(categoryId) ON DELETE CASCADE
);

-- Stock Activity Logs Table
CREATE TABLE stock_logs (
    logId INT AUTO_INCREMENT PRIMARY KEY,
    productId INT NOT NULL,
    employeeId INT NOT NULL,
    activity ENUM('stock_in', 'stock_out') NOT NULL,
    quantity INT NOT NULL,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (productId) REFERENCES products(productId) ON DELETE CASCADE,
    FOREIGN KEY (employeeId) REFERENCES users(userId) ON DELETE CASCADE
);

-- Orders Table
CREATE TABLE orders (
    orderId INT AUTO_INCREMENT PRIMARY KEY,
    customerId INT NOT NULL,
    productId INT NOT NULL,
    quantity INT NOT NULL,
    unitPrice DECIMAL(10,2) NOT NULL,
    totalPrice DECIMAL(10,2) NOT NULL,
    status ENUM('pending', 'completed', 'cancelled') DEFAULT 'completed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customerId) REFERENCES users(userId) ON DELETE CASCADE,
    FOREIGN KEY (productId) REFERENCES products(productId) ON DELETE CASCADE
);

-- Wishlist Table
CREATE TABLE wishlist (
    wishlistId INT AUTO_INCREMENT PRIMARY KEY,
    customerId INT NOT NULL,
    productId INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customerId) REFERENCES users(userId) ON DELETE CASCADE,
    FOREIGN KEY (productId) REFERENCES products(productId) ON DELETE CASCADE,
    UNIQUE KEY unique_wishlist (customerId, productId)
);

-- Insert Default Admin
INSERT INTO users (email, password, firstName, lastName, role, status) 
VALUES ('admin@gadgetgrid.com', 'admin123', 'System', 'Admin', 1, 'active');

-- Insert Sample Categories
INSERT INTO categories (categoryName, description) VALUES 
('Smartphones', 'Mobile phones and accessories'),
('Smartwatches', 'Wearable smart watches'),
('Earbuds', 'Wireless earbuds and headphones'),
('VR Headsets', 'Virtual reality headsets'),
('Chargers', 'Chargers and power banks');

-- Insert Sample Products
INSERT INTO products (categoryId, productName, description, specifications, price, quantity) VALUES 
(1, 'iPhone 15 Pro', 'Latest Apple smartphone', 'A17 Pro chip, 256GB, Titanium', 999.99, 50),
(1, 'Samsung Galaxy S24', 'Samsung flagship phone', 'Snapdragon 8 Gen 3, 128GB', 799.99, 40),
(2, 'Apple Watch Series 9', 'Advanced smartwatch', 'GPS, 45mm, Aluminum', 399.99, 30),
(2, 'Samsung Galaxy Watch 6', 'Samsung smartwatch', 'Wear OS, 44mm', 299.99, 25),
(3, 'AirPods Pro 2', 'Apple wireless earbuds', 'Active Noise Cancellation, USB-C', 249.99, 60),
(3, 'Samsung Galaxy Buds FE', 'Samsung wireless earbuds', 'ANC, 30hr battery', 99.99, 45),
(4, 'Meta Quest 3', 'VR Headset', 'Mixed Reality, 128GB', 499.99, 20),
(5, 'Anker 65W Charger', 'Fast charger', '3 Ports, GaN Technology', 49.99, 100);