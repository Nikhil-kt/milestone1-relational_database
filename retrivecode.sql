
1. Retrieve all bookings for a given user within a date range
SELECT
    b.booking_id,
    m.movie_name,
    t.theatre_name,
    s.show_time,
    GROUP_CONCAT(se.seat_number) AS seats_booked
FROM Booking b
JOIN Booking_User_Seats bus ON b.booking_id = bus.booking_id
JOIN User u ON bus.user_id = u.user_id
JOIN Show s ON b.show_id = s.show_id
JOIN Movie m ON s.movie_id = m.movie_id
JOIN Screen sc ON s.screen_id = sc.screen_id
JOIN Theatre t ON sc.theatre_id = t.theatre_id
JOIN Seat se ON bus.seat_id = se.seat_id
WHERE u.user_id = 1
  AND b.booking_time BETWEEN '2026-05-01' AND '2026-05-05'
GROUP BY b.booking_id
ORDER BY b.booking_time;

2. Most frequently booked movie with total bookings

SELECT
    m.movie_name,
    COUNT(b.booking_id) AS total_bookings
FROM Booking b
JOIN Show s ON b.show_id = s.show_id
JOIN Movie m ON s.movie_id = m.movie_id
GROUP BY m.movie_id
ORDER BY total_bookings DESC
LIMIT 1;

3. Shows with total booked and available seats

SELECT
    s.show_id,
    m.movie_name,
    s.show_time,

    COUNT(DISTINCT bus.seat_id) AS seats_booked,

    (
        SELECT COUNT(*)
        FROM Seat se
        WHERE se.screen_id = sc.screen_id
    ) - COUNT(DISTINCT bus.seat_id) AS seats_available

FROM Show s
JOIN Movie m ON s.movie_id = m.movie_id
JOIN Screen sc ON s.screen_id = sc.screen_id
JOIN Theatre t ON sc.theatre_id = t.theatre_id

LEFT JOIN Booking b ON b.show_id = s.show_id
LEFT JOIN Booking_User_Seats bus ON bus.booking_id = b.booking_id

WHERE t.theatre_id = 1
  AND DATE(s.show_time) = '2026-05-01'

GROUP BY s.show_id;


4. Transaction for Booking Operation

BEGIN TRANSACTION;

-- Step 1: Check if seats are already booked
SELECT COUNT(*) AS booked_count
FROM Booking_User_Seats bus
JOIN Booking b ON bus.booking_id = b.booking_id
WHERE b.show_id = 1
  AND bus.seat_id IN (1,2,3);

-- Step 2: Insert booking ONLY if seats are available
INSERT INTO Booking (show_id, payment_status)
SELECT 1, 'Pending'
WHERE NOT EXISTS (
    SELECT 1
    FROM Booking_User_Seats bus
    JOIN Booking b ON bus.booking_id = b.booking_id
    WHERE b.show_id = 1
      AND bus.seat_id IN (1,2,3)
);

-- Step 3: Insert seat records ONLY if booking was created
INSERT INTO Booking_User_Seats (booking_id, user_id, seat_id)
SELECT last_insert_rowid(), 1, 1
WHERE changes() > 0
UNION ALL
SELECT last_insert_rowid(), 1, 2
WHERE changes() > 0
UNION ALL
SELECT last_insert_rowid(), 1, 3
WHERE changes() > 0;

COMMIT;