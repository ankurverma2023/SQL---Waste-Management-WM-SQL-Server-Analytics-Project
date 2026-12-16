
-- Waste Management (WM) - SQL SERVER DATABASE STRUCTURE
-- Hands-on SQL Server project covering database creation, table relationships, all JOINs, subqueries, Stored Procedures, Views, Indexing,
-- and advanced SQL queries using real-world Waste Management business scenarios

-- Create Database and Tables

CREATE DATABASE WM_AnalyticsDB
GO

USE WM_AnalyticsDB
GO

-- Customers Table
CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    CustomerType VARCHAR(50),
    City VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100),
    Phone VARCHAR(20),
    RegistrationDate DATE
);

INSERT INTO Customers VALUES
(1,'ABC Industries','Commercial','Delhi','Delhi','India','9876543210','2023-01-10'),
(2,'Green Valley Society','Residential','Noida','Uttar Pradesh','India','9876543211','2023-02-15'),
(3,'Sunrise Hospital','Healthcare','Gurgaon','Haryana','India','9876543212','2023-03-20'),
(4,'Metro Mall','Commercial','Delhi','Delhi','India','9876543213','2023-04-12'),
(5,'Tech Solutions Pvt Ltd','Commercial','Noida','Uttar Pradesh','India','9876543214','2023-05-18'),
(6,'City School','Institutional','Faridabad','Haryana','India','9876543215','2023-06-25'),
(7,'Royal Apartments','Residential','Delhi','Delhi','India','9876543216','2023-07-10'),
(8,'Future Hospital','Healthcare','Jaipur','Rajasthan','India','9876543217','2023-08-15');

SELECT * FROM Customers

-- Waste Types Table
CREATE TABLE Waste_Types
(
    WasteTypeID INT PRIMARY KEY,
    WasteCategory VARCHAR(100),
    WasteDescription VARCHAR(255),
    RecyclingEligible BIT
);

INSERT INTO Waste_Types VALUES
(1,'Plastic','Plastic bottles and packaging',1),
(2,'Organic','Food and garden waste',1),
(3,'Paper','Paper and cardboard',1),
(4,'Metal','Metal scrap and cans',1),
(5,'Hazardous','Chemical and toxic waste',0),
(6,'Electronic','Electronic equipment waste',1);

SELECT * FROM Waste_Types

-- Drivers Table
CREATE TABLE Drivers
(
    DriverID INT PRIMARY KEY,
    DriverName VARCHAR(100),
    ExperienceYears INT,
    LicenseNumber VARCHAR(50),
    City VARCHAR(100)
);

INSERT INTO Drivers VALUES
(101,'Rahul Sharma',5,'DL-1001','Delhi'),
(102,'Amit Verma',8,'DL-1002','Noida'),
(103,'Suresh Kumar',3,'DL-1003','Gurgaon'),
(104,'Vikas Singh',6,'DL-1004','Faridabad'),
(105,'Manoj Yadav',4,'DL-1005','Jaipur'),
(106,'Deepak Kumar',7,'DL-1006','Delhi');

SELECT * FROM Drivers

-- Vehicles Table
CREATE TABLE Vehicles
(
    VehicleID INT PRIMARY KEY,
    VehicleNumber VARCHAR(30),
    VehicleType VARCHAR(100),
    CapacityTonnes DECIMAL(10,2),
    DriverID INT,

    CONSTRAINT FK_Vehicles_Drivers
    FOREIGN KEY (DriverID)
    REFERENCES Drivers(DriverID)
)

INSERT INTO Vehicles VALUES
(201,'DL01AB1234','Garbage Truck',10.00,101),
(202,'UP16CD5678','Recycling Truck',8.00,102),
(203,'HR26EF9012','Waste Collection Van',5.00,103),
(204,'HR29GH3456','Heavy Garbage Truck',15.00,104),
(205,'RJ14JK7890','Recycling Truck',7.00,105),
(206,'DL02LM4567','Garbage Truck',12.00,106)

SELECT * FROM Vehicles

-- Disposal Sites Table
CREATE TABLE Disposal_Sites
(
    SiteID INT PRIMARY KEY,
    SiteName VARCHAR(150),
    City VARCHAR(100),
    State VARCHAR(100),
    SiteType VARCHAR(100)
)

