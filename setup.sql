CREATE DATABASE sports_court_booking;

USE sports_court_booking;

CREATE TABLE Venue (
    venue_id INT            NOT NULL,
    name      VARCHAR(100) NOT NULL,
    city      VARCHAR(50)   NOT NULL,
    CONSTRAINT pk_venue PRIMARY KEY (venue_id),
    CONSTRAINT uq_venue_name_city UNIQUE (name, city)
);

CREATE TABLE Player (
    player_id INT            NOT NULL,
    name       VARCHAR(100) NOT NULL,
    phone      VARCHAR(15)   NOT NULL,
    CONSTRAINT pk_player PRIMARY KEY (player_id),
    CONSTRAINT uq_player_phone UNIQUE (phone)
);

CREATE TABLE Court (
    court_id         INT          NOT NULL,
    venue_id         INT          NOT NULL,
    sport            VARCHAR(30)  NOT NULL,
    price_per_hour DECIMAL(8,2) NOT NULL,
    CONSTRAINT pk_court PRIMARY KEY (court_id),
    CONSTRAINT fk_court_venue FOREIGN KEY (venue_id)
        REFERENCES Venue (venue_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_court_price CHECK (price_per_hour > 0)
);

CREATE TABLE Booking (
    booking_id    INT           NOT NULL,
    court_id      INT           NOT NULL,
    player_id     INT           NOT NULL,
    booking_date DATE           NOT NULL,
    start_time    TIME          NOT NULL,
    end_time      TIME          NOT NULL,
    amount        DECIMAL(8,2) NOT NULL,
    status        VARCHAR(15)   NOT NULL DEFAULT 'Confirmed',
    CONSTRAINT pk_booking PRIMARY KEY (booking_id),
    CONSTRAINT fk_booking_court FOREIGN KEY (court_id)
        REFERENCES Court (court_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_booking_player FOREIGN KEY (player_id)
        REFERENCES Player (player_id)
         ON UPDATE CASCADE ON DELETE RESTRICT,
     CONSTRAINT uq_booking_slot UNIQUE (court_id, booking_date, start_time),
     CONSTRAINT chk_booking_time CHECK (end_time > start_time),
     CONSTRAINT chk_booking_amount CHECK (amount >= 0),
     CONSTRAINT chk_booking_status
         CHECK (status IN ('Confirmed', 'Completed', 'Cancelled'))
);

INSERT INTO Venue (venue_id, name, city) VALUES
    (1, 'Koramangala Sports Arena', 'Bengaluru'),
    (2, 'Indiranagar Play Hub', 'Bengaluru'),
    (3, 'Whitefield Sports Club', 'Bengaluru'),
    (4, 'Gachibowli Sports Complex', 'Hyderabad'),
    (5, 'Madhapur Game Zone', 'Hyderabad');

INSERT INTO Court (court_id, venue_id, sport, price_per_hour) VALUES
    (1, 1, 'Badminton', 350.00),
    (2, 1, 'Football', 1200.00),
    (3, 1, 'Badminton', 450.00),
    (4, 2, 'Badminton', 300.00),
    (5, 2, 'Tennis', 600.00),
    (6, 3, 'Football', 1000.00),
    (7, 3, 'Badminton', 400.00),
    (8, 4, 'Badminton', 380.00),
    (9, 4, 'Cricket', 900.00),
    (10, 5, 'Football', 1100.00),
    (11, 5, 'Tennis', 550.00);

INSERT INTO Player (player_id, name, phone) VALUES
    (1, 'Arjun Rao', '9876500001'),
    (2, 'Meera Nair', '9876500002'),
    (3, 'Rohit Sharma', '9876500003'),
    (4, 'Sneha Iyer', '9876500004'),
    (5, 'Karthik Reddy', '9876500005'),
    (6, 'Ananya Das', '9876500006'),
    (7, 'Vikram Singh', '9876500007'),
    (8, 'Divya Menon', '9876500008');

INSERT INTO Booking (booking_id, court_id, player_id, booking_date, start_time, end_time, amount,
status) VALUES
    (1, 1, 1, '2026-11-02', '18:00:00', '19:00:00', 350.00, 'Completed'),
    (2, 1, 2, '2026-11-02', '19:00:00', '20:00:00', 350.00, 'Completed'),
    (3, 2, 1, '2026-11-03', '20:00:00', '22:00:00', 2400.00, 'Completed'),
    (4, 3, 3, '2026-11-04', '18:00:00', '19:00:00', 450.00, 'Completed'),
    (5, 4, 2, '2026-11-05', '07:00:00', '08:00:00', 300.00, 'Completed'),
    (6, 5, 4, '2026-11-05', '17:00:00', '18:00:00', 600.00, 'Completed'),
    (7, 6, 3, '2026-11-06', '19:00:00', '21:00:00', 2000.00, 'Completed'),
    (8, 7, 5, '2026-11-07', '06:00:00', '07:00:00', 400.00, 'Completed'),
    (9, 1, 1, '2026-11-09', '18:00:00', '19:00:00', 350.00, 'Completed'),
    (10, 2, 3, '2026-11-10', '20:00:00', '21:00:00', 1200.00, 'Completed'),
    (11, 8, 5, '2026-11-11', '18:00:00', '19:00:00', 380.00, 'Completed'),
    (12, 10, 6, '2026-11-12', '21:00:00', '22:00:00', 1100.00, 'Completed'),
(13, 7, 1, '2026-11-13', '07:00:00', '08:00:00', 400.00, 'Completed'),
(14, 3, 2, '2026-11-14', '18:00:00', '20:00:00', 900.00, 'Completed'),
(15, 1, 4, '2026-11-15', '18:00:00', '19:00:00', 350.00, 'Cancelled'),
(16, 6, 6, '2026-11-16', '20:00:00', '21:00:00', 1000.00, 'Completed'),
(17, 8, 7, '2026-11-17', '19:00:00', '20:00:00', 380.00, 'Completed'),
(18, 10, 5, '2026-11-18', '20:00:00', '22:00:00', 2200.00, 'Completed'),
(19, 4, 4, '2026-11-19', '06:00:00', '07:00:00', 300.00, 'Confirmed'),
(20, 2, 7, '2026-11-20', '21:00:00', '22:00:00', 1200.00, 'Completed'),
(21, 3, 3, '2026-11-21', '18:00:00', '19:00:00', 450.00, 'Confirmed'),
(22, 7, 2, '2026-11-22', '07:00:00', '08:00:00', 400.00, 'Cancelled'),
(23, 5, 6, '2026-11-23', '18:00:00', '19:00:00', 600.00, 'Confirmed'),
(24, 1, 3, '2026-11-24', '19:00:00', '20:00:00', 350.00, 'Confirmed');
