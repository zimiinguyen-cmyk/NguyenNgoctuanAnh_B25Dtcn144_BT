CREATE DATABASE HotelManagement;
USE HotelManagement;

CREATE TABLE Guest(
    GuestID VARCHAR(5) PRIMARY KEY,
    GuestName VARCHAR(100),
    Address VARCHAR(100),
    Email VARCHAR(100)
);

CREATE TABLE Room(
    RoomID VARCHAR(5) PRIMARY KEY,
    RoomType VARCHAR(50),
    PricePerNight DECIMAL(10,2)
);

CREATE TABLE Reservation(
    ReservationID VARCHAR(5) PRIMARY KEY,
    GuestID VARCHAR(5),
    RoomID VARCHAR(5),
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (GuestID) REFERENCES Guest(GuestID),
    FOREIGN KEY (RoomID) REFERENCES Room(RoomID)
);

CREATE TABLE Service(
    ServiceID VARCHAR(5) PRIMARY KEY,
    ServiceName VARCHAR(100),
    ServicePrice DECIMAL(10,2)
);

CREATE TABLE ServiceUsage(
    UsageID VARCHAR(5) PRIMARY KEY,
    ReservationID VARCHAR(5),
    ServiceID VARCHAR(5),
    UsageDate DATE,
    FOREIGN KEY (ReservationID) REFERENCES Reservation(ReservationID),
    FOREIGN KEY (ServiceID) REFERENCES Service(ServiceID)
);