INSERT INTO Disposal_Sites VALUES
(301,'Delhi Recycling Centre','Delhi','Delhi','Recycling'),
(302,'Noida Waste Plant','Noida','Uttar Pradesh','Treatment'),
(303,'Gurgaon Disposal Facility','Gurgaon','Haryana','Landfill'),
(304,'Faridabad Processing Centre','Faridabad','Haryana','Processing'),
(305,'Jaipur Recycling Plant','Jaipur','Rajasthan','Recycling')

SELECT * FROM Disposal_Sites

-- Collections Table
CREATE TABLE Collections
(
    CollectionID INT PRIMARY KEY,
    CustomerID INT,
    WasteTypeID INT,
    DriverID INT,
    VehicleID INT,
    SiteID INT,
    CollectionDate DATE,
    WasteWeightTonnes DECIMAL(10,2),
    CollectionCost DECIMAL(12,2),
    CollectionStatus VARCHAR(50),

    CONSTRAINT FK_Collections_Customers
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID),

    CONSTRAINT FK_Collections_WasteTypes
    FOREIGN KEY (WasteTypeID)
    REFERENCES Waste_Types(WasteTypeID),

    CONSTRAINT FK_Collections_Drivers
    FOREIGN KEY (DriverID)
    REFERENCES Drivers(DriverID),

    CONSTRAINT FK_Collections_Vehicles
    FOREIGN KEY (VehicleID)
    REFERENCES Vehicles(VehicleID),

    CONSTRAINT FK_Collections_Sites
    FOREIGN KEY (SiteID)
    REFERENCES Disposal_Sites(SiteID)
);
GO

INSERT INTO Collections VALUES
(1001,1,1,101,201,301,'2026-01-05',2.50,5000,'Completed'),
(1002,2,2,102,202,302,'2026-01-06',3.00,3500,'Completed'),
(1003,3,5,103,203,303,'2026-01-07',1.50,8000,'Pending'),
(1004,4,3,104,204,304,'2026-01-08',4.00,6000,'Completed'),
(1005,5,4,105,205,305,'2026-01-09',2.00,4500,'Completed'),
(1006,1,2,101,201,301,'2026-01-10',5.00,7000,'Completed'),
(1007,2,1,102,202,302,'2026-01-11',1.00,2000,'Cancelled'),
(1008,6,3,104,204,304,'2026-01-12',3.50,5500,'Completed'),
(1009,7,6,106,206,301,'2026-01-13',2.25,9000,'Pending'),
(1010,3,2,103,203,303,'2026-01-14',4.50,6500,'Completed'),
(1011,5,1,105,205,305,'2026-01-15',3.00,5200,'Completed'),
(1012,8,4,106,206,301,'2026-01-16',2.75,4800,'Pending');
GO

SELECT * FROM Collections

-- Check record counts:
SELECT 'Customers' AS TableName, COUNT(*) AS TotalRecords
FROM Customers

UNION ALL

SELECT 'Waste Types', COUNT(*)
FROM Waste_Types

UNION ALL

SELECT 'Drivers', COUNT(*)
FROM Drivers

UNION ALL

SELECT 'Vehicles', COUNT(*)
FROM Vehicles

UNION ALL

SELECT 'Disposal Sites', COUNT(*)
FROM Disposal_Sites

UNION ALL

SELECT 'Collections', COUNT(*)
FROM Collections;

-- INNER JOIN - Returns only matching records from both tables.
-- Business Requirement: Show customer names with their waste collection details.
SELECT
    C.CollectionID,
    CU.CustomerName,
    C.CollectionDate,
    C.WasteWeightTonnes,
    C.CollectionCost
FROM Collections C
INNER JOIN Customers CU
    ON C.CustomerID = CU.CustomerID;

-- LEFT JOIN - Returns all records from the left table and matching records from the right table. Non-matching values appear as NULL.
-- Business Requirement: Find all customers, including customers who have never scheduled waste collection.
SELECT
    CU.CustomerID,
    CU.CustomerName,
    C.CollectionID,
    C.CollectionCost
FROM Customers CU
LEFT JOIN Collections C
    ON CU.CustomerID = C.CustomerID

-- Only customers without collections:
SELECT
    CU.CustomerID,
    CU.CustomerName
FROM Customers CU
LEFT JOIN Collections C
    ON CU.CustomerID = C.CustomerID
WHERE C.CollectionID IS NULL;

