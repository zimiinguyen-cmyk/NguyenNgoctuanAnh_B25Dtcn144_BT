CREATE DATABASE EventManagement;
USE EventManagement;

CREATE TABLE Event(
    EventID VARCHAR(5) PRIMARY KEY,
    EventName VARCHAR(100),
    EventDate DATE,
    Location VARCHAR(100),
    Budget DECIMAL(12,2)
);

CREATE TABLE Attendee(
    AttendeeID VARCHAR(5) PRIMARY KEY,
    AttendeeName VARCHAR(100),
    Email VARCHAR(100)
);

CREATE TABLE Sponsor(
    SponsorID VARCHAR(5) PRIMARY KEY,
    SponsorName VARCHAR(100),
    SponsorAmount DECIMAL(12,2)
);

CREATE TABLE EventAttendee(
    EventID VARCHAR(5),
    AttendeeID VARCHAR(5),
    PRIMARY KEY(EventID, AttendeeID),
    FOREIGN KEY(EventID) REFERENCES Event(EventID),
    FOREIGN KEY(AttendeeID) REFERENCES Attendee(AttendeeID)
);

CREATE TABLE EventSponsor(
    EventID VARCHAR(5),
    SponsorID VARCHAR(5),
    PRIMARY KEY(EventID, SponsorID),
    FOREIGN KEY(EventID) REFERENCES Event(EventID),
    FOREIGN KEY(SponsorID) REFERENCES Sponsor(SponsorID)
);

INSERT INTO Event VALUES
('E01','Music Festival','2026-06-10','Ha Noi',50000000),
('E02','Tech Conference','2026-07-15','Da Nang',70000000);

INSERT INTO Attendee VALUES
('A01','Nguyen Van A','a@gmail.com'),
('A02','Tran Thi B','b@gmail.com');

INSERT INTO Sponsor VALUES
('S01','VinGroup',20000000),
('S02','FPT',15000000);

INSERT INTO EventAttendee VALUES
('E01','A01'),
('E01','A02'),
('E02','A01');

INSERT INTO EventSponsor VALUES
('E01','S01'),
('E01','S02'),
('E02','S02');

SELECT e.EventName, a.AttendeeName
FROM Event e
JOIN EventAttendee ea ON e.EventID = ea.EventID
JOIN Attendee a ON ea.AttendeeID = a.AttendeeID;

SELECT e.EventName, s.SponsorName
FROM Event e
JOIN EventSponsor es ON e.EventID = es.EventID
JOIN Sponsor s ON es.SponsorID = s.SponsorID;