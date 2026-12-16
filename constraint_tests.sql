USE sports_court_booking;

-- Query 9: expect duplicate slot error.

INSERT INTO Booking
    (booking_id, court_id, player_id, booking_date, start_time, end_time, amount, status)
VALUES
    (25, 1, 5, '2026-11-02', '18:00:00', '19:00:00', 350.00, 'Confirmed');

-- Expect invalid time error.

INSERT INTO Booking
    (booking_id, court_id, player_id, booking_date, start_time, end_time, amount, status)
VALUES
    (26, 4, 5, '2026-11-25', '19:00:00', '18:00:00', 300.00, 'Confirmed');

SELECT COUNT(*) FROM Booking;

SELECT COUNT(*) AS conflicting_bookings
FROM   Booking
WHERE court_id      = 1
  AND booking_date = '2026-11-02'
  AND status       <> 'Cancelled'
  AND '18:30:00' < end_time       -- requested start is before an existing end
  AND '19:30:00' > start_time;    -- requested end is after an existing start

START TRANSACTION;

INSERT INTO Booking
    (booking_id, court_id, player_id, booking_date, start_time, end_time, amount, status)
VALUES
    (27, 1, 5, '2026-11-02', '18:30:00', '19:30:00', 350.00, 'Confirmed');

ROLLBACK;