-- RIGHT JOIN - Returns all records from the right table and matching records from the left table.
-- Business Requirement: Display all waste categories, including categories that have not been collected.
SELECT
    C.CollectionID,
    W.WasteCategory,
    C.WasteWeightTonnes
FROM Collections C
RIGHT JOIN Waste_Types W
    ON C.WasteTypeID = W.WasteTypeID

-- FULL OUTER JOIN - Returns matching and non-matching records from both tables.
SELECT
    CU.CustomerID,
    CU.CustomerName,
    C.CollectionID,
    C.CollectionCost
FROM Customers CU
FULL OUTER JOIN Collections C
    ON CU.CustomerID = C.CustomerID

-- CROSS JOIN - Returns every possible combination of records from both tables.
-- Business Requirement: Generate all possible customer and waste-category combinations.
SELECT
    CU.CustomerName,
    W.WasteCategory
FROM Customers CU
CROSS JOIN Waste_Types W

-- SELF JOIN - A table joins with itself.
-- Business Requirement: Compare drivers working in the same city.
SELECT
    D1.DriverName AS Driver1,
    D2.DriverName AS Driver2,
    D1.City
FROM Drivers D1
INNER JOIN Drivers D2
    ON D1.City = D2.City
    AND D1.DriverID < D2.DriverID;

-- Multiple Table JOIN - This is one of the most important queries for real IT projects.
-- Business Requirement: Create a complete waste collection report.
SELECT
    C.CollectionID,
    CU.CustomerName,
    W.WasteCategory,
    D.DriverName,
    V.VehicleNumber,
    DS.SiteName,
    C.CollectionDate,
    C.WasteWeightTonnes,
    C.CollectionCost,
    C.CollectionStatus
FROM Collections C

INNER JOIN Customers CU
    ON C.CustomerID = CU.CustomerID

INNER JOIN Waste_Types W
    ON C.WasteTypeID = W.WasteTypeID

INNER JOIN Drivers D
    ON C.DriverID = D.DriverID

INNER JOIN Vehicles V
    ON C.VehicleID = V.VehicleID

INNER JOIN Disposal_Sites DS
    ON C.SiteID = DS.SiteID

-- Subqueries - A subquery is a query inside another SQL query.
-- Single Row Subquery - Find collections having a cost greater than the average collection cost.
SELECT
    CollectionID,
    CollectionCost
FROM Collections
WHERE CollectionCost >
(
    SELECT AVG(CollectionCost)
    FROM Collections
)

-- Multiple Row Subquery – IN - Find customers who have completed collections.
SELECT
    CustomerID,
    CustomerName
FROM Customers
WHERE CustomerID IN
(
    SELECT CustomerID
    FROM Collections
    WHERE CollectionStatus = 'Completed'
);

-- NOT IN Subquery - Find customers who have never had a completed collection.
SELECT
    CustomerID,
    CustomerName
FROM Customers
WHERE CustomerID NOT IN
(
    SELECT CustomerID
    FROM Collections
    WHERE CollectionStatus = 'Completed'
)

-- Correlated Subquery - Find collections where the collection cost is higher than that customer's average collection cost.
SELECT
    C.CollectionID,
    C.CustomerID,
    C.CollectionCost
FROM Collections C
WHERE C.CollectionCost >
(
    SELECT AVG(C2.CollectionCost)
    FROM Collections C2
    WHERE C2.CustomerID = C.CustomerID
)

-- EXISTS Subquery - Find customers who have at least one waste collection.
SELECT
    CustomerID,
    CustomerName
FROM Customers CU
WHERE EXISTS
(
    SELECT 1
    FROM Collections C
    WHERE C.CustomerID = CU.CustomerID
)

-- NOT EXISTS Subquery - Find customers without any collection records.
SELECT
    CU.CustomerID,
    CU.CustomerName
FROM Customers CU
WHERE NOT EXISTS
(
    SELECT 1
    FROM Collections C
    WHERE C.CustomerID = CU.CustomerID
)

-- Subquery in FROM Clause - Calculate total collection cost for each customer and show customers with total cost above ₹10,000.
SELECT *
FROM
(
    SELECT
        CustomerID,
        SUM(CollectionCost) AS TotalCost
    FROM Collections
    GROUP BY CustomerID
) AS CustomerSummary
WHERE TotalCost > 10000;

