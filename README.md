# Sports Court Booking App

A MySQL database for managing sports court reservations. Each booking records who reserved a court, where and when they play, the amount charged, and the booking status. The project uses this data to answer questions such as **Which venue earned the most?**, **Which courts have never been booked?**, and **How many hours was each court in use?**

[Read the project report (PDF)](docs/Sports_Court_Booking_DBMS_Project_Report_Final.pdf) · [View the ER diagram](docs/er-diagram.png)

## Database design

![ER diagram of Venue, Court, Player and Booking](docs/er-diagram.png)

A venue has multiple courts. Each booking connects one player to one court for a specific date and time. The booking stores its own amount so historical revenue figures stay accurate when a court’s hourly price changes.

## Run in MySQL

Use a running **MySQL 8.0.16 or later** server. Download or clone the repository, open a terminal in its root directory, and connect with `mysql -u root -p` or another MySQL account with database creation privileges.

At the `mysql>` prompt, run these commands in order. The setup script creates a database named `sports_court_booking` and expects a fresh database for the first run.

```sql
SOURCE setup.sql
SOURCE reports.sql
SOURCE constraint_tests.sql
```

| Script | What it demonstrates |
| --- | --- |
| [setup.sql](setup.sql) | Creates the four tables and loads 5 venues, 11 courts, 8 players and 24 bookings. |
| [reports.sql](reports.sql) | Runs queries 1–8, creates the revenue view for query 10, ranks venues within each city and calculates booked hours per court. |
| [constraint_tests.sql](constraint_tests.sql) | Runs query 9 and the invalid-time test, checks for overlaps, then rolls back a demonstration booking. |
| [optional_trigger.sql](optional_trigger.sql) | Adds a before-insert trigger that checks for overlapping reservations. Run this separately after the constraint tests. |

## Expected results

The report gives the following figures for the supplied sample data. Revenue queries exclude cancelled bookings.

| Check | Expected result |
| --- | --- |
| Booking statuses | 18 completed, 4 confirmed, 2 cancelled |
| Total revenue from completed and confirmed bookings | ₹17,660 |
| Highest-revenue venue | Koramangala Sports Arena, ₹8,000 |
| Bookings by sport, excluding cancellations | Badminton 13, Football 7, Tennis 2, Cricket 0 |
| Courts with no bookings | Court 9 (Cricket) and Court 11 (Tennis) |

## How the booking rules work

The first two inserts in `constraint_tests.sql` should produce errors. One repeats an existing court, date and start time. The other sets the end time earlier than the start time. After both rejections, the booking count should still be **24**.

A different start time can still overlap an existing reservation. The script demonstrates this with a proposed **18:30–19:30** booking that overlaps both **18:00–19:00** and **19:00–20:00**. The optional trigger illustrates how to reject that insert. Concurrent booking requests would require additional transaction handling.
