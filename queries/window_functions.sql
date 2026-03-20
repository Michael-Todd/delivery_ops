-- Rank drivers by number of deliveries
SELECT 
    dr.driver_id,
    dr.name AS driver_name,
    COUNT(dl.delivery_id) AS num_deliveries,
    RANK() OVER (ORDER BY COUNT(dl.delivery_id) DESC) AS delivery_rank
FROM drivers dr
LEFT JOIN deliveries dl
    ON dr.driver_id = dl.driver_id
GROUP BY dr.driver_id, dr.name
ORDER BY num_deliveries DESC, dr.name;


-- Select the most recent delivery event for each delivery
SELECT delivery_id, event_time, event_type, notes
FROM (
    SELECT 
        delivery_id,
        event_time,
        event_type,
        notes,
        ROW_NUMBER() OVER (
            PARTITION BY delivery_id
            ORDER BY event_time DESC
        ) AS rn
    FROM delivery_events
) ranked
WHERE rn = 1;


-- Display delivery events for each delivery sequentially
SELECT 
    delivery_id,
    event_id,
    event_time,
    event_type,
    ROW_NUMBER() OVER (
        PARTITION BY delivery_id
        ORDER BY event_time ASC
    ) AS event_order
FROM delivery_events
ORDER BY delivery_id, event_time;


-- Display delivery events in conjunction with the previous event's time
SELECT 
    delivery_id,
    event_id,
    event_time,
    event_type,
    LAG(event_time) OVER (
        PARTITION BY delivery_id
        ORDER BY event_time ASC
    ) AS time_previous_event
FROM delivery_events
ORDER BY delivery_id, event_time;