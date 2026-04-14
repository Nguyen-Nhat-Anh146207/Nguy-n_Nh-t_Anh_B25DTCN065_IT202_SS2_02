CREATE DATABASE lesson02;
USE lesson02;
CREATE TABLE Customers(
    CustomerID INT PRIMARY KEY,
    full_name VARCHAR(100),
    Email VARCHAR(100),
    Age INT
);
-- Sửa Email không được NULL
ALTER TABLE Customers
MODIFY Email VARCHAR(100) NOT NULL;
-- Không cho Email trùng
ALTER TABLE Customers
ADD CONSTRAINT uniqueEmail UNIQUE (Email);
-- Bắt buộc tên không NULL
ALTER TABLE Customers
MODIFY full_name VARCHAR(100) NOT NULL;
-- Thêm CHECK cho Age
ALTER TABLE Customers
ADD CONSTRAINT check_age CHECK (Age >= 0); -- add constraint : thêm ràng  buộc