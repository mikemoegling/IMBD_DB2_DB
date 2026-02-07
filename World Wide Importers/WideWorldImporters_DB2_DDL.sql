-- ========================================
-- MS SQL Server to IBM i DB2 Conversion
-- Date: 2026-02-07
-- ========================================
-- IMPORTANT NOTES:
-- 1. Temporal tables (SYSTEM_VERSIONING) are not converted - manual implementation needed
-- 2. Memory-optimized tables converted to regular tables
-- 3. GEOGRAPHY/GEOMETRY types converted to CLOB - consider DB2 Spatial Extender
-- 4. Computed columns marked with comments - implement as GENERATED ALWAYS or triggers
-- 5. Full-text indexes not converted - use DB2 Text Search if needed
-- 6. Foreign keys will need to be added separately
-- ========================================

-- ========================================
-- Table: Warehouse.Colors_Archive
-- ========================================
CREATE TABLE Warehouse.Colors_Archive (
    ColorID INTEGER NOT NULL,
    ColorName VARCHAR(20) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Warehouse.Colors
-- ========================================
CREATE TABLE Warehouse.Colors (
    ColorID INTEGER NOT NULL,
    ColorName VARCHAR(20) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Warehouse_Colors PRIMARY KEY (ColorID)
);

ALTER TABLE Warehouse.Colors ADD CONSTRAINT UQ_Warehouse_Colors_ColorName UNIQUE (ColorName);

-- ========================================
-- Table: Warehouse.PackageTypes_Archive
-- ========================================
CREATE TABLE Warehouse.PackageTypes_Archive (
    PackageTypeID INTEGER NOT NULL,
    PackageTypeName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Warehouse.PackageTypes
-- ========================================
CREATE TABLE Warehouse.PackageTypes (
    PackageTypeID INTEGER NOT NULL,
    PackageTypeName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Warehouse_PackageTypes PRIMARY KEY (PackageTypeID)
);

ALTER TABLE Warehouse.PackageTypes ADD CONSTRAINT UQ_Warehouse_PackageTypes_PackageTypeName UNIQUE (PackageTypeName);

-- ========================================
-- Table: Warehouse.StockGroups_Archive
-- ========================================
CREATE TABLE Warehouse.StockGroups_Archive (
    StockGroupID INTEGER NOT NULL,
    StockGroupName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Warehouse.StockGroups
-- ========================================
CREATE TABLE Warehouse.StockGroups (
    StockGroupID INTEGER NOT NULL,
    StockGroupName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Warehouse_StockGroups PRIMARY KEY (StockGroupID)
);

ALTER TABLE Warehouse.StockGroups ADD CONSTRAINT UQ_Warehouse_StockGroups_StockGroupName UNIQUE (StockGroupName);

-- ========================================
-- Table: Application.StateProvinces_Archive
-- ========================================
CREATE TABLE Application.StateProvinces_Archive (
    StateProvinceID INTEGER NOT NULL,
    StateProvinceCode VARCHAR(5) NOT NULL,
    StateProvinceName VARCHAR(50) NOT NULL,
    CountryID INTEGER NOT NULL,
    SalesTerritory VARCHAR(50) NOT NULL,
    Border CLOB(2G),
    LatestRecordedPopulation BIGINT,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Application.StateProvinces
-- ========================================
CREATE TABLE Application.StateProvinces (
    StateProvinceID INTEGER NOT NULL,
    StateProvinceCode VARCHAR(5) NOT NULL,
    StateProvinceName VARCHAR(50) NOT NULL,
    CountryID INTEGER NOT NULL,
    SalesTerritory VARCHAR(50) NOT NULL,
    Border CLOB(2G),
    LatestRecordedPopulation BIGINT,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_StateProvinces PRIMARY KEY (StateProvinceID)
);

ALTER TABLE Application.StateProvinces ADD CONSTRAINT UQ_Application_StateProvinces_StateProvinceName UNIQUE (StateProvinceName);

-- ========================================
-- Table: Application.Cities_Archive
-- ========================================
CREATE TABLE Application.Cities_Archive (
    CityID INTEGER NOT NULL,
    CityName VARCHAR(50) NOT NULL,
    StateProvinceID INTEGER NOT NULL,
    Location CLOB(2G),
    LatestRecordedPopulation BIGINT,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Application.Cities
-- ========================================
CREATE TABLE Application.Cities (
    CityID INTEGER NOT NULL,
    CityName VARCHAR(50) NOT NULL,
    StateProvinceID INTEGER NOT NULL,
    Location CLOB(2G),
    LatestRecordedPopulation BIGINT,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_Cities PRIMARY KEY (CityID)
);

-- ========================================
-- Table: Purchasing.Suppliers_Archive
-- ========================================
CREATE TABLE Purchasing.Suppliers_Archive (
    SupplierID INTEGER NOT NULL,
    SupplierName VARCHAR(100) NOT NULL,
    SupplierCategoryID INTEGER NOT NULL,
    PrimaryContactPersonID INTEGER NOT NULL,
    AlternateContactPersonID INTEGER NOT NULL,
    DeliveryMethodID INTEGER,
    DeliveryCityID INTEGER NOT NULL,
    PostalCityID INTEGER NOT NULL,
    SupplierReference VARCHAR(20),
    BankAccountName VARCHAR(50),
    BankAccountBranch VARCHAR(50),
    BankAccountCode VARCHAR(20),
    BankAccountNumber VARCHAR(20),
    BankInternationalCode VARCHAR(20),
    PaymentDays INTEGER NOT NULL,
    InternalComments CLOB(2G),
    PhoneNumber VARCHAR(20) NOT NULL,
    FaxNumber VARCHAR(20) NOT NULL,
    WebsiteURL VARCHAR(256) NOT NULL,
    DeliveryAddressLine1 VARCHAR(60) NOT NULL,
    DeliveryAddressLine2 VARCHAR(60),
    DeliveryPostalCode VARCHAR(10) NOT NULL,
    DeliveryLocation CLOB(2G),
    PostalAddressLine1 VARCHAR(60) NOT NULL,
    PostalAddressLine2 VARCHAR(60),
    PostalPostalCode VARCHAR(10) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Purchasing.Suppliers
-- ========================================
CREATE TABLE Purchasing.Suppliers (
    SupplierID INTEGER NOT NULL,
    SupplierName VARCHAR(100) NOT NULL,
    SupplierCategoryID INTEGER NOT NULL,
    PrimaryContactPersonID INTEGER NOT NULL,
    AlternateContactPersonID INTEGER NOT NULL,
    DeliveryMethodID INTEGER,
    DeliveryCityID INTEGER NOT NULL,
    PostalCityID INTEGER NOT NULL,
    SupplierReference VARCHAR(20),
    BankAccountName VARCHAR(50),
    BankAccountBranch VARCHAR(50),
    BankAccountCode VARCHAR(20),
    BankAccountNumber VARCHAR(20),
    BankInternationalCode VARCHAR(20),
    PaymentDays INTEGER NOT NULL,
    InternalComments CLOB(2G),
    PhoneNumber VARCHAR(20) NOT NULL,
    FaxNumber VARCHAR(20) NOT NULL,
    WebsiteURL VARCHAR(256) NOT NULL,
    DeliveryAddressLine1 VARCHAR(60) NOT NULL,
    DeliveryAddressLine2 VARCHAR(60),
    DeliveryPostalCode VARCHAR(10) NOT NULL,
    DeliveryLocation CLOB(2G),
    PostalAddressLine1 VARCHAR(60) NOT NULL,
    PostalAddressLine2 VARCHAR(60),
    PostalPostalCode VARCHAR(10) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Purchasing_Suppliers PRIMARY KEY (SupplierID)
);

ALTER TABLE Purchasing.Suppliers ADD CONSTRAINT UQ_Purchasing_Suppliers_SupplierName UNIQUE (SupplierName);

-- ========================================
-- Table: Sales.Customers_Archive
-- ========================================
CREATE TABLE Sales.Customers_Archive (
    CustomerID INTEGER NOT NULL,
    CustomerName VARCHAR(100) NOT NULL,
    BillToCustomerID INTEGER NOT NULL,
    CustomerCategoryID INTEGER NOT NULL,
    BuyingGroupID INTEGER,
    PrimaryContactPersonID INTEGER NOT NULL,
    AlternateContactPersonID INTEGER,
    DeliveryMethodID INTEGER NOT NULL,
    DeliveryCityID INTEGER NOT NULL,
    PostalCityID INTEGER NOT NULL,
    CreditLimit DECIMAL(18, 2),
    AccountOpenedDate DATE NOT NULL,
    StandardDiscountPercentage DECIMAL(18, 3) NOT NULL,
    IsStatementSent SMALLINT NOT NULL,
    IsOnCreditHold SMALLINT NOT NULL,
    PaymentDays INTEGER NOT NULL,
    PhoneNumber VARCHAR(20) NOT NULL,
    FaxNumber VARCHAR(20) NOT NULL,
    DeliveryRun VARCHAR(5),
    RunPosition VARCHAR(5),
    WebsiteURL VARCHAR(256) NOT NULL,
    DeliveryAddressLine1 VARCHAR(60) NOT NULL,
    DeliveryAddressLine2 VARCHAR(60),
    DeliveryPostalCode VARCHAR(10) NOT NULL,
    DeliveryLocation CLOB(2G),
    PostalAddressLine1 VARCHAR(60) NOT NULL,
    PostalAddressLine2 VARCHAR(60),
    PostalPostalCode VARCHAR(10) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Sales.Customers
-- ========================================
CREATE TABLE Sales.Customers (
    CustomerID INTEGER NOT NULL,
    CustomerName VARCHAR(100) NOT NULL,
    BillToCustomerID INTEGER NOT NULL,
    CustomerCategoryID INTEGER NOT NULL,
    BuyingGroupID INTEGER,
    PrimaryContactPersonID INTEGER NOT NULL,
    AlternateContactPersonID INTEGER,
    DeliveryMethodID INTEGER NOT NULL,
    DeliveryCityID INTEGER NOT NULL,
    PostalCityID INTEGER NOT NULL,
    CreditLimit DECIMAL(18, 2),
    AccountOpenedDate DATE NOT NULL,
    StandardDiscountPercentage DECIMAL(18, 3) NOT NULL,
    IsStatementSent SMALLINT NOT NULL,
    IsOnCreditHold SMALLINT NOT NULL,
    PaymentDays INTEGER NOT NULL,
    PhoneNumber VARCHAR(20) NOT NULL,
    FaxNumber VARCHAR(20) NOT NULL,
    DeliveryRun VARCHAR(5),
    RunPosition VARCHAR(5),
    WebsiteURL VARCHAR(256) NOT NULL,
    DeliveryAddressLine1 VARCHAR(60) NOT NULL,
    DeliveryAddressLine2 VARCHAR(60),
    DeliveryPostalCode VARCHAR(10) NOT NULL,
    DeliveryLocation CLOB(2G),
    PostalAddressLine1 VARCHAR(60) NOT NULL,
    PostalAddressLine2 VARCHAR(60),
    PostalPostalCode VARCHAR(10) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Sales_Customers PRIMARY KEY (CustomerID)
);

ALTER TABLE Sales.Customers ADD CONSTRAINT UQ_Sales_Customers_CustomerName UNIQUE (CustomerName);

-- ========================================
-- Table: Warehouse.ColdRoomTemperatures_Archive
-- ========================================
CREATE TABLE Warehouse.ColdRoomTemperatures_Archive (
    ColdRoomTemperatureID BIGINT NOT NULL,
    ColdRoomSensorNumber INTEGER NOT NULL,
    RecordedWhen TIMESTAMP NOT NULL,
    Temperature DECIMAL(10, 2) NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Warehouse.ColdRoomTemperatures
-- ========================================
CREATE TABLE Warehouse.ColdRoomTemperatures (
    ColdRoomTemperatureID BIGINT NOT NULL,
    ColdRoomSensorNumber INTEGER NOT NULL,
    RecordedWhen TIMESTAMP NOT NULL,
    Temperature DECIMAL(10, 2) NOT NULL,
    ,CONSTRAINT PK_Warehouse_ColdRoomTemperatures PRIMARY KEY (ColdRoomTemperatureID)
);

CREATE INDEX IX_Warehouse_ColdRoomTemperatures_ColdRoomSensorNumber ON Warehouse.ColdRoomTemperatures (ColdRoomSensorNumber);

-- Sequence for auto-increment column ColdRoomTemperatureID
CREATE SEQUENCE Warehouse.ColdRoomTemperatures_ColdRoomTemperatureID_SEQ START WITH 1 INCREMENT BY 1;
ALTER TABLE Warehouse.ColdRoomTemperatures ALTER COLUMN ColdRoomTemperatureID
    SET DEFAULT NEXT VALUE FOR Warehouse.ColdRoomTemperatures_ColdRoomTemperatureID_SEQ;

-- ========================================
-- Table: Application.People_Archive
-- ========================================
CREATE TABLE Application.People_Archive (
    PersonID INTEGER NOT NULL,
    FullName VARCHAR(50) NOT NULL,
    PreferredName VARCHAR(50) NOT NULL,
    SearchName VARCHAR(101) NOT NULL,
    IsPermittedToLogon SMALLINT NOT NULL,
    LogonName VARCHAR(50),
    IsExternalLogonProvider SMALLINT NOT NULL,
    HashedPassword BLOB(2G),
    IsSystemUser SMALLINT NOT NULL,
    IsEmployee SMALLINT NOT NULL,
    IsSalesperson SMALLINT NOT NULL,
    UserPreferences CLOB(2G),
    PhoneNumber VARCHAR(20),
    FaxNumber VARCHAR(20),
    EmailAddress VARCHAR(256),
    Photo BLOB(2G),
    CustomFields CLOB(2G),
    OtherLanguages CLOB(2G),
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Application.People
-- ========================================
CREATE TABLE Application.People (
    PersonID INTEGER NOT NULL,
    FullName VARCHAR(50) NOT NULL,
    PreferredName VARCHAR(50) NOT NULL,
    IsPermittedToLogon SMALLINT NOT NULL,
    LogonName VARCHAR(50),
    IsExternalLogonProvider SMALLINT NOT NULL,
    HashedPassword BLOB(2G),
    IsSystemUser SMALLINT NOT NULL,
    IsEmployee SMALLINT NOT NULL,
    IsSalesperson SMALLINT NOT NULL,
    UserPreferences CLOB(2G),
    PhoneNumber VARCHAR(20),
    FaxNumber VARCHAR(20),
    EmailAddress VARCHAR(256),
    Photo BLOB(2G),
    CustomFields CLOB(2G),
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_People PRIMARY KEY (PersonID)
);

-- ========================================
-- Table: Warehouse.StockItems_Archive
-- ========================================
CREATE TABLE Warehouse.StockItems_Archive (
    StockItemID INTEGER NOT NULL,
    StockItemName VARCHAR(100) NOT NULL,
    SupplierID INTEGER NOT NULL,
    ColorID INTEGER,
    UnitPackageID INTEGER NOT NULL,
    OuterPackageID INTEGER NOT NULL,
    Brand VARCHAR(50),
    Size VARCHAR(20),
    LeadTimeDays INTEGER NOT NULL,
    QuantityPerOuter INTEGER NOT NULL,
    IsChillerStock SMALLINT NOT NULL,
    Barcode VARCHAR(50),
    TaxRate DECIMAL(18, 3) NOT NULL,
    UnitPrice DECIMAL(18, 2) NOT NULL,
    RecommendedRetailPrice DECIMAL(18, 2),
    TypicalWeightPerUnit DECIMAL(18, 3) NOT NULL,
    MarketingComments CLOB(2G),
    InternalComments CLOB(2G),
    Photo BLOB(2G),
    CustomFields CLOB(2G),
    Tags CLOB(2G),
    SearchDetails CLOB(2G) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Warehouse.StockItems
-- ========================================
CREATE TABLE Warehouse.StockItems (
    StockItemID INTEGER NOT NULL,
    StockItemName VARCHAR(100) NOT NULL,
    SupplierID INTEGER NOT NULL,
    ColorID INTEGER,
    UnitPackageID INTEGER NOT NULL,
    OuterPackageID INTEGER NOT NULL,
    Brand VARCHAR(50),
    Size VARCHAR(20),
    LeadTimeDays INTEGER NOT NULL,
    QuantityPerOuter INTEGER NOT NULL,
    IsChillerStock SMALLINT NOT NULL,
    Barcode VARCHAR(50),
    TaxRate DECIMAL(18, 3) NOT NULL,
    UnitPrice DECIMAL(18, 2) NOT NULL,
    RecommendedRetailPrice DECIMAL(18, 2),
    TypicalWeightPerUnit DECIMAL(18, 3) NOT NULL,
    MarketingComments CLOB(2G),
    InternalComments CLOB(2G),
    Photo BLOB(2G),
    CustomFields CLOB(2G),
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Warehouse_StockItems PRIMARY KEY (StockItemID)
);

ALTER TABLE Warehouse.StockItems ADD CONSTRAINT UQ_Warehouse_StockItems_StockItemName UNIQUE (StockItemName);

-- ========================================
-- Table: Application.Countries_Archive
-- ========================================
CREATE TABLE Application.Countries_Archive (
    CountryID INTEGER NOT NULL,
    CountryName VARCHAR(60) NOT NULL,
    FormalName VARCHAR(60) NOT NULL,
    IsoAlpha3Code VARCHAR(3),
    IsoNumericCode INTEGER,
    CountryType VARCHAR(20),
    LatestRecordedPopulation BIGINT,
    Continent VARCHAR(30) NOT NULL,
    Region VARCHAR(30) NOT NULL,
    Subregion VARCHAR(30) NOT NULL,
    Border CLOB(2G),
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Application.Countries
-- ========================================
CREATE TABLE Application.Countries (
    CountryID INTEGER NOT NULL,
    CountryName VARCHAR(60) NOT NULL,
    FormalName VARCHAR(60) NOT NULL,
    IsoAlpha3Code VARCHAR(3),
    IsoNumericCode INTEGER,
    CountryType VARCHAR(20),
    LatestRecordedPopulation BIGINT,
    Continent VARCHAR(30) NOT NULL,
    Region VARCHAR(30) NOT NULL,
    Subregion VARCHAR(30) NOT NULL,
    Border CLOB(2G),
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_Countries PRIMARY KEY (CountryID)
);

ALTER TABLE Application.Countries ADD CONSTRAINT UQ_Application_Countries_CountryName UNIQUE (CountryName);

ALTER TABLE Application.Countries ADD CONSTRAINT UQ_Application_Countries_FormalName UNIQUE (FormalName);

-- ========================================
-- Table: Application.DeliveryMethods_Archive
-- ========================================
CREATE TABLE Application.DeliveryMethods_Archive (
    DeliveryMethodID INTEGER NOT NULL,
    DeliveryMethodName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Application.DeliveryMethods
-- ========================================
CREATE TABLE Application.DeliveryMethods (
    DeliveryMethodID INTEGER NOT NULL,
    DeliveryMethodName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_DeliveryMethods PRIMARY KEY (DeliveryMethodID)
);

ALTER TABLE Application.DeliveryMethods ADD CONSTRAINT UQ_Application_DeliveryMethods_DeliveryMethodName UNIQUE (DeliveryMethodName);

-- ========================================
-- Table: Application.PaymentMethods_Archive
-- ========================================
CREATE TABLE Application.PaymentMethods_Archive (
    PaymentMethodID INTEGER NOT NULL,
    PaymentMethodName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Application.PaymentMethods
-- ========================================
CREATE TABLE Application.PaymentMethods (
    PaymentMethodID INTEGER NOT NULL,
    PaymentMethodName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_PaymentMethods PRIMARY KEY (PaymentMethodID)
);

ALTER TABLE Application.PaymentMethods ADD CONSTRAINT UQ_Application_PaymentMethods_PaymentMethodName UNIQUE (PaymentMethodName);

-- ========================================
-- Table: Purchasing.SupplierCategories_Archive
-- ========================================
CREATE TABLE Purchasing.SupplierCategories_Archive (
    SupplierCategoryID INTEGER NOT NULL,
    SupplierCategoryName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Purchasing.SupplierCategories
-- ========================================
CREATE TABLE Purchasing.SupplierCategories (
    SupplierCategoryID INTEGER NOT NULL,
    SupplierCategoryName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Purchasing_SupplierCategories PRIMARY KEY (SupplierCategoryID)
);

ALTER TABLE Purchasing.SupplierCategories ADD CONSTRAINT UQ_Purchasing_SupplierCategories_SupplierCategoryName UNIQUE (SupplierCategoryName);

-- ========================================
-- Table: Sales.BuyingGroups_Archive
-- ========================================
CREATE TABLE Sales.BuyingGroups_Archive (
    BuyingGroupID INTEGER NOT NULL,
    BuyingGroupName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Sales.BuyingGroups
-- ========================================
CREATE TABLE Sales.BuyingGroups (
    BuyingGroupID INTEGER NOT NULL,
    BuyingGroupName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Sales_BuyingGroups PRIMARY KEY (BuyingGroupID)
);

ALTER TABLE Sales.BuyingGroups ADD CONSTRAINT UQ_Sales_BuyingGroups_BuyingGroupName UNIQUE (BuyingGroupName);

-- ========================================
-- Table: Sales.CustomerCategories_Archive
-- ========================================
CREATE TABLE Sales.CustomerCategories_Archive (
    CustomerCategoryID INTEGER NOT NULL,
    CustomerCategoryName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Sales.CustomerCategories
-- ========================================
CREATE TABLE Sales.CustomerCategories (
    CustomerCategoryID INTEGER NOT NULL,
    CustomerCategoryName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Sales_CustomerCategories PRIMARY KEY (CustomerCategoryID)
);

ALTER TABLE Sales.CustomerCategories ADD CONSTRAINT UQ_Sales_CustomerCategories_CustomerCategoryName UNIQUE (CustomerCategoryName);

-- ========================================
-- Table: Warehouse.VehicleTemperatures
-- ========================================
CREATE TABLE Warehouse.VehicleTemperatures (
    VehicleTemperatureID BIGINT NOT NULL,
    VehicleRegistration VARCHAR(20) NOT NULL,
    ChillerSensorNumber INTEGER NOT NULL,
    RecordedWhen TIMESTAMP NOT NULL,
    Temperature DECIMAL(10, 2) NOT NULL,
    FullSensorData VARCHAR(1000),
    IsCompressed SMALLINT NOT NULL,
    CompressedSensorData BLOB(2G),
    ,CONSTRAINT PK_Warehouse_VehicleTemperatures PRIMARY KEY (VehicleTemperatureID)
);

-- Sequence for auto-increment column VehicleTemperatureID
CREATE SEQUENCE Warehouse.VehicleTemperatures_VehicleTemperatureID_SEQ START WITH 1 INCREMENT BY 1;
ALTER TABLE Warehouse.VehicleTemperatures ALTER COLUMN VehicleTemperatureID
    SET DEFAULT NEXT VALUE FOR Warehouse.VehicleTemperatures_VehicleTemperatureID_SEQ;

-- ========================================
-- Table: Application.TransactionTypes_Archive
-- ========================================
CREATE TABLE Application.TransactionTypes_Archive (
    TransactionTypeID INTEGER NOT NULL,
    TransactionTypeName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ValidFrom TIMESTAMP NOT NULL,
    ValidTo TIMESTAMP NOT NULL
);

-- ========================================
-- Table: Application.TransactionTypes
-- ========================================
CREATE TABLE Application.TransactionTypes (
    TransactionTypeID INTEGER NOT NULL,
    TransactionTypeName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_TransactionTypes PRIMARY KEY (TransactionTypeID)
);

ALTER TABLE Application.TransactionTypes ADD CONSTRAINT UQ_Application_TransactionTypes_TransactionTypeName UNIQUE (TransactionTypeName);

-- ========================================
-- Table: Application.SystemParameters
-- ========================================
CREATE TABLE Application.SystemParameters (
    SystemParameterID INTEGER NOT NULL,
    DeliveryAddressLine1 VARCHAR(60) NOT NULL,
    DeliveryAddressLine2 VARCHAR(60),
    DeliveryCityID INTEGER NOT NULL,
    DeliveryPostalCode VARCHAR(10) NOT NULL,
    DeliveryLocation CLOB(2G) NOT NULL,
    PostalAddressLine1 VARCHAR(60) NOT NULL,
    PostalAddressLine2 VARCHAR(60),
    PostalCityID INTEGER NOT NULL,
    PostalPostalCode VARCHAR(10) NOT NULL,
    ApplicationSettings CLOB(2G) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Application_SystemParameters PRIMARY KEY (SystemParameterID)
);

-- ========================================
-- Table: Purchasing.PurchaseOrderLines
-- ========================================
CREATE TABLE Purchasing.PurchaseOrderLines (
    PurchaseOrderLineID INTEGER NOT NULL,
    PurchaseOrderID INTEGER NOT NULL,
    StockItemID INTEGER NOT NULL,
    OrderedOuters INTEGER NOT NULL,
    Description VARCHAR(100) NOT NULL,
    ReceivedOuters INTEGER NOT NULL,
    PackageTypeID INTEGER NOT NULL,
    ExpectedUnitPricePerOuter DECIMAL(18, 2),
    LastReceiptDate DATE,
    IsOrderLineFinalized SMALLINT NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Purchasing_PurchaseOrderLines PRIMARY KEY (PurchaseOrderLineID)
);

-- ========================================
-- Table: Purchasing.PurchaseOrders
-- ========================================
CREATE TABLE Purchasing.PurchaseOrders (
    PurchaseOrderID INTEGER NOT NULL,
    SupplierID INTEGER NOT NULL,
    OrderDate DATE NOT NULL,
    DeliveryMethodID INTEGER NOT NULL,
    ContactPersonID INTEGER NOT NULL,
    ExpectedDeliveryDate DATE,
    SupplierReference VARCHAR(20),
    IsOrderFinalized SMALLINT NOT NULL,
    Comments CLOB(2G),
    InternalComments CLOB(2G),
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Purchasing_PurchaseOrders PRIMARY KEY (PurchaseOrderID)
);

-- ========================================
-- Table: Purchasing.SupplierTransactions
-- ========================================
CREATE TABLE Purchasing.SupplierTransactions (
    SupplierTransactionID INTEGER NOT NULL,
    SupplierID INTEGER NOT NULL,
    TransactionTypeID INTEGER NOT NULL,
    PurchaseOrderID INTEGER,
    PaymentMethodID INTEGER,
    SupplierInvoiceNumber VARCHAR(20),
    TransactionDate DATE NOT NULL,
    AmountExcludingTax DECIMAL(18, 2) NOT NULL,
    TaxAmount DECIMAL(18, 2) NOT NULL,
    TransactionAmount DECIMAL(18, 2) NOT NULL,
    OutstandingBalance DECIMAL(18, 2) NOT NULL,
    FinalizationDate DATE,
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Purchasing_SupplierTransactions PRIMARY KEY (SupplierTransactionID)
);

-- ========================================
-- Table: Sales.CustomerTransactions
-- ========================================
CREATE TABLE Sales.CustomerTransactions (
    CustomerTransactionID INTEGER NOT NULL,
    CustomerID INTEGER NOT NULL,
    TransactionTypeID INTEGER NOT NULL,
    InvoiceID INTEGER,
    PaymentMethodID INTEGER,
    TransactionDate DATE NOT NULL,
    AmountExcludingTax DECIMAL(18, 2) NOT NULL,
    TaxAmount DECIMAL(18, 2) NOT NULL,
    TransactionAmount DECIMAL(18, 2) NOT NULL,
    OutstandingBalance DECIMAL(18, 2) NOT NULL,
    FinalizationDate DATE,
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Sales_CustomerTransactions PRIMARY KEY (CustomerTransactionID)
);

-- ========================================
-- Table: Sales.InvoiceLines
-- ========================================
CREATE TABLE Sales.InvoiceLines (
    InvoiceLineID INTEGER NOT NULL,
    InvoiceID INTEGER NOT NULL,
    StockItemID INTEGER NOT NULL,
    Description VARCHAR(100) NOT NULL,
    PackageTypeID INTEGER NOT NULL,
    Quantity INTEGER NOT NULL,
    UnitPrice DECIMAL(18, 2),
    TaxRate DECIMAL(18, 3) NOT NULL,
    TaxAmount DECIMAL(18, 2) NOT NULL,
    LineProfit DECIMAL(18, 2) NOT NULL,
    ExtendedPrice DECIMAL(18, 2) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Sales_InvoiceLines PRIMARY KEY (InvoiceLineID)
);

-- ========================================
-- Table: Sales.Invoices
-- ========================================
CREATE TABLE Sales.Invoices (
    InvoiceID INTEGER NOT NULL,
    CustomerID INTEGER NOT NULL,
    BillToCustomerID INTEGER NOT NULL,
    OrderID INTEGER,
    DeliveryMethodID INTEGER NOT NULL,
    ContactPersonID INTEGER NOT NULL,
    AccountsPersonID INTEGER NOT NULL,
    SalespersonPersonID INTEGER NOT NULL,
    PackedByPersonID INTEGER NOT NULL,
    InvoiceDate DATE NOT NULL,
    CustomerPurchaseOrderNumber VARCHAR(20),
    IsCreditNote SMALLINT NOT NULL,
    CreditNoteReason CLOB(2G),
    Comments CLOB(2G),
    DeliveryInstructions CLOB(2G),
    InternalComments CLOB(2G),
    TotalDryItems INTEGER NOT NULL,
    TotalChillerItems INTEGER NOT NULL,
    DeliveryRun VARCHAR(5),
    RunPosition VARCHAR(5),
    ReturnedDeliveryData CLOB(2G),
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Sales_Invoices PRIMARY KEY (InvoiceID)
);

-- ========================================
-- Table: Sales.OrderLines
-- ========================================
CREATE TABLE Sales.OrderLines (
    OrderLineID INTEGER NOT NULL,
    OrderID INTEGER NOT NULL,
    StockItemID INTEGER NOT NULL,
    Description VARCHAR(100) NOT NULL,
    PackageTypeID INTEGER NOT NULL,
    Quantity INTEGER NOT NULL,
    UnitPrice DECIMAL(18, 2),
    TaxRate DECIMAL(18, 3) NOT NULL,
    PickedQuantity INTEGER NOT NULL,
    PickingCompletedWhen TIMESTAMP,
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Sales_OrderLines PRIMARY KEY (OrderLineID)
);

-- ========================================
-- Table: Sales.Orders
-- ========================================
CREATE TABLE Sales.Orders (
    OrderID INTEGER NOT NULL,
    CustomerID INTEGER NOT NULL,
    SalespersonPersonID INTEGER NOT NULL,
    PickedByPersonID INTEGER,
    ContactPersonID INTEGER NOT NULL,
    BackorderOrderID INTEGER,
    OrderDate DATE NOT NULL,
    ExpectedDeliveryDate DATE NOT NULL,
    CustomerPurchaseOrderNumber VARCHAR(20),
    IsUndersupplyBackordered SMALLINT NOT NULL,
    Comments CLOB(2G),
    DeliveryInstructions CLOB(2G),
    InternalComments CLOB(2G),
    PickingCompletedWhen TIMESTAMP,
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Sales_Orders PRIMARY KEY (OrderID)
);

-- ========================================
-- Table: Sales.SpecialDeals
-- ========================================
CREATE TABLE Sales.SpecialDeals (
    SpecialDealID INTEGER NOT NULL,
    StockItemID INTEGER,
    CustomerID INTEGER,
    BuyingGroupID INTEGER,
    CustomerCategoryID INTEGER,
    StockGroupID INTEGER,
    DealDescription VARCHAR(30) NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    DiscountAmount DECIMAL(18, 2),
    DiscountPercentage DECIMAL(18, 3),
    UnitPrice DECIMAL(18, 2),
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Sales_SpecialDeals PRIMARY KEY (SpecialDealID)
);

-- ========================================
-- Table: Warehouse.StockItemHoldings
-- ========================================
CREATE TABLE Warehouse.StockItemHoldings (
    StockItemID INTEGER NOT NULL,
    QuantityOnHand INTEGER NOT NULL,
    BinLocation VARCHAR(20) NOT NULL,
    LastStocktakeQuantity INTEGER NOT NULL,
    LastCostPrice DECIMAL(18, 2) NOT NULL,
    ReorderLevel INTEGER NOT NULL,
    TargetStockLevel INTEGER NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Warehouse_StockItemHoldings PRIMARY KEY (StockItemID)
);

-- ========================================
-- Table: Warehouse.StockItemStockGroups
-- ========================================
CREATE TABLE Warehouse.StockItemStockGroups (
    StockItemStockGroupID INTEGER NOT NULL,
    StockItemID INTEGER NOT NULL,
    StockGroupID INTEGER NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Warehouse_StockItemStockGroups PRIMARY KEY (StockItemStockGroupID)
);

ALTER TABLE Warehouse.StockItemStockGroups ADD CONSTRAINT UQ_StockItemStockGroups_StockGroupID_Lookup UNIQUE (StockGroupID, StockItemID);

ALTER TABLE Warehouse.StockItemStockGroups ADD CONSTRAINT UQ_StockItemStockGroups_StockItemID_Lookup UNIQUE (StockItemID, StockGroupID);

-- ========================================
-- Table: Warehouse.StockItemTransactions
-- ========================================
CREATE TABLE Warehouse.StockItemTransactions (
    StockItemTransactionID INTEGER NOT NULL,
    StockItemID INTEGER NOT NULL,
    TransactionTypeID INTEGER NOT NULL,
    CustomerID INTEGER,
    InvoiceID INTEGER,
    SupplierID INTEGER,
    PurchaseOrderID INTEGER,
    TransactionOccurredWhen TIMESTAMP NOT NULL,
    Quantity DECIMAL(18, 3) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    LastEditedWhen TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Warehouse_StockItemTransactions PRIMARY KEY (StockItemTransactionID)
);
