CREATE DATABASE IF NOT EXISTS delivery_ops;
USE delivery_ops;

DROP TABLE IF EXISTS delivery_events;
DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS drivers;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers ( 
    -- parent to deliveries
    customer_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    city VARCHAR(25) NOT NULL,
    segment VARCHAR(25) NOT NULL
);

CREATE TABLE drivers ( 
    -- parent to deliveries
    driver_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    hub VARCHAR(25) NOT NULL
);

CREATE TABLE deliveries ( 
    -- child table to customers drivers; parent to delivery_events
    delivery_id INT PRIMARY KEY,
    customer_id INT NOT NULL, 
    -- connection between deliveries and customers tables
    driver_id INT NOT NULL, 
    -- connection between deliveries and drivers tables
    delivery_date DATE NOT NULL,
    promised_date DATE NULL,
    delivered_at DATETIME NULL, 
    -- allow NULL if delivery not fulfilled
    status VARCHAR(25) NOT NULL,
    package_count INT NOT NULL,
    distance_miles DECIMAL(6,2) NOT NULL,

    CONSTRAINT fk_deliveries_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),

    CONSTRAINT fk_deliveries_driver
        FOREIGN KEY (driver_id) REFERENCES drivers(driver_id),
    
    CONSTRAINT chk_package_count_nonneg CHECK (package_count >= 0),

    CONSTRAINT chk_distance_nonneg CHECK (distance_miles >= 0),

    CONSTRAINT chk_delivery_status CHECK (status IN ('Delivered', 'Failed', 'InProgress'))
);

CREATE TABLE delivery_events ( 
    -- child table to deliveries
    event_id INT PRIMARY KEY,
    delivery_id INT NOT NULL, 
    -- connection between delivery_events and deliveries tables
    event_time DATETIME NOT NULL,
    event_type VARCHAR(50) NOT NULL,
    notes TEXT NULL, 
    -- allow nulls since a note isn't always necessary

    CONSTRAINT fk_events_delivery
        FOREIGN KEY (delivery_id) REFERENCES deliveries(delivery_id)
        ON DELETE CASCADE 
        -- delivery_events are dependent records: if a delivery disappears, then events tied to it should as well
);