CREATE DATABASE CarRentalDB;
GO

USE CarRentalDB;
GO

CREATE TABLE Branches (
    Branch_ID INT PRIMARY KEY,
    Branch_Name VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Mgr_ID INT UNIQUE,
    Mgr_Start_Date DATE
);

CREATE TABLE Branch_Phones (
    Branch_ID INT NOT NULL,
    Phone_Number VARCHAR(20) NOT NULL,
    PRIMARY KEY (Branch_ID, Phone_Number),
    FOREIGN KEY (Branch_ID) REFERENCES Branches(Branch_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    FName VARCHAR(50) NOT NULL,
    LName VARCHAR(50) NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    Hire_Date DATE NOT NULL,
    Branch_ID INT NOT NULL,
    Super_ID INT NULL,
    FOREIGN KEY (Branch_ID) REFERENCES Branches(Branch_ID),
    FOREIGN KEY (Super_ID) REFERENCES Employees(Emp_ID)
);

ALTER TABLE Branches
ADD CONSTRAINT FK_Branches_Manager
FOREIGN KEY (Mgr_ID) REFERENCES Employees(Emp_ID);

CREATE TABLE Cars (
    Plate_Number VARCHAR(20) PRIMARY KEY,
    Model VARCHAR(50) NOT NULL,
    Manufacture_Year INT NOT NULL,
    Daily_Rate DECIMAL(10, 2) NOT NULL,
    Branch_ID INT NOT NULL,
    FOREIGN KEY (Branch_ID) REFERENCES Branches(Branch_ID)
);

CREATE TABLE Maintenance_Records (
    Plate_Number VARCHAR(20) NOT NULL,
    Maintenance_Number INT NOT NULL,
    Maintenance_Date DATE NOT NULL,
    Cost DECIMAL(10, 2) NOT NULL,
    Description VARCHAR(200),
    PRIMARY KEY (Plate_Number, Maintenance_Number),
    FOREIGN KEY (Plate_Number) REFERENCES Cars(Plate_Number)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    FName VARCHAR(50) NOT NULL,
    LName VARCHAR(50) NOT NULL,
    Birth_Date DATE NOT NULL
);

CREATE TABLE Customer_Car_Rentals (
    Customer_ID INT NOT NULL,
    Plate_Number VARCHAR(20) NOT NULL,
    Total_Rental_Days INT NOT NULL,
    PRIMARY KEY (Customer_ID, Plate_Number),
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID),
    FOREIGN KEY (Plate_Number) REFERENCES Cars(Plate_Number)
);
