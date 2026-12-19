CREATE DATABASE IF NOT EXISTS telecom_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE telecom_db;

CREATE TABLE IF NOT EXISTS customers (
 id INT AUTO_INCREMENT PRIMARY KEY,
 first_name VARCHAR(80) NOT NULL,
 last_name VARCHAR(80) NOT NULL,
 phone VARCHAR(20) NOT NULL UNIQUE,
 email VARCHAR(120),
 city VARCHAR(80),
 status ENUM('ACTIVE','INACTIVE') NOT NULL DEFAULT 'ACTIVE',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS plans (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 data_gb INT NOT NULL,
 validity_days INT NOT NULL,
 price DECIMAL(10,2) NOT NULL,
 description VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS subscriptions (
 id INT AUTO_INCREMENT PRIMARY KEY,
 customer_id INT NOT NULL,
 plan_id INT NOT NULL,
 start_date DATE NOT NULL,
 end_date DATE NOT NULL,
 status ENUM('ACTIVE','EXPIRED','CANCELLED') NOT NULL DEFAULT 'ACTIVE',
 FOREIGN KEY (customer_id) REFERENCES customers(id),
 FOREIGN KEY (plan_id) REFERENCES plans(id)
);

CREATE TABLE IF NOT EXISTS usage_records (
 id BIGINT AUTO_INCREMENT PRIMARY KEY,
 subscription_id INT NOT NULL,
 usage_date DATE NOT NULL,
 data_used_mb DECIMAL(10,2) NOT NULL,
 call_minutes INT NOT NULL DEFAULT 0,
 sms_count INT NOT NULL DEFAULT 0,
 FOREIGN KEY (subscription_id) REFERENCES subscriptions(id)
);

INSERT IGNORE INTO customers(first_name,last_name,phone,email,city,status) VALUES
('Aarav','Sharma','9876500001','aarav@example.com','Pune','ACTIVE'),
('Diya','Patil','9876500002','diya@example.com','Mumbai','ACTIVE'),
('Rohan','Kulkarni','9876500003','rohan@example.com','Hyderabad','ACTIVE'),
('Meera','Joshi','9876500004','meera@example.com','Nashik','INACTIVE');

INSERT INTO plans(name,data_gb,validity_days,price,description)
SELECT 'Starter 1GB',28,28,199,'1 GB daily data, unlimited voice and 100 SMS/day'
WHERE NOT EXISTS (SELECT 1 FROM plans WHERE name='Starter 1GB');
INSERT INTO plans(name,data_gb,validity_days,price,description)
SELECT 'Smart 2GB',56,28,299,'2 GB daily data, unlimited voice and 100 SMS/day'
WHERE NOT EXISTS (SELECT 1 FROM plans WHERE name='Smart 2GB');
INSERT INTO plans(name,data_gb,validity_days,price,description)
SELECT 'Max 3GB',84,56,599,'3 GB daily data, unlimited voice and 100 SMS/day'
WHERE NOT EXISTS (SELECT 1 FROM plans WHERE name='Max 3GB');

INSERT INTO subscriptions(customer_id,plan_id,start_date,end_date,status)
SELECT c.id,p.id,CURDATE(),DATE_ADD(CURDATE(),INTERVAL 28 DAY),'ACTIVE'
FROM customers c JOIN plans p ON p.name='Smart 2GB'
WHERE c.phone='9876500001'
AND NOT EXISTS (SELECT 1 FROM subscriptions s WHERE s.customer_id=c.id AND s.plan_id=p.id);
