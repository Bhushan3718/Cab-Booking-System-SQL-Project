select * from customers;
-- List all customers who have at least one completed booking.
SELECT DISTINCT c.customer_id, c.name
FROM Customers c
JOIN Bookings b ON c.customer_id = b.customer_id
WHERE b.status = 'Completed';

--  Show all feedback with a rating below 4.
SELECT f.feedback_id, c.name AS customer, f.rating, f.comments
FROM Feedback f
JOIN Bookings b ON f.booking_id = b.booking_id
JOIN Customers c ON b.customer_id = c.customer_id
WHERE f.rating < 4;

--  Find the total fare paid in completed bookings by each customer.
SELECT c.customer_id, c.name, SUM(t.fare) AS total_fare
FROM Customers c
JOIN Bookings b ON c.customer_id = b.customer_id
JOIN TripDetails t ON b.booking_id = t.booking_id
WHERE b.status = 'Completed'
GROUP BY c.customer_id, c.name;

-- List all drivers' names and their assigned cab numbers.
SELECT d.name AS driver, c.vehicle_no AS cab_number
FROM Drivers d
JOIN Cabs c ON d.driver_id = c.driver_id;

-- Which cab type has generated the highest revenue so far?
SELECT c.cab_type, SUM(t.fare) AS total_revenue
FROM Cabs c
JOIN Bookings b ON c.cab_id = b.cab_id
JOIN TripDetails t ON b.booking_id = t.booking_id
WHERE b.status = 'Completed'
GROUP BY c.cab_type
ORDER BY total_revenue DESC
LIMIT 1;

--  For each pickup location, what is the average trip distance?
SELECT b.pickup_location, AVG(t.distance_km) AS avg_distance
FROM Bookings b
JOIN TripDetails t ON b.booking_id = t.booking_id
WHERE b.status = 'Completed'
GROUP BY b.pickup_location;

-- Which driver has received the lowest average feedback rating?
SELECT d.driver_id, d.name, AVG(f.rating) AS avg_rating
FROM Drivers d
JOIN Bookings b ON d.driver_id = b.driver_id
JOIN Feedback f ON b.booking_id = f.booking_id
GROUP BY d.driver_id, d.name
ORDER BY avg_rating ASC
LIMIT 1;

-- Find all customers whose last booking was cancelled.
SELECT c.customer_id, c.name
FROM Customers c
JOIN Bookings b ON c.customer_id = b.customer_id
WHERE b.booking_time = (
   SELECT MAX(b2.booking_time)
   FROM Bookings b2
   WHERE b2.customer_id = c.customer_id
)
AND b.status = 'Cancelled';

-- List all completed bookings with customer name and cab type
SELECT b.booking_id, c.name AS customer, cb.cab_type
FROM Bookings b
JOIN Customers c ON b.customer_id = c.customer_id
JOIN Cabs cb ON b.cab_id = cb.cab_id
WHERE b.status = 'Completed';

-- Count total number of bookings for each status
SELECT status, COUNT(*) AS total_bookings
FROM Bookings
GROUP BY status;

-- List all completed bookings with customer name and cab type
SELECT b.booking_id, c.name AS customer, cb.cab_type
FROM Bookings b
JOIN Customers c ON b.customer_id = c.customer_id
JOIN Cabs cb ON b.cab_id = cb.cab_id
WHERE b.status = 'Completed';

-- Find the driver who completed the highest number of trips
SELECT d.driver_id, d.name, COUNT(*) AS total_trips
FROM Drivers d
JOIN Bookings b ON d.driver_id = b.driver_id
WHERE b.status = 'Completed'
GROUP BY d.driver_id, d.name
ORDER BY total_trips DESC
LIMIT 1;

-- Find average fare per cab type
SELECT c.cab_type, AVG(t.fare) AS avg_fare
FROM Cabs c
JOIN Bookings b ON c.cab_id = b.cab_id
JOIN TripDetails t ON b.booking_id = t.booking_id
WHERE b.status = 'Completed'
GROUP BY c.cab_type;

-- List customers who have never cancelled a booking
SELECT c.customer_id, c.name
FROM Customers c
WHERE c.customer_id NOT IN (
    SELECT customer_id
    FROM Bookings
    WHERE status = 'Cancelled'
);