-- ============================================
-- Phalcon Accounting System - Database Schema
-- ============================================

-- Create database
CREATE DATABASE IF NOT EXISTS phalcon_accounting 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

USE phalcon_accounting;

-- ============================================
-- Customers Table
-- ============================================
CREATE TABLE IF NOT EXISTS customers (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_email (email),
    INDEX idx_name (name)
) ENGINE=InnoDB;

-- ============================================
-- Invoices Table
-- ============================================
CREATE TABLE IF NOT EXISTS invoices (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    customer_id INT UNSIGNED NOT NULL,
    invoice_number VARCHAR(20) UNIQUE NOT NULL,
    date DATE NOT NULL,
    due_date DATE,
    status ENUM('draft', 'sent', 'paid', 'overdue') DEFAULT 'draft',
    subtotal DECIMAL(10,2) DEFAULT 0.00,
    tax_rate DECIMAL(5,2) DEFAULT 0.00,
    tax_amount DECIMAL(10,2) DEFAULT 0.00,
    total DECIMAL(10,2) DEFAULT 0.00,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE,
    INDEX idx_status (status),
    INDEX idx_date (date),
    INDEX idx_invoice_number (invoice_number)
) ENGINE=InnoDB;

-- ============================================
-- Invoice Items Table
-- ============================================
CREATE TABLE IF NOT EXISTS invoice_items (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    invoice_id INT UNSIGNED NOT NULL,
    description VARCHAR(255) NOT NULL,
    quantity INT DEFAULT 1,
    unit_price DECIMAL(10,2) DEFAULT 0.00,
    total DECIMAL(10,2) DEFAULT 0.00,
    
    FOREIGN KEY (invoice_id) REFERENCES invoices(id) ON DELETE CASCADE,
    INDEX idx_invoice_id (invoice_id)
) ENGINE=InnoDB;

-- ============================================
-- Sample Data
-- ============================================

-- Sample Customers
INSERT INTO customers (name, email, phone, address) VALUES
('Acme Corporation', 'billing@acme.com', '+1-555-0101', '123 Business Ave, Suite 100, New York, NY 10001'),
('TechStart Inc', 'accounts@techstart.io', '+1-555-0102', '456 Startup Blvd, San Francisco, CA 94102'),
('Global Services Ltd', 'finance@globalservices.com', '+1-555-0103', '789 Corporate Park, Chicago, IL 60601'),
('Digital Solutions', 'pay@digitalsolutions.net', '+1-555-0104', '321 Tech Lane, Austin, TX 73301'),
('Innovation Labs', 'billing@innovationlabs.co', '+1-555-0105', '555 R&D Drive, Boston, MA 02101');

-- Sample Invoices
INSERT INTO invoices (customer_id, invoice_number, date, due_date, status, subtotal, tax_rate, tax_amount, total) VALUES
(1, 'INV-202601-0001', '2026-01-15', '2026-02-14', 'paid', 5000.00, 10.00, 500.00, 5500.00),
(2, 'INV-202601-0002', '2026-01-18', '2026-02-17', 'sent', 3500.00, 10.00, 350.00, 3850.00),
(3, 'INV-202601-0003', '2026-01-20', '2026-02-19', 'draft', 7500.00, 8.00, 600.00, 8100.00),
(4, 'INV-202601-0004', '2026-01-22', '2026-01-25', 'overdue', 2000.00, 10.00, 200.00, 2200.00),
(1, 'INV-202601-0005', '2026-01-25', '2026-02-24', 'sent', 1200.00, 10.00, 120.00, 1320.00);

-- Sample Invoice Items
INSERT INTO invoice_items (invoice_id, description, quantity, unit_price, total) VALUES
-- Invoice 1
(1, 'Web Development - Phase 1', 1, 3000.00, 3000.00),
(1, 'UI/UX Design', 1, 1500.00, 1500.00),
(1, 'Project Management', 10, 50.00, 500.00),
-- Invoice 2
(2, 'Mobile App Development', 1, 2500.00, 2500.00),
(2, 'API Integration', 1, 1000.00, 1000.00),
-- Invoice 3
(3, 'Cloud Migration', 1, 5000.00, 5000.00),
(3, 'Security Audit', 1, 1500.00, 1500.00),
(3, 'Documentation', 1, 1000.00, 1000.00),
-- Invoice 4
(4, 'Consulting Services', 20, 100.00, 2000.00),
-- Invoice 5
(5, 'Monthly Maintenance', 1, 800.00, 800.00),
(5, 'Support Hours', 8, 50.00, 400.00);