-- Stored Procedures
CREATE PROCEDURE sp_GetAllCollections
AS
BEGIN

    SELECT *
    FROM Collections;

END;
GO

EXEC sp_GetAllCollections;

-- Stored Procedure with Parameters
CREATE PROCEDURE sp_GetCustomerCollections
    @CustomerID INT
AS
BEGIN

    SELECT
        CU.CustomerName,
        C.CollectionID,
        C.CollectionDate,
        C.WasteWeightTonnes,
        C.CollectionCost,
        C.CollectionStatus
    FROM Collections C
    INNER JOIN Customers CU
        ON C.CustomerID = CU.CustomerID
    WHERE C.CustomerID = @CustomerID;

END;
GO

EXEC sp_GetCustomerCollections
    @CustomerID = 1;

-- Stored Procedure with Multiple Parameters
CREATE PROCEDURE sp_FilterCollections
    @StartDate DATE,
    @EndDate DATE,
    @Status VARCHAR(50)
AS
BEGIN

    SELECT
        CollectionID,
        CustomerID,
        CollectionDate,
        CollectionCost,
        CollectionStatus
    FROM Collections
    WHERE CollectionDate BETWEEN @StartDate AND @EndDate
      AND CollectionStatus = @Status;

END;
GO

EXEC sp_FilterCollections
    @StartDate = '2026-01-01',
    @EndDate = '2026-01-31',
    @Status = 'Completed';

-- Stored Procedure with Aggregate Functions
-- Business Requirement: Calculate total waste collected by category.
CREATE PROCEDURE sp_WasteCategorySummary
AS
BEGIN

    SELECT
        W.WasteCategory,
        COUNT(C.CollectionID) AS TotalCollections,
        SUM(C.WasteWeightTonnes) AS TotalWasteTonnes,
        SUM(C.CollectionCost) AS TotalRevenue
    FROM Waste_Types W
    LEFT JOIN Collections C
        ON W.WasteTypeID = C.WasteTypeID
    GROUP BY W.WasteCategory
    ORDER BY TotalWasteTonnes DESC;

END;
GO

EXEC sp_WasteCategorySummary;

-- Views - A View is a virtual table based on a SQL query.
CREATE VIEW vw_AllCollections
AS
SELECT
    CollectionID,
    CustomerID,
    CollectionDate,
    WasteWeightTonnes,
    CollectionCost,
    CollectionStatus
FROM Collections;
GO

SELECT * FROM vw_AllCollections

-- Create View with JOINs
CREATE VIEW vw_WasteManagementReport
AS
SELECT
    C.CollectionID,
    CU.CustomerName,
    W.WasteCategory,
    D.DriverName,
    V.VehicleNumber,
    DS.SiteName,
    C.CollectionDate,
    C.WasteWeightTonnes,
    C.CollectionCost,
    C.CollectionStatus
FROM Collections C

INNER JOIN Customers CU
    ON C.CustomerID = CU.CustomerID

INNER JOIN Waste_Types W
    ON C.WasteTypeID = W.WasteTypeID

INNER JOIN Drivers D
    ON C.DriverID = D.DriverID

INNER JOIN Vehicles V
    ON C.VehicleID = V.VehicleID

INNER JOIN Disposal_Sites DS
    ON C.SiteID = DS.SiteID;
GO

SELECT *
FROM vw_WasteManagementReport;

-- View for Monthly Analysis
CREATE VIEW vw_MonthlyWasteSummary
AS
SELECT
    YEAR(CollectionDate) AS CollectionYear,
    MONTH(CollectionDate) AS CollectionMonth,
    COUNT(*) AS TotalCollections,
    SUM(WasteWeightTonnes) AS TotalWasteTonnes,
    SUM(CollectionCost) AS TotalRevenue
FROM Collections
GROUP BY
    YEAR(CollectionDate),
    MONTH(CollectionDate);
GO

SELECT *
FROM vw_MonthlyWasteSummary;

-- Indexing - An Index helps SQL Server find records more efficiently, similar to an index in a book.
-- Clustered Index - Our CollectionID is already a primary key, so SQL Server normally creates a clustered index for it by default,
-- provided no clustered index already exists.

EXEC sp_helpindex 'Collections'

