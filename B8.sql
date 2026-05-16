CREATE DATABASE ProjectManagement;
USE ProjectManagement;

CREATE TABLE Project(
    ProjectID VARCHAR(5) PRIMARY KEY,
    ProjectName VARCHAR(100),
    StartDate DATE,
    EndDate DATE,
    Budget DECIMAL(12,2)
);

CREATE TABLE Employee(
    EmployeeID VARCHAR(5) PRIMARY KEY,
    EmployeeName VARCHAR(100),
    Position VARCHAR(50)
);

CREATE TABLE Assignment(
    AssignmentID VARCHAR(5) PRIMARY KEY,
    EmployeeID VARCHAR(5),
    ProjectID VARCHAR(5),
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (ProjectID) REFERENCES Project(ProjectID)
);

CREATE TABLE Task(
    TaskID VARCHAR(5) PRIMARY KEY,
    TaskName VARCHAR(100),
    ProjectID VARCHAR(5),
    StartDate DATE,
    EndDate DATE,
    Status VARCHAR(50),
    FOREIGN KEY (ProjectID) REFERENCES Project(ProjectID)
);