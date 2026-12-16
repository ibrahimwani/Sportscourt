USE sports_court_booking;

-- Badminton Courts Sorted by Price
SELECT c.court_id, v.name AS venue_name, v.city, c.sport, c.price_per_hour
FROM   Court c
JOIN   Venue v ON c.venue_id = v.venue_id
WHERE c.sport = 'Badminton'
  AND v.city = 'Bengaluru'
ORDER BY c.price_per_hour ASC;

-- Revenue Per Venue
SELECT v.venue_id, v.name AS venue_name, SUM(b.amount) AS total_revenue
FROM   Venue v
JOIN   Court c   ON c.venue_id = v.venue_id
JOIN   Booking b ON b.court_id = c.court_id
WHERE b.status <> 'Cancelled'
GROUP BY v.venue_id, v.name
ORDER BY total_revenue DESC;

-- Number of Bookings Per Sport
SELECT c.sport, COUNT(b.booking_id) AS total_bookings
FROM   Court c
LEFT JOIN Booking b
       ON b.court_id = c.court_id
      AND b.status <> 'Cancelled'
GROUP BY c.sport
ORDER BY total_bookings DESC, c.sport;

-- Venues With More Than 3 Bookings
SELECT v.venue_id, v.name AS venue_name, COUNT(b.booking_id) AS total_bookings
FROM   Venue v
JOIN   Court c   ON c.venue_id = v.venue_id
JOIN   Booking b ON b.court_id = c.court_id
WHERE b.status <> 'Cancelled'
GROUP BY v.venue_id, v.name
HAVING COUNT(b.booking_id) > 3
ORDER BY total_bookings DESC, v.venue_id;

-- Booking Details
SELECT b.booking_id, p.name AS player_name,
       v.name AS venue_name, c.sport,
       b.booking_date, b.start_time, b.end_time,
       b.amount, b.status
FROM   Booking b
JOIN   Player p ON p.player_id = b.player_id
JOIN   Court c ON c.court_id = b.court_id
JOIN   Venue v ON v.venue_id = c.venue_id
ORDER BY b.booking_date, b.start_time;

-- Courts Never Booked
SELECT c.court_id, v.name AS venue_name, c.sport, c.price_per_hour
FROM   Court c
JOIN   Venue v ON v.venue_id = c.venue_id
LEFT JOIN Booking b ON b.court_id = c.court_id
WHERE b.booking_id IS NULL
ORDER BY c.court_id;

-- Players Who Booked More Than the Average Number of Bookings
SELECT p.player_id, p.name, COUNT(b.booking_id) AS total_bookings
FROM    Player p
JOIN    Booking b ON b.player_id = p.player_id
WHERE b.status <> 'Cancelled'
GROUP BY p.player_id, p.name
HAVING COUNT(b.booking_id) > (
         SELECT AVG(player_total)
         FROM (SELECT COUNT(*) AS player_total
                 FROM   Booking
                 WHERE status <> 'Cancelled'
                 GROUP BY player_id) AS per_player
      )
ORDER BY total_bookings DESC, p.name;

-- Players Who Played Both Badminton and Football
SELECT p.player_id, p.name
FROM   Player p
WHERE p.player_id IN (SELECT b.player_id
                       FROM  Booking b
                       JOIN  Court c ON c.court_id = b.court_id
                       WHERE c.sport = 'Badminton'
                         AND b.status <> 'Cancelled')
  AND p.player_id IN (SELECT b.player_id
                       FROM  Booking b
                       JOIN  Court c ON c.court_id = b.court_id
                       WHERE c.sport = 'Football'
                         AND b.status <> 'Cancelled')
ORDER BY p.name;

-- Create a View
CREATE VIEW vw_venue_revenue AS
SELECT v.venue_id, v.name AS venue_name, v.city,
       SUM(b.amount) AS total_revenue
FROM   Venue v
JOIN   Court c   ON c.venue_id = v.venue_id
JOIN   Booking b ON b.court_id = c.court_id
WHERE b.status <> 'Cancelled'
GROUP BY v.venue_id, v.name, v.city;

SELECT * FROM vw_venue_revenue
ORDER BY total_revenue DESC;

SELECT city, venue_name, total_revenue,
       RANK() OVER (PARTITION BY city
                    ORDER BY total_revenue DESC) AS revenue_rank
FROM   vw_venue_revenue
ORDER BY city, revenue_rank;

SELECT c.court_id, v.name AS venue_name, c.sport,
       ROUND(SUM(TIME_TO_SEC(TIMEDIFF(b.end_time, b.start_time))) / 3600, 2)
           AS booked_hours
FROM   Court c
JOIN   Venue v   ON v.venue_id = c.venue_id
JOIN   Booking b ON b.court_id = c.court_id
WHERE b.status <> 'Cancelled'
GROUP BY c.court_id, v.name, c.sport
ORDER BY booked_hours DESC, c.court_id;
