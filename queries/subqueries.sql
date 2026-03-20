-- Deliveries above the overall average distance
SELECT delivery_id, 
       driver_id,
       distance_miles
FROM deliveries
WHERE distance_miles > (
    SELECT AVG(distance_miles)
    FROM deliveries
);


-- Deliveries with the highest package count for each driver
SELECT d1.delivery_id, 
       d1.driver_id, 
       d1.package_count
FROM deliveries d1
WHERE d1.package_count = (
    SELECT MAX(d2.package_count) 
    FROM deliveries d2 
    WHERE d1.driver_id = d2.driver_id
);


-- The most recent delivery event for each delivery
SELECT 
    de1.delivery_id,
    de1.event_time,
    de1.event_type,
    de1.notes
FROM delivery_events de1
WHERE de1.event_time = (
    SELECT MAX(de2.event_time)
    FROM delivery_events de2
    WHERE de2.delivery_id = de1.delivery_id
);


-- Drivers with at least one failed delivery
SELECT dr.driver_id,
       dr.name AS driver_name
FROM drivers dr
WHERE EXISTS (
    SELECT 1
    FROM deliveries dl
    WHERE dr.driver_id = dl.driver_id 
      AND dl.status = 'Failed'
);


-- Customers who have never had a failed delivery
SELECT c.customer_id,
       c.name AS customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM deliveries dl
    WHERE c.customer_id = dl.customer_id 
      AND dl.status = 'Failed'
);


-- Deliveries with more than the average number of events
SELECT delivery_id
FROM delivery_events
GROUP BY delivery_id
HAVING COUNT(*) > (
    SELECT AVG(event_count)
    FROM (
        SELECT COUNT(*) AS event_count
        FROM delivery_events
        GROUP BY delivery_id
    ) t
);


-- Drivers with more than the average number of deliveries
SELECT driver_id,
       name
FROM drivers
WHERE driver_id IN (
    SELECT driver_id
    FROM deliveries
    GROUP BY driver_id
    HAVING COUNT(*) > (
        SELECT AVG(driver_delivery_count)
        FROM (
            SELECT COUNT(*) AS driver_delivery_count
            FROM deliveries
            GROUP BY driver_id
        ) t
    )
);