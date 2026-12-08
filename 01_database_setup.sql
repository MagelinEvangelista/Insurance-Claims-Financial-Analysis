CREATE DATABASE insurance_analytics;
USE insurance_analytics;
SHOW DATABASES;
CREATE TABLE claims (
    claim_id INT PRIMARY KEY,
    claim_date DATE,
    claim_type VARCHAR(50),
    state VARCHAR(2),
    status VARCHAR(20),
    reserve_amount DECIMAL(12,2)
);
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    claim_id INT,
    payment_date DATE,
    amount DECIMAL(12,2),
    payment_reference VARCHAR(50)
);
SHOW TABLES;