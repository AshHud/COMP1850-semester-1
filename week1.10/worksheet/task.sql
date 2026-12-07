-- W1
SELECT m.membership, COUNT(*) AS num_of_trips, ROUND(SUM(cost), 2) AS sum_of_cost
FROM trips t JOIN members m
ON t.member_id = m.member_id
GROUP BY m.membership
ORDER BY num_of_trips DESC;
-- W2
SELECT m.first_name, m.last_name, COUNT(*) AS num_of_trips
FROM trips t JOIN members m
ON t.member_id = m.member_id
GROUP BY last_name
HAVING COUNT(*) > 10
ORDER BY num_of_trips DESC, last_name ASC;
-- W3
SELECT t.trip_id, m.last_name, s.name, t.duration_mins
FROM trips t JOIN members m
ON t.member_id = m.member_id
JOIN stations s
ON t.start_station = s.station_id
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;
-- W4
SELECT s.name, COUNT(*) AS trip_count
FROM trips t JOIN stations s
ON t.start_station = s.station_id
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.name
HAVING COUNT(*) > 5
ORDER BY trip_count DESC, s.name ASC;
-- W5
SELECT m.last_name, ROUND(SUM(t.cost), 2) AS total_cost
FROM trips t JOIN members m
ON t.member_id = m.member_id
JOIN bikes b
ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.member_id
HAVING ROUND(SUM(t.cost), 2) > 50
ORDER BY ROUND(SUM(t.cost), 2) DESC;