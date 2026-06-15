scenario 2: University Library System
-- Start the transaction    
START TRANSACTION;
-- Drop tables if they already exist
DROP TABLE IF EXISTS CourseMaterials;
DROP TABLE IF EXISTS LibraryResources;
DROP TABLE IF EXISTS Departments;
-- Create Departments table
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(100) NOT NULL
);
-- Create LibraryResources table
CREATE TABLE LibraryResources (
    ResourceID INT PRIMARY KEY AUTO_INCREMENT,
    ResourceName VARCHAR(255) NOT NULL,
    ResourceType VARCHAR(50) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);
-- Create CourseMaterials table
CREATE TABLE CourseMaterials (
    MaterialID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(100) NOT NULL,
    MaterialType VARCHAR(50) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);
-- Insert data into Departments table
INSERT INTO Departments (DepartmentName) VALUES
('Computer Science'),
('Biology');
-- Insert data into LibraryResources table
INSERT INTO LibraryResources (ResourceName, ResourceType, DepartmentID) VALUES
('Introduction to Algorithms', 'Book', 1),
('Biology Research Journal', 'Journal', 2);
-- Insert data into CourseMaterials table
INSERT INTO CourseMaterials (CourseName, MaterialType, DepartmentID) VALUES
('Data Structures', 'Textbook', 1),
('Genetics', 'Research Paper', 2);
-- Commit the transaction
COMMIT;
