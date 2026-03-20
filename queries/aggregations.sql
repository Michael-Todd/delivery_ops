-- Count the number of deliveries handled by each driver
SELECT dr.driver_id,
       dr.name AS driver_name,
       COUNT(dl.delivery_id) AS num_deliveries
FROM drivers dr
LEFT JOIN deliveries dl
  ON dr.driver_id = dl.driver_id
GROUP BY dr.driver_id, dr.name;


-- Count the number of deliveries with each status
SELECT status,
       COUNT(*) AS num_deliveries
FROM deliveries
GROUP BY status;


-- Find the total number of deliveries for each customer
SELECT c.customer_id,
       c.name AS customer_name,
       COUNT(d.delivery_id) AS num_deliveries
FROM customers c
LEFT JOIN deliveries d
  ON c.customer_id = d.customer_id
GROUP BY c.customer_id, c.name;


-- Count the number of deliveries by customer city
SELECT c.city,
       COUNT(d.delivery_id) AS num_deliveries
FROM customers c
LEFT JOIN deliveries d
  ON c.customer_id = d.customer_id
GROUP BY c.city;


-- Find the total number of packages delivered by each driver
SELECT dr.driver_id,
       dr.name AS driver_name,
       COALESCE(SUM(dl.package_count), 0) AS total_packages_delivered
FROM drivers dr
LEFT JOIN deliveries dl
  ON dr.driver_id = dl.driver_id
GROUP BY dr.driver_id, dr.name;


-- Find the average delivery distance for each driver
SELECT dr.driver_id,
       dr.name AS driver_name,
       AVG(dl.distance_miles) AS avg_delivery_distance
FROM drivers dr
LEFT JOIN deliveries dl
  ON dr.driver_id = dl.driver_id
GROUP BY dr.driver_id, dr.name;


-- Count the number of failed deliveries per driver
SELECT dr.driver_id,
       dr.name AS driver_name,
       COUNT(dl.delivery_id) AS num_failed_deliveries
FROM drivers dr
LEFT JOIN deliveries dl
  ON dr.driver_id = dl.driver_id
     AND dl.status = 'Failed'
GROUP BY dr.driver_id, dr.name;


-- Find the total miles driven by each driver
SELECT dr.driver_id,
       dr.name AS driver_name,
       COALESCE(SUM(dl.distance_miles), 0) AS total_miles_driven
FROM drivers dr
LEFT JOIN deliveries dl
  ON dr.driver_id = dl.driver_id
GROUP BY dr.driver_id, dr.name;


-- Find the average package count per delivery status
SELECT status,
       AVG(package_count) AS avg_package_count
FROM deliveries
GROUP BY status;


-- Find the earliest and latest delivery date in the dataset
SELECT MIN(delivery_date) AS earliest_delivery_date,
       MAX(delivery_date) AS latest_delivery_date
FROM deliveries;


-- Count the number of events recorded for each delivery
-- including deliveries with zero events
SELECT dl.delivery_id,
       COUNT(de.event_id) AS num_events
FROM deliveries dl
LEFT JOIN delivery_events de
  ON dl.delivery_id = de.delivery_id
GROUP BY dl.delivery_id;


-- Find the number of deliveries per driver,
-- but only show drivers with more than 3 deliveries
SELECT dr.driver_id,
       dr.name AS driver_name,
       COUNT(dl.delivery_id) AS num_deliveries
FROM drivers dr
INNER JOIN deliveries dl
  ON dr.driver_id = dl.driver_id
GROUP BY dr.driver_id, dr.name
HAVING COUNT(dl.delivery_id) > 3;