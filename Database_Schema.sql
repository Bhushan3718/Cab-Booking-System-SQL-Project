create database cabbooking;
use cabbooking;

-- Customers Table
CREATE TABLE Customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  registration_date DATE
);

-- Drivers Table
CREATE TABLE Drivers (
  driver_id INT PRIMARY KEY,
  name VARCHAR(100),
  phone VARCHAR(15),
  license_no VARCHAR(20)
);

-- Cabs Table
CREATE TABLE Cabs (
  cab_id INT PRIMARY KEY,
  vehicle_no VARCHAR(20),
  cab_type VARCHAR(20),       -- e.g. 'Sedan', 'SUV'
  driver_id INT,
  FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id)
);

-- Bookings Table
CREATE TABLE Bookings (
  booking_id INT PRIMARY KEY,
  customer_id INT,
  cab_id INT,
  driver_id INT,
  booking_time DATETIME,
  pickup_location VARCHAR(100),
  dropoff_location VARCHAR(100),
  status VARCHAR(20),                 -- 'Completed', 'Cancelled', 'Ongoing'
  cancellation_reason VARCHAR(100),
  FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
  FOREIGN KEY (cab_id) REFERENCES Cabs(cab_id),
  FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id)
);

-- TripDetails Table
CREATE TABLE TripDetails (
  trip_id INT PRIMARY KEY,
  booking_id INT,
  trip_start_time DATETIME,
  trip_end_time DATETIME,
  distance_km DECIMAL(6,2),
  fare DECIMAL(10,2),
  FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);

-- Feedback Table
CREATE TABLE Feedback (
  feedback_id INT PRIMARY KEY,
  booking_id INT,
  rating DECIMAL(2,1),
  comments VARCHAR(255),
  feedback_time DATETIME,
  FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);