-- Non-Clustered Index - Requirement: Improve searches based on CollectionDate.
CREATE NONCLUSTERED INDEX IX_Collections_Date
ON Collections(CollectionDate);

-- Index on CustomerID
CREATE NONCLUSTERED INDEX IX_Collections_CustomerID
ON Collections(CustomerID);

-- Composite Index - Useful when queries frequently filter using multiple columns.
CREATE NONCLUSTERED INDEX IX_Collections_Status_Date
ON Collections(CollectionStatus, CollectionDate);

-- Covering Index - Include extra columns to help satisfy a query directly from the index.
CREATE NONCLUSTERED INDEX IX_Collections_Customer_Covering
ON Collections(CustomerID)
INCLUDE
(
    CollectionDate,
    CollectionCost,
    WasteWeightTonnes,
    CollectionStatus
);

-- Delete an Index
DROP INDEX IX_Collections_Date
ON Collections;

-- Important SQL Queries for IT Interviews
-- Query 1: Find Total Waste Collected
SELECT
    SUM(WasteWeightTonnes) AS TotalWasteTonnes
FROM Collections

-- Query 2: Find Average Collection Cost
SELECT
    AVG(CollectionCost) AS AverageCollectionCost
FROM Collections;

-- Query 3: Find Highest Collection Cost
SELECT
    MAX(CollectionCost) AS HighestCollectionCost
FROM Collections;

-- Query 4: Find Top 3 Customers by Collection Cost
SELECT TOP 3
    CU.CustomerName,
    SUM(C.CollectionCost) AS TotalCost
FROM Customers CU
INNER JOIN Collections C
    ON CU.CustomerID = C.CustomerID
GROUP BY CU.CustomerName
ORDER BY TotalCost DESC

-- Query 5: Find Waste Category with Highest Weight
SELECT TOP 1
    W.WasteCategory,
    SUM(C.WasteWeightTonnes) AS TotalWeight
FROM Waste_Types W
INNER JOIN Collections C
    ON W.WasteTypeID = C.WasteTypeID
GROUP BY W.WasteCategory
ORDER BY TotalWeight DESC

-- Query 6: COUNT with GROUP BY
SELECT
    CollectionStatus,
    COUNT(*) AS TotalRecords
FROM Collections
GROUP BY CollectionStatus

-- Query 7: HAVING Clause
SELECT
    CustomerID,
    SUM(CollectionCost) AS TotalCost
FROM Collections
GROUP BY CustomerID
HAVING SUM(CollectionCost) > 10000

-- Query 8: CASE Statement
SELECT
    CollectionID,
    WasteWeightTonnes,

    CASE
        WHEN WasteWeightTonnes >= 4 THEN 'High Waste'
        WHEN WasteWeightTonnes >= 2 THEN 'Medium Waste'
        ELSE 'Low Waste'
    END AS WasteCategoryStatus

FROM Collections;

-- Query 9: ROW_NUMBER()
SELECT
    CollectionID,
    CustomerID,
    CollectionCost,

    ROW_NUMBER() OVER
    (
        PARTITION BY CustomerID
        ORDER BY CollectionCost DESC
    ) AS RowNumber

FROM Collections

-- Query 10: RANK()
SELECT
    CustomerID,
    SUM(CollectionCost) AS TotalCost,

    RANK() OVER
    (
        ORDER BY SUM(CollectionCost) DESC
    ) AS CustomerRank

FROM Collections
GROUP BY CustomerID

