
CREATE DATABASE IF EXISTS employeeDB;

-- Use the database
USE employeeDB;

-- Create Departments table
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- Create Location table
CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL UNIQUE
);

-- Create Employees table
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F')),
    age INT CHECK (age >= 18),
    designation VARCHAR(100),
    hire_date DATE DEFAULT (CURRENT_DATE),
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);

-- Add new column "email" to Employees table
ALTER TABLE Employees ADD COLUMN email VARCHAR(150);

-- Modify data type of "designation"
ALTER TABLE Employees MODIFY designation VARCHAR(255);

-- Drop the "age" column
ALTER TABLE Employees DROP COLUMN age;

-- Rename "hire_date" to "date_of_joining"
ALTER TABLE Employees CHANGE hire_date date_of_joining DATE;

-- Rename tables
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;

-- Truncate Employees table
TRUNCATE TABLE Employees;

-- Drop Employees table
DROP TABLE Employees;

-- Drop the database
DROP DATABASE employee;

       