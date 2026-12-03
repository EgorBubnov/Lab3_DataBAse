USE flight_db;


DROP TABLE IF EXISTS Booking_Passengers;
DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS Fares;


CREATE TABLE Service_Classes (
    class_id   TINYINT     PRIMARY KEY AUTO_INCREMENT,
    class_name VARCHAR(20) NOT NULL UNIQUE
);


CREATE TABLE Fares (
    fare_id     INT           PRIMARY KEY AUTO_INCREMENT,
    flight_code VARCHAR(10)   NOT NULL,
    class_id    TINYINT       NOT NULL,
    price       DECIMAL(10,2) NOT NULL CHECK (price > 0),
    UNIQUE (flight_code, class_id),
    FOREIGN KEY (flight_code) REFERENCES Flights(flight_code),
    FOREIGN KEY (class_id)    REFERENCES Service_Classes(class_id)
);


CREATE TABLE Bookings (
    booking_no VARCHAR(10) PRIMARY KEY,
    fare_id    INT         NOT NULL,
    FOREIGN KEY (fare_id) REFERENCES Fares(fare_id)
);


CREATE TABLE Booking_Passengers (
    booking_no VARCHAR(10) NOT NULL,
    passport   VARCHAR(20) NOT NULL,
    PRIMARY KEY (booking_no, passport),
    FOREIGN KEY (booking_no) REFERENCES Bookings(booking_no),
    FOREIGN KEY (passport)   REFERENCES Passengers(passport)
);


INSERT INTO Service_Classes (class_id, class_name) VALUES
(1, 'Эконом'),
(2, 'Бизнес');

INSERT INTO Fares (fare_id, flight_code, class_id, price) VALUES
(1, 'SU-100', 1, 5500),
(2, 'SU-100', 2, 25000),
(3, 'SU-210', 1, 8900),
(4, 'SU-210', 2, 34000);

INSERT INTO Bookings VALUES
('RES771', 1),
('RES772', 2),
('RES773', 3),
('RES774', 4);

INSERT INTO Booking_Passengers VALUES
('RES771', '4515-111111'),
('RES771', '4515-222222'),
('RES772', '4515-333333'),
('RES773', '4515-111111'),
('RES774', '4515-444444');
