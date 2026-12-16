USE sports_court_booking;

DELIMITER //
CREATE TRIGGER trg_booking_no_overlap
BEFORE INSERT ON Booking
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1
               FROM   Booking b
               WHERE b.court_id       = NEW.court_id
                 AND b.booking_date = NEW.booking_date
                 AND b.status       <> 'Cancelled'
                 AND NEW.start_time < b.end_time
                 AND NEW.end_time    > b.start_time) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Overlapping booking for this court';
    END IF;
END//
DELIMITER ;
