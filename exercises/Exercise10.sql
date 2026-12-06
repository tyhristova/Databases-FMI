CREATE DATABASE Flights;
USE Flights;

CREATE TABLE Airline
(
    code CHAR(3) NOT NULL,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL,

    CONSTRAINT pk_airline      PRIMARY KEY (code),
    CONSTRAINT uq_airline_name UNIQUE (name)
);

CREATE TABLE Airport
(
    code CHAR(3) NOT NULL,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,

    CONSTRAINT pk_airport              PRIMARY KEY (code),
    CONSTRAINT uq_airport_name_country UNIQUE (name, country)
);

CREATE TABLE Airplane
(
    code CHAR(6) NOT NULL,
    type VARCHAR(50) NOT NULL,
    seats INT NOT NULL,
    productionYear INT NOT NULL,

    CONSTRAINT pk_airplane       PRIMARY KEY (code),
    CONSTRAINT ck_airplane_seats CHECK (seats > 0),
    CONSTRAINT ck_airplane_year  CHECK (productionYear >= 1900)
);

CREATE TABLE Customer
(
    id INT IDENTITY(1,1) PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,

    CONSTRAINT uq_customer_email UNIQUE (email),
    CONSTRAINT ck_customer_email CHECK (LEN(email) >= 6 AND email LIKE '%@%.%')
);

CREATE TABLE Agency
(
    name VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    phone VARCHAR(20) NOT NULL,

    CONSTRAINT pk_agency PRIMARY KEY (name)
);

CREATE TABLE Flight
(
    flightNumber CHAR(6) NOT NULL,
    airlineCode CHAR(3) NOT NULL,
    departureCode CHAR(3) NOT NULL,
    arrivalCode CHAR(3) NOT NULL,
    departureTime TIME NOT NULL,
    duration INT NOT NULL,
    airplaneCode CHAR(6) NOT NULL,

    CONSTRAINT pk_flight           PRIMARY KEY (flightNumber),
    CONSTRAINT fk_flight_airline   FOREIGN KEY (airlineCode)   REFERENCES Airline(code),
    CONSTRAINT fk_flight_departure FOREIGN KEY (departureCode) REFERENCES Airport(code),
    CONSTRAINT fk_flight_arrival   FOREIGN KEY (arrivalCode)   REFERENCES Airport(code),
    CONSTRAINT fk_flight_airplane  FOREIGN KEY (airplaneCode)  REFERENCES Airplane(code),
    CONSTRAINT ck_flight_airports  CHECK (departureCode <> arrivalCode),
    CONSTRAINT ck_flight_duration  CHECK (duration > 0)
);

CREATE TABLE Booking
(
    code INT IDENTITY(1,1) PRIMARY KEY,
    agencyName VARCHAR(100) NOT NULL,
    airlineCode CHAR(3) NOT NULL,
    flightNumber CHAR(6) NOT NULL,
    customerId INT NOT NULL,
    bookingDate DATETIME NOT NULL DEFAULT GETDATE(),
    flightDate DATE NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    status CHAR(1) NOT NULL DEFAULT '0',

    CONSTRAINT fk_booking_agency   FOREIGN KEY (agencyName)   REFERENCES Agency(name),
    CONSTRAINT fk_booking_airline  FOREIGN KEY (airlineCode)  REFERENCES Airline(code),
    CONSTRAINT fk_booking_flight   FOREIGN KEY (flightNumber) REFERENCES Flight(flightNumber),
    CONSTRAINT fk_booking_customer FOREIGN KEY (customerId)   REFERENCES Customer(id),
    CONSTRAINT ck_booking_price    CHECK (price >= 0),
    CONSTRAINT ck_booking_status   CHECK (status IN ('0', '1')),
    CONSTRAINT ck_booking_date     CHECK (flightDate >= CAST(bookingDate AS DATE))
);