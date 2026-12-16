# Sports Court Booking App
MySQL database project for sports venues, courts, players and bookings. Scripts follow Chapter 5 of the project report.

## Run the project
From this directory, open the MySQL command-line client on a running MySQL 8.0.16+ server. Use a fresh database name sports_court_booking. Run these commands in order:

~~~sql
SOURCE setup.sql
SOURCE reports.sql
SOURCE constraint_tests.sql
~~~

Setup creates four tables and loads 5 venues, 11 courts, 8 players and 24 bookings. The reports cover queries 1–8, the revenue view (query 10), city rankings and court utilisation. Expected revenue is 17660.00 across 22 active or completed bookings.

The constraint tests include query 9. The duplicate slot and invalid time inserts should each raise an error. The count should remain 24. The overlap example is rolled back. Run SOURCE optional_trigger.sql separately after these tests to demonstrate the report’s proposed insert-time overlap check.
