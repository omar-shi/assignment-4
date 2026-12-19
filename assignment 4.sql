USE Northwind;

-- Task 1: Logical Views

CREATE VIEW vw_UnshippedOrders
AS
SELECT
    O.OrderID,
    C.CompanyName,
    S.CompanyName AS ShippingCompany,
    O.OrderDate
FROM Orders AS O
INNER JOIN Customers AS C
    ON O.CustomerID = C.CustomerID
INNER JOIN Shippers AS S
    ON O.ShipVia = S.ShipperID
WHERE O.ShippedDate IS NULL;


-- Task 1.2: Test the View

SELECT *
FROM vw_UnshippedOrders
ORDER BY OrderDate DESC;



-- Task 2: User-Defined Functions (UDFs)

CREATE FUNCTION fn_CalculateNetLineTotal
(
    @Quantity SMALLINT,
    @UnitPrice MONEY,
    @Discount REAL
)
RETURNS MONEY
AS
BEGIN
    RETURN (@Quantity * @UnitPrice * (1 - @Discount));
END;


-- Task 2.2: Test the Function

SELECT
    OrderID,
    ProductID,
    dbo.fn_CalculateNetLineTotal
    (
        Quantity,
        UnitPrice,
        Discount
    ) AS NetLineTotal
FROM [Order Details];



-- Task 3: Parameterized Stored Procedures

CREATE PROCEDURE sp_InsertNewEmployee
    @FirstName NVARCHAR(10),
    @LastName NVARCHAR(20),
    @Title NVARCHAR(30),
    @BirthDate DATETIME
AS
BEGIN

    IF @BirthDate >= GETDATE()
    BEGIN
        PRINT 'Invalid Birth Date: Cannot be in the future';
        RETURN;
    END;

    INSERT INTO Employees
    (
        FirstName,
        LastName,
        Title,
        BirthDate
    )
    VALUES
    (
        @FirstName,
        @LastName,
        @Title,
        @BirthDate
    );

END;



-- Task 3.4 (A): Valid Data

EXEC sp_InsertNewEmployee
    @FirstName = 'John',
    @LastName = 'Doe',
    @Title = 'Sales Representative',
    @BirthDate = '1990-01-01';


-- Task 3.4 (B): Invalid Data

EXEC sp_InsertNewEmployee
    @FirstName = 'John',
    @LastName = 'Doe',
    @Title = 'Sales Representative',
    @BirthDate = '2050-01-01';
