/*
FOREX Database Schema

RDBMS: MySQL Server 8.3
*/

CREATE SCHEMA FOREX;

USE FOREX;

CREATE TABLE currency (
	code CHAR(3) PRIMARY KEY,
    name VARCHAR(50) NOT NULL    
);

CREATE TABLE global_base_currency(
	code CHAR(3) PRIMARY KEY,
    FOREIGN KEY (code) REFERENCES currency(code)
);

CREATE TABLE global_base_exchange_rate (
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    base_currency CHAR(3) NOT NULL,
    target_currency CHAR(3) NOT NULL,
    rate DECIMAL(10, 2) NOT NULL,
    rate_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (base_currency) REFERENCES global_base_currency(code),
    FOREIGN KEY (target_currency) REFERENCES currency(code),
    INDEX rate_index (base_currency, target_currency, rate_timestamp)
);

CREATE TABLE exchange_rate (
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    source_currency CHAR(3) NOT NULL,
    target_currency CHAR(3) NOT NULL,
    rate DECIMAL(10, 2) NOT NULL,
    rate_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (source_currency) REFERENCES currency(code),
    FOREIGN KEY (target_currency) REFERENCES currency(code),
    INDEX rate_index (source_currency, target_currency, rate_timestamp)
);

INSERT INTO currency
VALUES
	('USD', 'USA Doller'),
    ('EUR', 'Europe Euro'),
    ('INR', 'India Rupee');

INSERT INTO global_base_currency VALUES('USD');

INSERT INTO global_base_exchange_rate(base_currency, target_currency, rate)
VALUES
	('USD', 'EUR', 0.88),
    ('USD', 'INR', 94.36);
	
INSERT INTO exchange_rate(source_currency, target_currency, rate)
SELECT eur.target_currency, inr.target_currency, (inr.rate/eur.rate)
FROM global_base_exchange_rate eur
JOIN global_base_exchange_rate inr
ON eur.base_currency = inr.base_currency
WHERE eur.target_currency = 'EUR'
AND inr.target_currency = 'INR';