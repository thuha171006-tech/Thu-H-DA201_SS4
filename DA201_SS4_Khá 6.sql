CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE Employees (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50)
);

ALTER TABLE Employees
ADD COLUMN HireDate DATE;

ALTER TABLE Employees
ADD COLUMN Salary INT;

DESCRIBE Employees;

INSERT INTO Employees (FirstName, LastName, HireDate, Salary)
VALUES
('Nguyen', 'An', '2025-01-10', 1000),
('Tran', 'Binh', '2024-06-15', 1200),
('Le', 'Chi', '2023-11-01', 1100);
SELECT * FROM Employees;

UPDATE Employees
SET Salary = 4800
WHERE EmployeeID = 2;

UPDATE Employees
SET HireDate = '2021-08-01'
WHERE FirstName = 'David';
SET SQL_SAFE_UPDATES = 0;

DELETE FROM Employees
WHERE EmployeeID = 1 OR Salary < 5000;

SELECT * 
FROM Employees;
SELECT * 
FROM Employees
WHERE Salary > 5000;
SELECT * 
FROM Employees
ORDER BY HireDate DESC;


