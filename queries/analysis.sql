-- Display the number of deliveries each driver makes for each date
SELECT dr.driver_id,
       dr.name AS driver_name,
       dl.delivery_date,
       COUNT(*) AS num_deliveries
FROM drivers dr
INNER JOIN deliveries dl
  ON dr.driver_id = dl.driver_id
GROUP BY dr.driver_id, dr.name, dl.delivery_date
ORDER BY dl.delivery_date, dr.driver_id;


-- Classify each delivery as On Time, Late, or Not Delivered
SELECT delivery_id,
       driver_id,
       delivery_date,
       CASE
           WHEN delivered_at IS NULL THEN 'Not Delivered'
           WHEN delivered_at > promised_date THEN 'Late'
           ELSE 'On Time'
       END AS delivery_status
FROM deliveries;


-- Display the number of deliveries at each level of promptness
SELECT
    CASE
        WHEN delivered_at IS NULL THEN 'Not Delivered'
        WHEN delivered_at > promised_date THEN 'Late'
        ELSE 'On Time'
    END AS delivery_status,
    COUNT(*) AS num_deliveries
FROM deliveries
GROUP BY
    CASE
        WHEN delivered_at IS NULL THEN 'Not Delivered'
        WHEN delivered_at > promised_date THEN 'Late'
        ELSE 'On Time'
    END;


-- For completed deliveries, calculate total deliveries, on-time deliveries, and on-time rate
SELECT
    COUNT(*) AS total_deliveries,
    SUM(CASE 
            WHEN delivered_at <= promised_date THEN 1 
            ELSE 0 
        END) AS on_time_deliveries,
    SUM(CASE 
            WHEN delivered_at <= promised_date THEN 1 
            ELSE 0 
        END) * 1.0 / COUNT(*) AS on_time_rate
FROM deliveries
WHERE delivered_at IS NOT NULL;


-- Return the most recent event for each delivery with driver information
SELECT dl.delivery_id,
       dr.name AS driver_name,
       dl.status,
       de1.event_time,
       de1.event_type
FROM deliveries dl
INNER JOIN delivery_events de1
  ON dl.delivery_id = de1.delivery_id
INNER JOIN drivers dr
  ON dr.driver_id = dl.driver_id
WHERE de1.event_time = (
    SELECT MAX(de2.event_time)
    FROM delivery_events de2
    WHERE de2.delivery_id = de1.delivery_id
);


-- The time between delivery events for each delivery
SELECT event_id,
       delivery_id,
       event_type,
       event_time,
       LAG(event_time) OVER (
           PARTITION BY delivery_id
           ORDER BY event_time
       ) AS previous_event_time,
       event_time - LAG(event_time) OVER (
           PARTITION BY delivery_id
           ORDER BY event_time
       ) AS time_between_events
FROM delivery_events
ORDER BY delivery_id, event_time;


-- Rank drivers by their number of deliveries
SELECT driver_id,
       name AS driver_name,
       num_deliveries,
       RANK() OVER (ORDER BY num_deliveries DESC) AS delivery_rank
FROM (
    SELECT dr.driver_id,
           dr.name,
           COUNT(dl.delivery_id) AS num_deliveries
    FROM drivers dr
    LEFT JOIN deliveries dl
      ON dr.driver_id = dl.driver_id
    GROUP BY dr.driver_id, dr.name
) t;


-- Rank drivers by their number of deliveries by day
WITH driver_counts AS (
    SELECT dr.driver_id,
           dr.name AS driver_name,
           dl.delivery_date,
           COUNT(dl.delivery_id) AS num_deliveries
    FROM drivers dr
    LEFT JOIN deliveries dl
      ON dr.driver_id = dl.driver_id
    GROUP BY dr.driver_id, dr.name, dl.delivery_date
)
SELECT driver_id,
       driver_name,
       delivery_date,
       num_deliveries,
       RANK() OVER (PARTITION BY delivery_date ORDER BY num_deliveries DESC) AS delivery_rank
FROM driver_counts;


-- On-time rate per driver
SELECT dr.driver_id,
       dr.name AS driver_name,
       COUNT(dl.delivery_id) AS total_completed_deliveries,
       SUM(CASE
               WHEN dl.delivered_at <= dl.promised_date THEN 1
               ELSE 0
           END) AS on_time_deliveries,
       SUM(CASE
               WHEN dl.delivered_at <= dl.promised_date THEN 1
               ELSE 0
           END) * 1.0 / COUNT(dl.delivery_id) AS on_time_rate
FROM drivers dr
INNER JOIN deliveries dl
  ON dr.driver_id = dl.driver_id
WHERE dl.delivered_at IS NOT NULL
GROUP BY dr.driver_id, dr.name;