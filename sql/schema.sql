CREATE DATABASE IF NOT EXISTS laundry_admin CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE laundry_admin;

-- users table
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  dob DATE,
  address TEXT,
  contact_number VARCHAR(50),
  role ENUM('customer','staff','admin') DEFAULT 'customer',
  status ENUM('active','deactivated','deleted') DEFAULT 'active',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  last_login DATETIME DEFAULT NULL,
  twofa_secret VARCHAR(255) DEFAULT NULL,
  INDEX(role),
  INDEX(created_at)
);

CREATE TABLE IF NOT EXISTS sessions (
  id CHAR(64) PRIMARY KEY,
  user_id INT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  last_active DATETIME,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS shops (
  id INT AUTO_INCREMENT PRIMARY KEY,
  shop_uid VARCHAR(100) NOT NULL UNIQUE,
  name VARCHAR(255),
  operating_hours JSON DEFAULT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS transactions (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  txn_id VARCHAR(100) NOT NULL UNIQUE,
  shop_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  payment_type ENUM('cash','gcash','bank_transfer','card') NOT NULL,
  user_id INT NOT NULL,
  txn_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  status ENUM('successful','failed','pending') DEFAULT 'pending',
  meta JSON DEFAULT NULL,
  FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS orders (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  order_uid VARCHAR(100) UNIQUE,
  user_id INT NOT NULL,
  shop_id INT NOT NULL,
  items JSON,
  total_amount DECIMAL(10,2),
  status ENUM('pending','in_progress','completed','cancelled') DEFAULT 'pending',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (shop_id) REFERENCES shops(id)
);

CREATE TABLE IF NOT EXISTS activity_logs (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  actor_id INT NULL,
  actor_role VARCHAR(50),
  action VARCHAR(255),
  target_type VARCHAR(50),
  target_id VARCHAR(255),
  details JSON,
  ip_address VARCHAR(45),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS error_logs (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  level VARCHAR(20),
  message TEXT,
  context JSON,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
