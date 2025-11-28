CREATE DATABASE FlightDB;
USE FlightDB;

create table Passengers(
passenger_id INT PRIMARY KEY AUTO_INCREMENT,
passenger_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
phone VARCHAR(15),
nationality VARCHAR(50)
);

create table Flights(
flight_id INT PRIMARY KEY AUTO_INCREMENT,
flight_number VARCHAR(20),
airline VARCHAR(50),
departure_city VARCHAR(50),
arrival_city VARCHAR(50),
ticket_price DECIMAL(15,2)
);

create table bookings(
booking_id INT PRIMARY KEY AUTO_INCREMENT,
passenger_id INT,
flight_id INT,
booking_date DATE,
seat_number VARCHAR(10),
 CONSTRAINT PK_bookings PRIMARY KEY (passenger_id, flight_id),
    CONSTRAINT FK_passenger_id FOREIGN KEY (passenger_id) REFERENCES passenger_id(passenger_id),
    CONSTRAINT FK_flight_id FOREIGN KEY (flight_id) REFERENCES flight_id(flight_id)
);
    
    INSERT INTO Passengers (passenger_id, passenger_name, email, phone, nationality)
    VALUES
    ('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Viet Nam'),
    ('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'Viet Nam'),
    ('John Smith', 'john.smith@email.com', '0903333333', 'USA'),
    ('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Viet Nam'),
    ('Lee Min Ho', 'lee.minho@email.com', '0905555555', 'Korea'),
    ('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Viet Nam'),
    ('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'Viet Nam'),
    ('Michael Jordan', 'michael.j@email.com', '0908888888', 'USA'),
    ('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Viet Nam'),
    ('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'Viet Nam');
    
    INSERT INTO Flights (flight_id, flight_number, airline, departure_city, arrival_city, ticket_price)
    VALUES
    ('VN101', 'Vietnam Airlines', 'Ha Noi', 'TP HCM', 2500000),
    ('VJ202', 'Vietjet Air', 'Ha Noi', 'Da Nang', 1200000),
    ('QH303', 'Bamboo Airways', 'TP HCM', 'Phu Quoc', 1800000),
    ('VN404', 'Vietnam Airlines', 'Da Nang', 'Ha Noi', 2200000),
    ('VJ505', 'Vietjet Air', 'TP HCM', 'Bangkok', 3000000),
    ('QH606', 'Bamboo Airways', 'Ha Noi', 'Con Dao', 4500000),
    ('VN707', 'Vietnam Airlines', 'Can Tho', 'Ha Noi', 2800000),
    ('VJ808', 'Vietjet Air', 'Hai Phong', 'TP HCM', 1500000),
    ('QH909', 'Bamboo Airways', 'Ha Noi', 'Nha Trang', 2000000),
    ('VU001', 'Vietravel Airlines', 'Hue', 'Ha Noi', 1000000);
    
    INSERT INTO Bookings (booking_id, passenger_id, flight_id, booking_date, seat_number)
    VALUES
    (1, 1, '2024-02-01', '12A'),
    (2, 2, '2024-02-02', '15B'),
    (3, 3, '2024-02-03', '01C'),
    (4, 4, '2024-02-04', '22D'),
    (5, 5, '2024-02-05', '05A'),
    (6, 6, '2024-02-06', '10E'),
    (7, 7, '2024-02-07', '18F'),
    (8, 8, '2024-02-08', '09A'),
    (9, 9, '2024-02-09', '11C'),
    (10, 10, '2023-12-15', '20D');
    
UPDATE Flights
SET ticket_price = '3000000'
WHERE VN101 = '3000000';
    
UPDATE Bookings
SET seat_number = '12B'
WHERE booking_id = 1;

DELETE FROM Bookings 
WHERE booking_date > '2024-01-01';

DELETE FROM Flights
WHERE flight_number = 'VU001';

SELECT *
FROM Flights
WHERE airline = 'Vietjet Air';

SELECT *
FROM Passengers
WHERE nationality = 'Viet Nam';

SELECT *
FROM Flights
WHERE ticket_price > 2000000;

SELECT *
FROM Passengers
WHERE full_name LIKE '%Nguyen%';

SELECT *
FROM Flights
ORDER BY ticket_price DESC
LIMIT 5;

SELECT
    P.full_name AS passenger_name,
    B.flight_number,
    B.booking_date,
    B.seat_number
FROM
    Passengers P
JOIN
    Bookings B ON P.passenger_id = B.passenger_id;
    
SELECT DISTINCT
    P.full_name AS passenger_name,
    F.airline
FROM
    Passengers P
JOIN
    Bookings B ON P.passenger_id = B.passenger_id
JOIN
    Flights F ON B.flight_number = F.flight_number;
    
SELECT
    F.flight_number,
    P.full_name AS passenger_name
FROM
    Passengers P
JOIN
    Bookings B ON P.passenger_id = B.passenger_id
JOIN
    Flights F ON B.flight_number = F.flight_number
WHERE
    F.arrival_city = 'Ha Noi';
    
SELECT
    F.flight_number,
    P.full_name AS passenger_name
FROM
    Passengers P
JOIN
    Bookings B ON P.passenger_id = B.passenger_id
JOIN
    Flights F ON B.flight_number = F.flight_number
WHERE
    F.airline = 'Vietnam Airlines';
    
SELECT
    airline,
    COUNT(*) AS total_flights
FROM
    Flights
GROUP BY
    airline
ORDER BY
    total_flights DESC;
    
SELECT
    airline,
    SUM(ticket_price) AS total_revenue
FROM
    Flights
GROUP BY
    airline
ORDER BY
    total_revenue DESC;
    
SELECT
    airline,
    COUNT(*) AS total_flights
FROM
    Flights
GROUP BY
    airline
HAVING
    COUNT(*) >= 3
ORDER BY
    total_flights DESC;
    
    
    
    























