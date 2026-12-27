USE eventhub_db;

-- Start fresh (this file only touches the events and bookings tables)
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS events;

CREATE TABLE events (
id INT AUTO_INCREMENT PRIMARY KEY,
organizer_id INT NOT NULL,
title VARCHAR(100) NOT NULL,
category VARCHAR(50) NOT NULL,
venue VARCHAR(100) NOT NULL,
event_date DATE NOT NULL,
seat_type VARCHAR(30) NOT NULL,
price DECIMAL(8,2) NOT NULL,
total_seats INT NOT NULL DEFAULT 100,
status VARCHAR(10) NOT NULL DEFAULT 'Pending'
);

CREATE TABLE bookings (
id INT AUTO_INCREMENT PRIMARY KEY,
event_id INT NOT NULL,
user_id INT NOT NULL,
seats INT NOT NULL,
amount DECIMAL(8,2) NOT NULL,
booking_date DATE NOT NULL
);

-- Categories table (Member 2 owns it; this line only helps if it is missing)
CREATE TABLE IF NOT EXISTS categories (
id INT AUTO_INCREMENT PRIMARY KEY,
category_name VARCHAR(50) NOT NULL
);

-- A few categories, added only if they are not there yet
INSERT INTO categories (category_name) SELECT 'Music' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categories WHERE category_name = 'Music');
INSERT INTO categories (category_name) SELECT 'Education' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categories WHERE category_name = 'Education');
INSERT INTO categories (category_name) SELECT 'Sports' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categories WHERE category_name = 'Sports');
INSERT INTO categories (category_name) SELECT 'Technology' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categories WHERE category_name = 'Technology');

-- Demo users (login: organizer@eventhub.com / Organizer@1234 and attendee@eventhub.com / Attendee@1234)
INSERT INTO users (name, email, mobile, password, role)
SELECT 'Demo Organizer', 'organizer@eventhub.com', '01800000000', '$2y$10$39Hyh2VIxGzuGoHd810QXuckBu/KOpCKNguc14ZwRanGdraZ1d3mO', 'Organizer' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email = 'organizer@eventhub.com');
INSERT INTO users (name, email, mobile, password, role)
SELECT 'Demo Attendee', 'attendee@eventhub.com', '01900000000', '$2y$10$hPQ0lufy0aReXQVbFdjL5ueJjYAyZJl1DaRDi77qbkUTRbZN6Lne.', 'Attendee' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email = 'attendee@eventhub.com');

-- Demo events for the demo organizer
INSERT INTO events (organizer_id, title, category, venue, event_date, seat_type, price, total_seats, status)
SELECT id, 'Winter Music Night', 'Music', 'Dhaka Convention Hall', '2027-01-15', 'VIP', 1500.00, 200, 'Approved' FROM users WHERE email = 'organizer@eventhub.com';
INSERT INTO events (organizer_id, title, category, venue, event_date, seat_type, price, total_seats, status)
SELECT id, 'Tech Talk 2027', 'Technology', 'Sylhet Open Stadium', '2027-02-10', 'Regular', 500.00, 150, 'Approved' FROM users WHERE email = 'organizer@eventhub.com';
INSERT INTO events (organizer_id, title, category, venue, event_date, seat_type, price, total_seats, status)
SELECT id, 'Campus Football Cup', 'Sports', 'Chattogram Club Arena', '2027-03-05', 'Regular', 300.00, 300, 'Pending' FROM users WHERE email = 'organizer@eventhub.com';

-- Demo bookings (dummy data for the Bookings and Sales page)
INSERT INTO bookings (event_id, user_id, seats, amount, booking_date)
SELECT e.id, u.id, 2, 2 * e.price, '2026-12-20' FROM events e, users u WHERE e.title = 'Winter Music Night' AND u.email = 'attendee@eventhub.com';
INSERT INTO bookings (event_id, user_id, seats, amount, booking_date)
SELECT e.id, u.id, 3, 3 * e.price, '2026-12-21' FROM events e, users u WHERE e.title = 'Tech Talk 2027' AND u.email = 'attendee@eventhub.com';
INSERT INTO bookings (event_id, user_id, seats, amount, booking_date)
SELECT e.id, u.id, 1, 1 * e.price, '2026-12-22' FROM events e, users u WHERE e.title = 'Winter Music Night' AND u.email = 'attendee@eventhub.com';
