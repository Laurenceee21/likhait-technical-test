-- Create database if not exists
CREATE DATABASE IF NOT EXISTS expense_system_development CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE expense_system_development;

-- Create categories table
CREATE TABLE IF NOT EXISTS categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create expenses table
CREATE TABLE IF NOT EXISTS expenses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  description VARCHAR(255) NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  category_id INT NOT NULL,
  date DATE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT,
  INDEX idx_category_id (category_id),
  INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed categories
INSERT INTO categories (name) VALUES
  ('Food'),
  ('Transport'),
  ('Supplies'),
  ('Entertainment'),
  ('Utilities')
ON DUPLICATE KEY UPDATE name=name;

-- Seed expenses (Corrected column mapping and valid date formats)
INSERT INTO expenses (description, amount, category_id, date) VALUES
  ('Team Lunch at Italian Restaurant', 1500.50, 1, '2026-08-01'),
  ('Grab to Client Meeting', 350.00, 2, '2026-08-01'),
  ('Office Supplies - Pens and Paper', 450.75, 3, '2026-08-02'),
  ('Team Building Dinner', 2800.00, 1, '2026-08-02'),
  ('Taxi to Airport', 800.00, 2, '2026-08-03'),
  ('Coffee and Snacks for Meeting', 250.25, 1, '2026-08-03'),
  ('Printer Ink Cartridges', 680.00, 3, '2026-08-03'),
  ('Uber for Site Visit', 420.50, 2, '2026-08-04'),
  ('Client Lunch Meeting', 1850.00, 1, '2026-08-04'),
  ('Office Cleaning Supplies', 320.00, 3, '2026-08-04'),
  ('Team Movie Night', 1200.00, 4, '2026-08-05'),
  ('Internet Bill', 2500.00, 5, '2026-08-05'),
  ('Breakfast Meeting with Client', 580.00, 1, '2026-08-05'),
  ('Bus Tickets for Conference', 150.00, 2, '2026-08-05'),
  ('Electricity Bill', 3200.00, 5, '2026-08-05');