-- Query 11: Running Total
SELECT
    CollectionID,
    CollectionDate,
    CollectionCost,

    SUM(CollectionCost) OVER
    (
        ORDER BY CollectionDate, CollectionID
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS RunningTotal

FROM Collections

-- Query 12: Percentage of Total Waste
SELECT
    CollectionID,
    WasteWeightTonnes,

    CAST(
        WasteWeightTonnes * 100.0 /
        SUM(WasteWeightTonnes) OVER ()
        AS DECIMAL(10,2)
    ) AS WastePercentage

FROM Collections


-- Top 25 Daily-Use SQL Server Queries

-- 1. WHERE – Filter records
SELECT * 
FROM Collections
WHERE CollectionStatus = 'Completed'

-- 2. DISTINCT – Find unique values
SELECT DISTINCT WasteCategory
FROM Waste_Types

-- 3.ORDER BY – Sort records
SELECT * 
FROM Collections
ORDER BY CollectionCost DESC

-- 4.TOP – Fetch top records
SELECT TOP 5 *
FROM Collections
ORDER BY CollectionCost DESC

-- 5.BETWEEN – Filter date range
SELECT * 
FROM Collections
WHERE CollectionDate
BETWEEN '2026-01-01' AND '2026-01-31'

-- LIKE – Search specific text
SELECT *
FROM Customers
WHERE CustomerName LIKE '%Hospital%'

-- Aggregate Functions
-- COUNT – Total records
SELECT COUNT(*) AS TotalCollections
FROM Collections

-- SUM – Total revenue
SELECT SUM(CollectionCost) AS TotalRevenue
FROM Collections

-- AVG – Average collection cost
SELECT AVG(CollectionCost) AS AverageCost
FROM Collections

-- MIN & MAX
SELECT
    MIN(CollectionCost) AS MinimumCost,
    MAX(CollectionCost) AS MaximumCost
FROM Collections

-- GROUP BY – Category-wise analysis
SELECT
    CollectionStatus,
    COUNT(*) AS TotalRecords
FROM Collections
GROUP BY CollectionStatus

-- HAVING – Filter aggregated results
SELECT
    CustomerID,
    SUM(CollectionCost) AS TotalCost
FROM Collections
GROUP BY CustomerID
HAVING SUM(CollectionCost) > 10000

-- JOIN Queries - INNER JOIN
SELECT
    C.CollectionID,
    CU.CustomerName,
    C.CollectionCost
FROM Collections C
INNER JOIN Customers CU
ON C.CustomerID = CU.CustomerID

-- LEFT JOIN – Find unmatched records
SELECT
    CU.CustomerName,
    C.CollectionID
FROM Customers CU
LEFT JOIN Collections C
ON CU.CustomerID = C.CustomerID
WHERE C.CollectionID IS NULL

-- Multiple JOINsSELECT
SELECT
    CU.CustomerName,
    W.WasteCategory,
    D.DriverName,
    C.CollectionCost
FROM Collections C
INNER JOIN Customers CU
ON C.CustomerID = CU.CustomerID
INNER JOIN Waste_Types W
ON C.WasteTypeID = W.WasteTypeID
INNER JOIN Drivers D
ON C.DriverID = D.DriverID

-- Data Manipulation Queries
-- INSERT – Insert new records
INSERT INTO Customers
(
    CustomerID,
    CustomerName,
    CustomerType,
    City,
    State,
    Country,
    Phone,
    RegistrationDate
)
VALUES
(
    9, 'Global Industries', 'Commercial',
    'Delhi', 'Delhi', 'India',
    '9876500000', '2026-02-01'
)

-- UPDATE – Update existing records
UPDATE Collections
SET CollectionStatus = 'Completed'
WHERE CollectionID = 1003

SELECT * FROM Collections

-- DELETE – Delete specific records
DELETE FROM Collections
WHERE CollectionID = 1012

-- TRUNCATE – Delete all table records
TRUNCATE TABLE Collections

-- Intermediate & Advanced Queries
-- CASE WHEN – Conditional logic
SELECT
    CollectionID,
    CollectionCost,
    CASE
        WHEN CollectionCost >= 7000 THEN 'High'
        WHEN CollectionCost >= 4000 THEN 'Medium'
        ELSE 'Low'
    END AS CostCategory
FROM Collections

-- Subquery – Above-average collection cost
SELECT *
FROM Collections
WHERE CollectionCost >
(
    SELECT AVG(CollectionCost)
    FROM Collections
)

-- CTE – Common Table Expression
WITH CustomerRevenue AS
(
    SELECT
        CustomerID,
        SUM(CollectionCost) AS TotalRevenue
    FROM Collections
    GROUP BY CustomerID
)
SELECT *
FROM CustomerRevenue
WHERE TotalRevenue > 10000

-- ROW_NUMBER – Assign row numbers
SELECT
    CollectionID,
    CustomerID,
    CollectionCost,
    ROW_NUMBER() OVER
    (
        PARTITION BY CustomerID
        ORDER BY CollectionCost DESC
    ) AS RowNum
FROM Collections

-- Duplicate Records – Identify duplicates
SELECT
    CustomerID,
    COUNT(*) AS DuplicateCount
FROM Collections
GROUP BY CustomerID
HAVING COUNT(*) > 1

