CREATE DATABASE IF NOT EXISTS little_lemon_db;
USE little_lemon_db;

CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(30),
    Email VARCHAR(120)
);

CREATE TABLE IF NOT EXISTS Staff (
    StaffID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Role VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS MenuItems (
    MenuItemID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    StarterName VARCHAR(100),
    DessertName VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Menus (
    MenuID INT PRIMARY KEY,
    MenuName VARCHAR(120) NOT NULL,
    Cuisine VARCHAR(60) NOT NULL,
    MenuItemID INT NOT NULL,
    FOREIGN KEY (MenuItemID) REFERENCES MenuItems(MenuItemID)
);

CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE NOT NULL,
    Quantity INT NOT NULL,
    TotalCost DECIMAL(10,2) NOT NULL,
    CustomerID INT NOT NULL,
    MenuID INT NOT NULL,
    StaffID INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (MenuID) REFERENCES Menus(MenuID),
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
);

CREATE TABLE IF NOT EXISTS Bookings (
    BookingID INT PRIMARY KEY,
    BookingDate DATE NOT NULL,
    TableNumber INT NOT NULL,
    CustomerID INT NOT NULL,
    UNIQUE KEY unique_booking_slot (BookingDate, TableNumber),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Customers (CustomerID, FullName, PhoneNumber, Email)
VALUES
    (1, 'Anna Ivanova', '+1-555-0101', 'anna@example.com'),
    (2, 'Mark Brown', '+1-555-0102', 'mark@example.com'),
    (3, 'Sara Khan', '+1-555-0103', 'sara@example.com'),
    (4, 'Liam Smith', '+1-555-0104', 'liam@example.com')
ON DUPLICATE KEY UPDATE FullName = VALUES(FullName);

INSERT INTO Staff (StaffID, FullName, Role, Salary)
VALUES
    (1, 'Maya Li', 'Manager', 70000.00),
    (2, 'John Bell', 'Chef', 55000.00),
    (3, 'Rita Cruz', 'Waiter', 38000.00)
ON DUPLICATE KEY UPDATE FullName = VALUES(FullName);

INSERT INTO MenuItems (MenuItemID, CourseName, StarterName, DessertName)
VALUES
    (1, 'Grilled Salmon', 'Bruschetta', 'Tiramisu'),
    (2, 'Steak', 'Soup of the Day', 'Cheesecake'),
    (3, 'Pasta Primavera', 'Caprese Salad', 'Gelato')
ON DUPLICATE KEY UPDATE CourseName = VALUES(CourseName);

INSERT INTO Menus (MenuID, MenuName, Cuisine, MenuItemID)
VALUES
    (1, 'Classic Italian', 'Italian', 1),
    (2, 'House Specials', 'International', 2),
    (3, 'Vegetarian Delights', 'Mediterranean', 3)
ON DUPLICATE KEY UPDATE MenuName = VALUES(MenuName);

INSERT INTO Orders (OrderID, OrderDate, Quantity, TotalCost, CustomerID, MenuID, StaffID)
VALUES
    (1, '2026-04-01', 2, 78.00, 1, 1, 3),
    (2, '2026-04-02', 1, 45.00, 2, 2, 3),
    (3, '2026-04-03', 4, 120.00, 3, 3, 2)
ON DUPLICATE KEY UPDATE Quantity = VALUES(Quantity);
