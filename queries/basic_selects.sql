-- View basic customer fields
SELECT customer_id, name 
FROM customers;

-- View basic driver fields
SELECT driver_id, name 
FROM drivers;

-- View basic delivery fields
SELECT delivery_id, customer_id, driver_id, delivery_date
FROM deliveries;


-- View basic fields of delivery events
SELECT event_id, delivery_id, event_type
FROM delivery_events;


-- View customer names and their city
SELECT name, city
FROM customers;


-- View basic fields of deliveries ordered by scheduled date
SELECT delivery_id, customer_id, driver_id, delivery_date
FROM deliveries
ORDER BY delivery_date ASC;


-- View all unique delivery statuses
SELECT DISTINCT status
FROM deliveries;


-- View all unique event types
SELECT DISTINCT event_type 
FROM delivery_events;


-- View basic fields for fulfilled late deliveries
SELECT delivery_id
FROM deliveries
WHERE promised_date < delivered_at; -- discards any in-progress deliveries (delivered_at = NULL)


--View basic fields for deliveries that have not yet been completed
SELECT delivery_id, driver_id, status 
FROM deliveries
WHERE delivered_at IS NULL;


-- View deliveries that have been fulfilled
SELECT delivery_id, driver_id, delivery_date
FROM deliveries
WHERE status = 'Delivered';


-- View deliveries from January 14th and onward
SELECT delivery_id, driver_id, delivery_date
FROM deliveries
WHERE delivery_date >= '2026-01-14';