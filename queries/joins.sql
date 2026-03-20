-- Show each delivery with the customer's name
SELECT d.delivery_id,
       d.delivery_date,
       d.status,
       c.name AS customer_name
FROM deliveries d
INNER JOIN customers c
    ON d.customer_id = c.customer_id;


-- Show each delivery with the driver's name
SELECT d.delivery_id,
       d.delivery_date,
       d.status,
       dr.name AS driver_name
FROM deliveries d
INNER JOIN drivers dr
    ON d.driver_id = dr.driver_id;


-- Show each delivery with both the customer name and driver name
SELECT d.delivery_id,
       d.delivery_date,
       d.status,
       c.name AS customer_name,
       dr.name AS driver_name
FROM deliveries d
INNER JOIN customers c
    ON d.customer_id = c.customer_id
INNER JOIN drivers dr
    ON d.driver_id = dr.driver_id;


-- Show deliveries along with the customer's city
SELECT d.delivery_id,
       d.delivery_date,
       d.status,
       c.name AS customer_name,
       c.city
FROM deliveries d
INNER JOIN customers c
    ON d.customer_id = c.customer_id;


-- Show deliveries made for customers in Mesquite
SELECT d.delivery_id,
       d.driver_id,
       d.delivery_date,
       d.status,
       c.name AS customer_name,
       c.city
FROM deliveries d
INNER JOIN customers c
    ON d.customer_id = c.customer_id
WHERE c.city = 'Mesquite';


-- Show every delivery event along with the delivery's final status
SELECT de.event_id,
       de.delivery_id,
       de.event_time,
       de.event_type,
       d.status
FROM delivery_events de
INNER JOIN deliveries d
    ON de.delivery_id = d.delivery_id;


-- Show every delivery event with the customer name
SELECT de.event_id,
       de.delivery_id,
       de.event_time,
       de.event_type,
       c.name AS customer_name
FROM delivery_events de
INNER JOIN deliveries d
    ON de.delivery_id = d.delivery_id
INNER JOIN customers c
    ON d.customer_id = c.customer_id;


-- Show every delivery event with the driver name
SELECT de.event_id,
       de.delivery_id,
       de.event_time,
       de.event_type,
       dr.name AS driver_name
FROM delivery_events de
INNER JOIN deliveries d
    ON de.delivery_id = d.delivery_id
INNER JOIN drivers dr
    ON d.driver_id = dr.driver_id;


-- Show all failed deliveries with the customer name and driver name
SELECT d.delivery_id,
       d.delivery_date,
       d.status,
       c.name AS customer_name,
       dr.name AS driver_name
FROM deliveries d
INNER JOIN customers c
    ON d.customer_id = c.customer_id
INNER JOIN drivers dr
    ON d.driver_id = dr.driver_id
WHERE d.status = 'Failed';


-- Show delivery events for deliveries that ultimately failed
SELECT de.event_id,
       de.delivery_id,
       de.event_time,
       de.event_type,
       de.notes,
       d.status
FROM delivery_events de
INNER JOIN deliveries d
    ON de.delivery_id = d.delivery_id
WHERE d.status = 'Failed';