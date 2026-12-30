-- E-Commerce Data Warehouse Star Schema & ETL System Specification
CREATE TABLE DimCustomer (
  CustomerKey INT IDENTITY PRIMARY KEY,
  CustomerID NVARCHAR(64) UNIQUE NOT NULL,
  Segment NVARCHAR(40) NOT NULL,
  UpdatedAt DATETIME2 NOT NULL
);
CREATE TABLE FactSales (
  SalesKey BIGINT IDENTITY PRIMARY KEY,
  CustomerKey INT NOT NULL REFERENCES DimCustomer(CustomerKey),
  OrderDateKey INT NOT NULL,
  NetAmount DECIMAL(18,2) NOT NULL
);
