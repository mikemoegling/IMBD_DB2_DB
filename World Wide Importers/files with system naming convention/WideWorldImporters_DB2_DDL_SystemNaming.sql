-- ========================================
-- MS SQL Server to IBM i DB2 Conversion
-- WITH SYSTEM NAMING CONVENTION
-- Date: 2026-02-07
-- ========================================
-- This script includes:
--   1. SQL naming: SCHEMA.TABLE with long column names
--   2. System naming: FOR SYSTEM NAME clause (10-char limits)
--   3. LABEL ON statements for field text
-- ========================================

-- Set SQL naming convention
SET CURRENT SCHEMA = WAREHOUSE;

-- ========================================
-- Table: Warehouse.Colors_Archive
-- System: WAREHOUSE/WHCLRS_RCH
-- ========================================
CREATE TABLE Warehouse.Colors_Archive
    FOR SYSTEM NAME WHCLRS_RCH (
    ColorID FOR COLUMN COLORID
        INTEGER NOT NULL,
    ColorName FOR COLUMN COLORNAME
        VARCHAR(20) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.Colors_Archive.ColorID IS 'ColorID';
LABEL ON COLUMN Warehouse.Colors_Archive.ColorName IS 'ColorName';
LABEL ON COLUMN Warehouse.Colors_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Warehouse.Colors_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Warehouse.Colors_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Warehouse.Colors_Archive IS 'Colors_Archive';

-- ========================================
-- Table: Warehouse.Colors
-- System: WAREHOUSE/WHCOLORS
-- ========================================
CREATE TABLE Warehouse.Colors
    FOR SYSTEM NAME WHCOLORS (
    ColorID FOR COLUMN COLORID
        INTEGER NOT NULL,
    ColorName FOR COLUMN COLORNAME
        VARCHAR(20) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Warehouse_Colors PRIMARY KEY (ColorID)
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.Colors.ColorID IS 'ColorID';
LABEL ON COLUMN Warehouse.Colors.ColorName IS 'ColorName';
LABEL ON COLUMN Warehouse.Colors.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Warehouse.Colors IS 'Colors';

ALTER TABLE Warehouse.Colors ADD CONSTRAINT UQ_Warehouse_Colors_ColorName UNIQUE (ColorName);

-- ========================================
-- Table: Warehouse.PackageTypes_Archive
-- System: WAREHOUSE/WHPKGTYPS_
-- ========================================
CREATE TABLE Warehouse.PackageTypes_Archive
    FOR SYSTEM NAME WHPKGTYPS_ (
    PackageTypeID FOR COLUMN PKGTYPID
        INTEGER NOT NULL,
    PackageTypeName FOR COLUMN PKGTYPNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.PackageTypes_Archive.PackageTypeID IS 'PackageTypeID';
LABEL ON COLUMN Warehouse.PackageTypes_Archive.PackageTypeName IS 'PackageTypeName';
LABEL ON COLUMN Warehouse.PackageTypes_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Warehouse.PackageTypes_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Warehouse.PackageTypes_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Warehouse.PackageTypes_Archive IS 'PackageTypes_Archive';

-- ========================================
-- Table: Warehouse.PackageTypes
-- System: WAREHOUSE/WHPKGTYPS
-- ========================================
CREATE TABLE Warehouse.PackageTypes
    FOR SYSTEM NAME WHPKGTYPS (
    PackageTypeID FOR COLUMN PKGTYPID
        INTEGER NOT NULL,
    PackageTypeName FOR COLUMN PKGTYPNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Warehouse_PackageTypes PRIMARY KEY (PackageTypeID)
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.PackageTypes.PackageTypeID IS 'PackageTypeID';
LABEL ON COLUMN Warehouse.PackageTypes.PackageTypeName IS 'PackageTypeName';
LABEL ON COLUMN Warehouse.PackageTypes.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Warehouse.PackageTypes IS 'PackageTypes';

ALTER TABLE Warehouse.PackageTypes ADD CONSTRAINT UQ_Warehouse_PackageTypes_PackageTypeName UNIQUE (PackageTypeName);

-- ========================================
-- Table: Warehouse.StockGroups_Archive
-- System: WAREHOUSE/WHSTKGRPS_
-- ========================================
CREATE TABLE Warehouse.StockGroups_Archive
    FOR SYSTEM NAME WHSTKGRPS_ (
    StockGroupID FOR COLUMN STKGROUPID
        INTEGER NOT NULL,
    StockGroupName FOR COLUMN STKGRPNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.StockGroups_Archive.StockGroupID IS 'StockGroupID';
LABEL ON COLUMN Warehouse.StockGroups_Archive.StockGroupName IS 'StockGroupName';
LABEL ON COLUMN Warehouse.StockGroups_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Warehouse.StockGroups_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Warehouse.StockGroups_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Warehouse.StockGroups_Archive IS 'StockGroups_Archive';

-- ========================================
-- Table: Warehouse.StockGroups
-- System: WAREHOUSE/WHSTKGRPS
-- ========================================
CREATE TABLE Warehouse.StockGroups
    FOR SYSTEM NAME WHSTKGRPS (
    StockGroupID FOR COLUMN STKGROUPID
        INTEGER NOT NULL,
    StockGroupName FOR COLUMN STKGRPNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Warehouse_StockGroups PRIMARY KEY (StockGroupID)
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.StockGroups.StockGroupID IS 'StockGroupID';
LABEL ON COLUMN Warehouse.StockGroups.StockGroupName IS 'StockGroupName';
LABEL ON COLUMN Warehouse.StockGroups.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Warehouse.StockGroups IS 'StockGroups';

ALTER TABLE Warehouse.StockGroups ADD CONSTRAINT UQ_Warehouse_StockGroups_StockGroupName UNIQUE (StockGroupName);

-- ========================================
-- Table: Application.StateProvinces_Archive
-- System: APPLICATION/APSTPRVS_R
-- ========================================
CREATE TABLE Application.StateProvinces_Archive
    FOR SYSTEM NAME APSTPRVS_R (
    StateProvinceID FOR COLUMN STPROVID
        INTEGER NOT NULL,
    StateProvinceCode FOR COLUMN STPROVCD
        VARCHAR(5) NOT NULL,
    StateProvinceName FOR COLUMN STPROVNAM
        VARCHAR(50) NOT NULL,
    CountryID FOR COLUMN COUNTRYID
        INTEGER NOT NULL,
    SalesTerritory FOR COLUMN SLSTERR
        VARCHAR(50) NOT NULL,
    Border FOR COLUMN BORDER
        CLOB(2G) ,
    LatestRecordedPopulation FOR COLUMN LSTRCDPOP
        BIGINT ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Application.StateProvinces_Archive.StateProvinceID IS 'StateProvinceID';
LABEL ON COLUMN Application.StateProvinces_Archive.StateProvinceCode IS 'StateProvinceCode';
LABEL ON COLUMN Application.StateProvinces_Archive.StateProvinceName IS 'StateProvinceName';
LABEL ON COLUMN Application.StateProvinces_Archive.CountryID IS 'CountryID';
LABEL ON COLUMN Application.StateProvinces_Archive.SalesTerritory IS 'SalesTerritory';
LABEL ON COLUMN Application.StateProvinces_Archive.Border IS 'Border';
LABEL ON COLUMN Application.StateProvinces_Archive.LatestRecordedPopulation IS 'LatestRecordedPopulation';
LABEL ON COLUMN Application.StateProvinces_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Application.StateProvinces_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Application.StateProvinces_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Application.StateProvinces_Archive IS 'StateProvinces_Archive';

-- ========================================
-- Table: Application.StateProvinces
-- System: APPLICATION/APSTPROVS
-- ========================================
CREATE TABLE Application.StateProvinces
    FOR SYSTEM NAME APSTPROVS (
    StateProvinceID FOR COLUMN STPROVID
        INTEGER NOT NULL,
    StateProvinceCode FOR COLUMN STPROVCD
        VARCHAR(5) NOT NULL,
    StateProvinceName FOR COLUMN STPROVNAM
        VARCHAR(50) NOT NULL,
    CountryID FOR COLUMN COUNTRYID
        INTEGER NOT NULL,
    SalesTerritory FOR COLUMN SLSTERR
        VARCHAR(50) NOT NULL,
    Border FOR COLUMN BORDER
        CLOB(2G) ,
    LatestRecordedPopulation FOR COLUMN LSTRCDPOP
        BIGINT ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_StateProvinces PRIMARY KEY (StateProvinceID)
);

-- Field labels (system names)
LABEL ON COLUMN Application.StateProvinces.StateProvinceID IS 'StateProvinceID';
LABEL ON COLUMN Application.StateProvinces.StateProvinceCode IS 'StateProvinceCode';
LABEL ON COLUMN Application.StateProvinces.StateProvinceName IS 'StateProvinceName';
LABEL ON COLUMN Application.StateProvinces.CountryID IS 'CountryID';
LABEL ON COLUMN Application.StateProvinces.SalesTerritory IS 'SalesTerritory';
LABEL ON COLUMN Application.StateProvinces.Border IS 'Border';
LABEL ON COLUMN Application.StateProvinces.LatestRecordedPopulation IS 'LatestRecordedPopulation';
LABEL ON COLUMN Application.StateProvinces.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Application.StateProvinces IS 'StateProvinces';

ALTER TABLE Application.StateProvinces ADD CONSTRAINT UQ_Application_StateProvinces_StateProvinceName UNIQUE (StateProvinceName);

-- ========================================
-- Table: Application.Cities_Archive
-- System: APPLICATION/APCTS_RCHV
-- ========================================
CREATE TABLE Application.Cities_Archive
    FOR SYSTEM NAME APCTS_RCHV (
    CityID FOR COLUMN CITYID
        INTEGER NOT NULL,
    CityName FOR COLUMN CITYNAME
        VARCHAR(50) NOT NULL,
    StateProvinceID FOR COLUMN STPROVID
        INTEGER NOT NULL,
    Location FOR COLUMN LOCATION
        CLOB(2G) ,
    LatestRecordedPopulation FOR COLUMN LSTRCDPOP
        BIGINT ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Application.Cities_Archive.CityID IS 'CityID';
LABEL ON COLUMN Application.Cities_Archive.CityName IS 'CityName';
LABEL ON COLUMN Application.Cities_Archive.StateProvinceID IS 'StateProvinceID';
LABEL ON COLUMN Application.Cities_Archive.Location IS 'Location';
LABEL ON COLUMN Application.Cities_Archive.LatestRecordedPopulation IS 'LatestRecordedPopulation';
LABEL ON COLUMN Application.Cities_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Application.Cities_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Application.Cities_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Application.Cities_Archive IS 'Cities_Archive';

-- ========================================
-- Table: Application.Cities
-- System: APPLICATION/APCITIES
-- ========================================
CREATE TABLE Application.Cities
    FOR SYSTEM NAME APCITIES (
    CityID FOR COLUMN CITYID
        INTEGER NOT NULL,
    CityName FOR COLUMN CITYNAME
        VARCHAR(50) NOT NULL,
    StateProvinceID FOR COLUMN STPROVID
        INTEGER NOT NULL,
    Location FOR COLUMN LOCATION
        CLOB(2G) ,
    LatestRecordedPopulation FOR COLUMN LSTRCDPOP
        BIGINT ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_Cities PRIMARY KEY (CityID)
);

-- Field labels (system names)
LABEL ON COLUMN Application.Cities.CityID IS 'CityID';
LABEL ON COLUMN Application.Cities.CityName IS 'CityName';
LABEL ON COLUMN Application.Cities.StateProvinceID IS 'StateProvinceID';
LABEL ON COLUMN Application.Cities.Location IS 'Location';
LABEL ON COLUMN Application.Cities.LatestRecordedPopulation IS 'LatestRecordedPopulation';
LABEL ON COLUMN Application.Cities.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Application.Cities IS 'Cities';

-- ========================================
-- Table: Purchasing.Suppliers_Archive
-- System: PURCHASING/PUSPLS_RCH
-- ========================================
CREATE TABLE Purchasing.Suppliers_Archive
    FOR SYSTEM NAME PUSPLS_RCH (
    SupplierID FOR COLUMN SUPPLIERID
        INTEGER NOT NULL,
    SupplierName FOR COLUMN SUPLNAM
        VARCHAR(100) NOT NULL,
    SupplierCategoryID FOR COLUMN SUPLCATID
        INTEGER NOT NULL,
    PrimaryContactPersonID FOR COLUMN PRMCNTCTPR
        INTEGER NOT NULL,
    AlternateContactPersonID FOR COLUMN ALTCNTCTPR
        INTEGER NOT NULL,
    DeliveryMethodID FOR COLUMN DELVMTHDID
        INTEGER ,
    DeliveryCityID FOR COLUMN DELVCITYID
        INTEGER NOT NULL,
    PostalCityID FOR COLUMN POSTCITYID
        INTEGER NOT NULL,
    SupplierReference FOR COLUMN SUPLREF
        VARCHAR(20) ,
    BankAccountName FOR COLUMN BNKACCTNAM
        VARCHAR(50) ,
    BankAccountBranch FOR COLUMN BNKCCTBRNC
        VARCHAR(50) ,
    BankAccountCode FOR COLUMN BANKACCTCD
        VARCHAR(20) ,
    BankAccountNumber FOR COLUMN BNKACCTNBR
        VARCHAR(20) ,
    BankInternationalCode FOR COLUMN BANKINTLCD
        VARCHAR(20) ,
    PaymentDays FOR COLUMN PMTDAYS
        INTEGER NOT NULL,
    InternalComments FOR COLUMN INTCMT
        CLOB(2G) ,
    PhoneNumber FOR COLUMN PHONENBR
        VARCHAR(20) NOT NULL,
    FaxNumber FOR COLUMN FAXNUMBER
        VARCHAR(20) NOT NULL,
    WebsiteURL FOR COLUMN WEBSITEURL
        VARCHAR(256) NOT NULL,
    DeliveryAddressLine1 FOR COLUMN DLVDDRLN1
        VARCHAR(60) NOT NULL,
    DeliveryAddressLine2 FOR COLUMN DLVDDRLN2
        VARCHAR(60) ,
    DeliveryPostalCode FOR COLUMN DELVPOSTCD
        VARCHAR(10) NOT NULL,
    DeliveryLocation FOR COLUMN DELVLOC
        CLOB(2G) ,
    PostalAddressLine1 FOR COLUMN PSTDDRLN1
        VARCHAR(60) NOT NULL,
    PostalAddressLine2 FOR COLUMN PSTDDRLN2
        VARCHAR(60) ,
    PostalPostalCode FOR COLUMN POSTPOSTCD
        VARCHAR(10) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Purchasing.Suppliers_Archive.SupplierID IS 'SupplierID';
LABEL ON COLUMN Purchasing.Suppliers_Archive.SupplierName IS 'SupplierName';
LABEL ON COLUMN Purchasing.Suppliers_Archive.SupplierCategoryID IS 'SupplierCategoryID';
LABEL ON COLUMN Purchasing.Suppliers_Archive.PrimaryContactPersonID IS 'PrimaryContactPersonID';
LABEL ON COLUMN Purchasing.Suppliers_Archive.AlternateContactPersonID IS 'AlternateContactPersonID';
LABEL ON COLUMN Purchasing.Suppliers_Archive.DeliveryMethodID IS 'DeliveryMethodID';
LABEL ON COLUMN Purchasing.Suppliers_Archive.DeliveryCityID IS 'DeliveryCityID';
LABEL ON COLUMN Purchasing.Suppliers_Archive.PostalCityID IS 'PostalCityID';
LABEL ON COLUMN Purchasing.Suppliers_Archive.SupplierReference IS 'SupplierReference';
LABEL ON COLUMN Purchasing.Suppliers_Archive.BankAccountName IS 'BankAccountName';
LABEL ON COLUMN Purchasing.Suppliers_Archive.BankAccountBranch IS 'BankAccountBranch';
LABEL ON COLUMN Purchasing.Suppliers_Archive.BankAccountCode IS 'BankAccountCode';
LABEL ON COLUMN Purchasing.Suppliers_Archive.BankAccountNumber IS 'BankAccountNumber';
LABEL ON COLUMN Purchasing.Suppliers_Archive.BankInternationalCode IS 'BankInternationalCode';
LABEL ON COLUMN Purchasing.Suppliers_Archive.PaymentDays IS 'PaymentDays';
LABEL ON COLUMN Purchasing.Suppliers_Archive.InternalComments IS 'InternalComments';
LABEL ON COLUMN Purchasing.Suppliers_Archive.PhoneNumber IS 'PhoneNumber';
LABEL ON COLUMN Purchasing.Suppliers_Archive.FaxNumber IS 'FaxNumber';
LABEL ON COLUMN Purchasing.Suppliers_Archive.WebsiteURL IS 'WebsiteURL';
LABEL ON COLUMN Purchasing.Suppliers_Archive.DeliveryAddressLine1 IS 'DeliveryAddressLine1';
LABEL ON COLUMN Purchasing.Suppliers_Archive.DeliveryAddressLine2 IS 'DeliveryAddressLine2';
LABEL ON COLUMN Purchasing.Suppliers_Archive.DeliveryPostalCode IS 'DeliveryPostalCode';
LABEL ON COLUMN Purchasing.Suppliers_Archive.DeliveryLocation IS 'DeliveryLocation';
LABEL ON COLUMN Purchasing.Suppliers_Archive.PostalAddressLine1 IS 'PostalAddressLine1';
LABEL ON COLUMN Purchasing.Suppliers_Archive.PostalAddressLine2 IS 'PostalAddressLine2';
LABEL ON COLUMN Purchasing.Suppliers_Archive.PostalPostalCode IS 'PostalPostalCode';
LABEL ON COLUMN Purchasing.Suppliers_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Purchasing.Suppliers_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Purchasing.Suppliers_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Purchasing.Suppliers_Archive IS 'Suppliers_Archive';

-- ========================================
-- Table: Purchasing.Suppliers
-- System: PURCHASING/PUSUPLS
-- ========================================
CREATE TABLE Purchasing.Suppliers
    FOR SYSTEM NAME PUSUPLS (
    SupplierID FOR COLUMN SUPPLIERID
        INTEGER NOT NULL,
    SupplierName FOR COLUMN SUPLNAM
        VARCHAR(100) NOT NULL,
    SupplierCategoryID FOR COLUMN SUPLCATID
        INTEGER NOT NULL,
    PrimaryContactPersonID FOR COLUMN PRMCNTCTPR
        INTEGER NOT NULL,
    AlternateContactPersonID FOR COLUMN ALTCNTCTPR
        INTEGER NOT NULL,
    DeliveryMethodID FOR COLUMN DELVMTHDID
        INTEGER ,
    DeliveryCityID FOR COLUMN DELVCITYID
        INTEGER NOT NULL,
    PostalCityID FOR COLUMN POSTCITYID
        INTEGER NOT NULL,
    SupplierReference FOR COLUMN SUPLREF
        VARCHAR(20) ,
    BankAccountName FOR COLUMN BNKACCTNAM
        VARCHAR(50) ,
    BankAccountBranch FOR COLUMN BNKCCTBRNC
        VARCHAR(50) ,
    BankAccountCode FOR COLUMN BANKACCTCD
        VARCHAR(20) ,
    BankAccountNumber FOR COLUMN BNKACCTNBR
        VARCHAR(20) ,
    BankInternationalCode FOR COLUMN BANKINTLCD
        VARCHAR(20) ,
    PaymentDays FOR COLUMN PMTDAYS
        INTEGER NOT NULL,
    InternalComments FOR COLUMN INTCMT
        CLOB(2G) ,
    PhoneNumber FOR COLUMN PHONENBR
        VARCHAR(20) NOT NULL,
    FaxNumber FOR COLUMN FAXNUMBER
        VARCHAR(20) NOT NULL,
    WebsiteURL FOR COLUMN WEBSITEURL
        VARCHAR(256) NOT NULL,
    DeliveryAddressLine1 FOR COLUMN DLVDDRLN1
        VARCHAR(60) NOT NULL,
    DeliveryAddressLine2 FOR COLUMN DLVDDRLN2
        VARCHAR(60) ,
    DeliveryPostalCode FOR COLUMN DELVPOSTCD
        VARCHAR(10) NOT NULL,
    DeliveryLocation FOR COLUMN DELVLOC
        CLOB(2G) ,
    PostalAddressLine1 FOR COLUMN PSTDDRLN1
        VARCHAR(60) NOT NULL,
    PostalAddressLine2 FOR COLUMN PSTDDRLN2
        VARCHAR(60) ,
    PostalPostalCode FOR COLUMN POSTPOSTCD
        VARCHAR(10) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Purchasing_Suppliers PRIMARY KEY (SupplierID)
);

-- Field labels (system names)
LABEL ON COLUMN Purchasing.Suppliers.SupplierID IS 'SupplierID';
LABEL ON COLUMN Purchasing.Suppliers.SupplierName IS 'SupplierName';
LABEL ON COLUMN Purchasing.Suppliers.SupplierCategoryID IS 'SupplierCategoryID';
LABEL ON COLUMN Purchasing.Suppliers.PrimaryContactPersonID IS 'PrimaryContactPersonID';
LABEL ON COLUMN Purchasing.Suppliers.AlternateContactPersonID IS 'AlternateContactPersonID';
LABEL ON COLUMN Purchasing.Suppliers.DeliveryMethodID IS 'DeliveryMethodID';
LABEL ON COLUMN Purchasing.Suppliers.DeliveryCityID IS 'DeliveryCityID';
LABEL ON COLUMN Purchasing.Suppliers.PostalCityID IS 'PostalCityID';
LABEL ON COLUMN Purchasing.Suppliers.SupplierReference IS 'SupplierReference';
LABEL ON COLUMN Purchasing.Suppliers.BankAccountName IS 'BankAccountName';
LABEL ON COLUMN Purchasing.Suppliers.BankAccountBranch IS 'BankAccountBranch';
LABEL ON COLUMN Purchasing.Suppliers.BankAccountCode IS 'BankAccountCode';
LABEL ON COLUMN Purchasing.Suppliers.BankAccountNumber IS 'BankAccountNumber';
LABEL ON COLUMN Purchasing.Suppliers.BankInternationalCode IS 'BankInternationalCode';
LABEL ON COLUMN Purchasing.Suppliers.PaymentDays IS 'PaymentDays';
LABEL ON COLUMN Purchasing.Suppliers.InternalComments IS 'InternalComments';
LABEL ON COLUMN Purchasing.Suppliers.PhoneNumber IS 'PhoneNumber';
LABEL ON COLUMN Purchasing.Suppliers.FaxNumber IS 'FaxNumber';
LABEL ON COLUMN Purchasing.Suppliers.WebsiteURL IS 'WebsiteURL';
LABEL ON COLUMN Purchasing.Suppliers.DeliveryAddressLine1 IS 'DeliveryAddressLine1';
LABEL ON COLUMN Purchasing.Suppliers.DeliveryAddressLine2 IS 'DeliveryAddressLine2';
LABEL ON COLUMN Purchasing.Suppliers.DeliveryPostalCode IS 'DeliveryPostalCode';
LABEL ON COLUMN Purchasing.Suppliers.DeliveryLocation IS 'DeliveryLocation';
LABEL ON COLUMN Purchasing.Suppliers.PostalAddressLine1 IS 'PostalAddressLine1';
LABEL ON COLUMN Purchasing.Suppliers.PostalAddressLine2 IS 'PostalAddressLine2';
LABEL ON COLUMN Purchasing.Suppliers.PostalPostalCode IS 'PostalPostalCode';
LABEL ON COLUMN Purchasing.Suppliers.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Purchasing.Suppliers IS 'Suppliers';

ALTER TABLE Purchasing.Suppliers ADD CONSTRAINT UQ_Purchasing_Suppliers_SupplierName UNIQUE (SupplierName);

-- ========================================
-- Table: Sales.Customers_Archive
-- System: SALES/SLCSTS_RCH
-- ========================================
CREATE TABLE Sales.Customers_Archive
    FOR SYSTEM NAME SLCSTS_RCH (
    CustomerID FOR COLUMN CUSTOMERID
        INTEGER NOT NULL,
    CustomerName FOR COLUMN CUSTNAM
        VARCHAR(100) NOT NULL,
    BillToCustomerID FOR COLUMN BLLTCSTD
        INTEGER NOT NULL,
    CustomerCategoryID FOR COLUMN CUSTCATID
        INTEGER NOT NULL,
    BuyingGroupID FOR COLUMN BUYGRPID
        INTEGER ,
    PrimaryContactPersonID FOR COLUMN PRMCNTCTPR
        INTEGER NOT NULL,
    AlternateContactPersonID FOR COLUMN ALTCNTCTPR
        INTEGER ,
    DeliveryMethodID FOR COLUMN DELVMTHDID
        INTEGER NOT NULL,
    DeliveryCityID FOR COLUMN DELVCITYID
        INTEGER NOT NULL,
    PostalCityID FOR COLUMN POSTCITYID
        INTEGER NOT NULL,
    CreditLimit FOR COLUMN CRDTLIMIT
        DECIMAL(18, 2) ,
    AccountOpenedDate FOR COLUMN ACCTOPNDT
        DATE NOT NULL,
    StandardDiscountPercentage FOR COLUMN STDDSCPRCN
        DECIMAL(18, 3) NOT NULL,
    IsStatementSent FOR COLUMN ISSTMNTSNT
        SMALLINT NOT NULL,
    IsOnCreditHold FOR COLUMN ISNCRDTHLD
        SMALLINT NOT NULL,
    PaymentDays FOR COLUMN PMTDAYS
        INTEGER NOT NULL,
    PhoneNumber FOR COLUMN PHONENBR
        VARCHAR(20) NOT NULL,
    FaxNumber FOR COLUMN FAXNUMBER
        VARCHAR(20) NOT NULL,
    DeliveryRun FOR COLUMN DELVRUN
        VARCHAR(5) ,
    RunPosition FOR COLUMN RUNPOS
        VARCHAR(5) ,
    WebsiteURL FOR COLUMN WEBSITEURL
        VARCHAR(256) NOT NULL,
    DeliveryAddressLine1 FOR COLUMN DLVDDRLN1
        VARCHAR(60) NOT NULL,
    DeliveryAddressLine2 FOR COLUMN DLVDDRLN2
        VARCHAR(60) ,
    DeliveryPostalCode FOR COLUMN DELVPOSTCD
        VARCHAR(10) NOT NULL,
    DeliveryLocation FOR COLUMN DELVLOC
        CLOB(2G) ,
    PostalAddressLine1 FOR COLUMN PSTDDRLN1
        VARCHAR(60) NOT NULL,
    PostalAddressLine2 FOR COLUMN PSTDDRLN2
        VARCHAR(60) ,
    PostalPostalCode FOR COLUMN POSTPOSTCD
        VARCHAR(10) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Sales.Customers_Archive.CustomerID IS 'CustomerID';
LABEL ON COLUMN Sales.Customers_Archive.CustomerName IS 'CustomerName';
LABEL ON COLUMN Sales.Customers_Archive.BillToCustomerID IS 'BillToCustomerID';
LABEL ON COLUMN Sales.Customers_Archive.CustomerCategoryID IS 'CustomerCategoryID';
LABEL ON COLUMN Sales.Customers_Archive.BuyingGroupID IS 'BuyingGroupID';
LABEL ON COLUMN Sales.Customers_Archive.PrimaryContactPersonID IS 'PrimaryContactPersonID';
LABEL ON COLUMN Sales.Customers_Archive.AlternateContactPersonID IS 'AlternateContactPersonID';
LABEL ON COLUMN Sales.Customers_Archive.DeliveryMethodID IS 'DeliveryMethodID';
LABEL ON COLUMN Sales.Customers_Archive.DeliveryCityID IS 'DeliveryCityID';
LABEL ON COLUMN Sales.Customers_Archive.PostalCityID IS 'PostalCityID';
LABEL ON COLUMN Sales.Customers_Archive.CreditLimit IS 'CreditLimit';
LABEL ON COLUMN Sales.Customers_Archive.AccountOpenedDate IS 'AccountOpenedDate';
LABEL ON COLUMN Sales.Customers_Archive.StandardDiscountPercentage IS 'StandardDiscountPercentage';
LABEL ON COLUMN Sales.Customers_Archive.IsStatementSent IS 'IsStatementSent';
LABEL ON COLUMN Sales.Customers_Archive.IsOnCreditHold IS 'IsOnCreditHold';
LABEL ON COLUMN Sales.Customers_Archive.PaymentDays IS 'PaymentDays';
LABEL ON COLUMN Sales.Customers_Archive.PhoneNumber IS 'PhoneNumber';
LABEL ON COLUMN Sales.Customers_Archive.FaxNumber IS 'FaxNumber';
LABEL ON COLUMN Sales.Customers_Archive.DeliveryRun IS 'DeliveryRun';
LABEL ON COLUMN Sales.Customers_Archive.RunPosition IS 'RunPosition';
LABEL ON COLUMN Sales.Customers_Archive.WebsiteURL IS 'WebsiteURL';
LABEL ON COLUMN Sales.Customers_Archive.DeliveryAddressLine1 IS 'DeliveryAddressLine1';
LABEL ON COLUMN Sales.Customers_Archive.DeliveryAddressLine2 IS 'DeliveryAddressLine2';
LABEL ON COLUMN Sales.Customers_Archive.DeliveryPostalCode IS 'DeliveryPostalCode';
LABEL ON COLUMN Sales.Customers_Archive.DeliveryLocation IS 'DeliveryLocation';
LABEL ON COLUMN Sales.Customers_Archive.PostalAddressLine1 IS 'PostalAddressLine1';
LABEL ON COLUMN Sales.Customers_Archive.PostalAddressLine2 IS 'PostalAddressLine2';
LABEL ON COLUMN Sales.Customers_Archive.PostalPostalCode IS 'PostalPostalCode';
LABEL ON COLUMN Sales.Customers_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Sales.Customers_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Sales.Customers_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Sales.Customers_Archive IS 'Customers_Archive';

-- ========================================
-- Table: Sales.Customers
-- System: SALES/SLCUSTS
-- ========================================
CREATE TABLE Sales.Customers
    FOR SYSTEM NAME SLCUSTS (
    CustomerID FOR COLUMN CUSTOMERID
        INTEGER NOT NULL,
    CustomerName FOR COLUMN CUSTNAM
        VARCHAR(100) NOT NULL,
    BillToCustomerID FOR COLUMN BLLTCSTD
        INTEGER NOT NULL,
    CustomerCategoryID FOR COLUMN CUSTCATID
        INTEGER NOT NULL,
    BuyingGroupID FOR COLUMN BUYGRPID
        INTEGER ,
    PrimaryContactPersonID FOR COLUMN PRMCNTCTPR
        INTEGER NOT NULL,
    AlternateContactPersonID FOR COLUMN ALTCNTCTPR
        INTEGER ,
    DeliveryMethodID FOR COLUMN DELVMTHDID
        INTEGER NOT NULL,
    DeliveryCityID FOR COLUMN DELVCITYID
        INTEGER NOT NULL,
    PostalCityID FOR COLUMN POSTCITYID
        INTEGER NOT NULL,
    CreditLimit FOR COLUMN CRDTLIMIT
        DECIMAL(18, 2) ,
    AccountOpenedDate FOR COLUMN ACCTOPNDT
        DATE NOT NULL,
    StandardDiscountPercentage FOR COLUMN STDDSCPRCN
        DECIMAL(18, 3) NOT NULL,
    IsStatementSent FOR COLUMN ISSTMNTSNT
        SMALLINT NOT NULL,
    IsOnCreditHold FOR COLUMN ISNCRDTHLD
        SMALLINT NOT NULL,
    PaymentDays FOR COLUMN PMTDAYS
        INTEGER NOT NULL,
    PhoneNumber FOR COLUMN PHONENBR
        VARCHAR(20) NOT NULL,
    FaxNumber FOR COLUMN FAXNUMBER
        VARCHAR(20) NOT NULL,
    DeliveryRun FOR COLUMN DELVRUN
        VARCHAR(5) ,
    RunPosition FOR COLUMN RUNPOS
        VARCHAR(5) ,
    WebsiteURL FOR COLUMN WEBSITEURL
        VARCHAR(256) NOT NULL,
    DeliveryAddressLine1 FOR COLUMN DLVDDRLN1
        VARCHAR(60) NOT NULL,
    DeliveryAddressLine2 FOR COLUMN DLVDDRLN2
        VARCHAR(60) ,
    DeliveryPostalCode FOR COLUMN DELVPOSTCD
        VARCHAR(10) NOT NULL,
    DeliveryLocation FOR COLUMN DELVLOC
        CLOB(2G) ,
    PostalAddressLine1 FOR COLUMN PSTDDRLN1
        VARCHAR(60) NOT NULL,
    PostalAddressLine2 FOR COLUMN PSTDDRLN2
        VARCHAR(60) ,
    PostalPostalCode FOR COLUMN POSTPOSTCD
        VARCHAR(10) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Sales_Customers PRIMARY KEY (CustomerID)
);

-- Field labels (system names)
LABEL ON COLUMN Sales.Customers.CustomerID IS 'CustomerID';
LABEL ON COLUMN Sales.Customers.CustomerName IS 'CustomerName';
LABEL ON COLUMN Sales.Customers.BillToCustomerID IS 'BillToCustomerID';
LABEL ON COLUMN Sales.Customers.CustomerCategoryID IS 'CustomerCategoryID';
LABEL ON COLUMN Sales.Customers.BuyingGroupID IS 'BuyingGroupID';
LABEL ON COLUMN Sales.Customers.PrimaryContactPersonID IS 'PrimaryContactPersonID';
LABEL ON COLUMN Sales.Customers.AlternateContactPersonID IS 'AlternateContactPersonID';
LABEL ON COLUMN Sales.Customers.DeliveryMethodID IS 'DeliveryMethodID';
LABEL ON COLUMN Sales.Customers.DeliveryCityID IS 'DeliveryCityID';
LABEL ON COLUMN Sales.Customers.PostalCityID IS 'PostalCityID';
LABEL ON COLUMN Sales.Customers.CreditLimit IS 'CreditLimit';
LABEL ON COLUMN Sales.Customers.AccountOpenedDate IS 'AccountOpenedDate';
LABEL ON COLUMN Sales.Customers.StandardDiscountPercentage IS 'StandardDiscountPercentage';
LABEL ON COLUMN Sales.Customers.IsStatementSent IS 'IsStatementSent';
LABEL ON COLUMN Sales.Customers.IsOnCreditHold IS 'IsOnCreditHold';
LABEL ON COLUMN Sales.Customers.PaymentDays IS 'PaymentDays';
LABEL ON COLUMN Sales.Customers.PhoneNumber IS 'PhoneNumber';
LABEL ON COLUMN Sales.Customers.FaxNumber IS 'FaxNumber';
LABEL ON COLUMN Sales.Customers.DeliveryRun IS 'DeliveryRun';
LABEL ON COLUMN Sales.Customers.RunPosition IS 'RunPosition';
LABEL ON COLUMN Sales.Customers.WebsiteURL IS 'WebsiteURL';
LABEL ON COLUMN Sales.Customers.DeliveryAddressLine1 IS 'DeliveryAddressLine1';
LABEL ON COLUMN Sales.Customers.DeliveryAddressLine2 IS 'DeliveryAddressLine2';
LABEL ON COLUMN Sales.Customers.DeliveryPostalCode IS 'DeliveryPostalCode';
LABEL ON COLUMN Sales.Customers.DeliveryLocation IS 'DeliveryLocation';
LABEL ON COLUMN Sales.Customers.PostalAddressLine1 IS 'PostalAddressLine1';
LABEL ON COLUMN Sales.Customers.PostalAddressLine2 IS 'PostalAddressLine2';
LABEL ON COLUMN Sales.Customers.PostalPostalCode IS 'PostalPostalCode';
LABEL ON COLUMN Sales.Customers.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Sales.Customers IS 'Customers';

ALTER TABLE Sales.Customers ADD CONSTRAINT UQ_Sales_Customers_CustomerName UNIQUE (CustomerName);

-- ========================================
-- Table: Warehouse.ColdRoomTemperatures_Archive
-- System: WAREHOUSE/WHCLDRMTMP
-- ========================================
CREATE TABLE Warehouse.ColdRoomTemperatures_Archive
    FOR SYSTEM NAME WHCLDRMTMP (
    ColdRoomTemperatureID FOR COLUMN CLDRMTMPD
        BIGINT NOT NULL,
    ColdRoomSensorNumber FOR COLUMN CLDRMSNSNB
        INTEGER NOT NULL,
    RecordedWhen FOR COLUMN RCDWHEN
        TIMESTAMP NOT NULL,
    Temperature FOR COLUMN TEMP
        DECIMAL(10, 2) NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.ColdRoomTemperatures_Archive.ColdRoomTemperatureID IS 'ColdRoomTemperatureID';
LABEL ON COLUMN Warehouse.ColdRoomTemperatures_Archive.ColdRoomSensorNumber IS 'ColdRoomSensorNumber';
LABEL ON COLUMN Warehouse.ColdRoomTemperatures_Archive.RecordedWhen IS 'RecordedWhen';
LABEL ON COLUMN Warehouse.ColdRoomTemperatures_Archive.Temperature IS 'Temperature';
LABEL ON COLUMN Warehouse.ColdRoomTemperatures_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Warehouse.ColdRoomTemperatures_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Warehouse.ColdRoomTemperatures_Archive IS 'ColdRoomTemperatures_Archive';

-- ========================================
-- Table: Warehouse.ColdRoomTemperatures
-- System: WAREHOUSE/WHCLDRMTMP
-- ========================================
CREATE TABLE Warehouse.ColdRoomTemperatures
    FOR SYSTEM NAME WHCLDRMTMP (
    ColdRoomTemperatureID FOR COLUMN CLDRMTMPD
        BIGINT NOT NULL,
    ColdRoomSensorNumber FOR COLUMN CLDRMSNSNB
        INTEGER NOT NULL,
    RecordedWhen FOR COLUMN RCDWHEN
        TIMESTAMP NOT NULL,
    Temperature FOR COLUMN TEMP
        DECIMAL(10, 2) NOT NULL,
    ,CONSTRAINT PK_Warehouse_ColdRoomTemperatures PRIMARY KEY (ColdRoomTemperatureID)
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.ColdRoomTemperatures.ColdRoomTemperatureID IS 'ColdRoomTemperatureID';
LABEL ON COLUMN Warehouse.ColdRoomTemperatures.ColdRoomSensorNumber IS 'ColdRoomSensorNumber';
LABEL ON COLUMN Warehouse.ColdRoomTemperatures.RecordedWhen IS 'RecordedWhen';
LABEL ON COLUMN Warehouse.ColdRoomTemperatures.Temperature IS 'Temperature';

LABEL ON TABLE Warehouse.ColdRoomTemperatures IS 'ColdRoomTemperatures';

CREATE INDEX IX_Warehouse_ColdRoomTemperatures_ColdRoomSensorNumber ON Warehouse.ColdRoomTemperatures (ColdRoomSensorNumber);

-- Sequence for auto-increment column ColdRoomTemperatureID
CREATE SEQUENCE Warehouse.ColdRoomTemperatures_ColdRoomTemperatureID_SEQ
    FOR SYSTEM NAME CLDRMTMPS_
    START WITH 1 INCREMENT BY 1;
ALTER TABLE Warehouse.ColdRoomTemperatures ALTER COLUMN ColdRoomTemperatureID
    SET DEFAULT NEXT VALUE FOR Warehouse.ColdRoomTemperatures_ColdRoomTemperatureID_SEQ;

-- ========================================
-- Table: Application.People_Archive
-- System: APPLICATION/APPPL_RCHV
-- ========================================
CREATE TABLE Application.People_Archive
    FOR SYSTEM NAME APPPL_RCHV (
    PersonID FOR COLUMN PERSONID
        INTEGER NOT NULL,
    FullName FOR COLUMN FULLNAME
        VARCHAR(50) NOT NULL,
    PreferredName FOR COLUMN PREFNAM
        VARCHAR(50) NOT NULL,
    SearchName FOR COLUMN SEARCHNAME
        VARCHAR(101) NOT NULL,
    IsPermittedToLogon FOR COLUMN ISPRMTTLGN
        SMALLINT NOT NULL,
    LogonName FOR COLUMN LOGONNAME
        VARCHAR(50) ,
    IsExternalLogonProvider FOR COLUMN ISXTLGNPRV
        SMALLINT NOT NULL,
    HashedPassword FOR COLUMN HASHPWD
        BLOB(2G) ,
    IsSystemUser FOR COLUMN ISSYSUSER
        SMALLINT NOT NULL,
    IsEmployee FOR COLUMN ISEMPLOYEE
        SMALLINT NOT NULL,
    IsSalesperson FOR COLUMN ISSLSPRSN
        SMALLINT NOT NULL,
    UserPreferences FOR COLUMN USRPREF
        CLOB(2G) ,
    PhoneNumber FOR COLUMN PHONENBR
        VARCHAR(20) ,
    FaxNumber FOR COLUMN FAXNUMBER
        VARCHAR(20) ,
    EmailAddress FOR COLUMN EMAILADDR
        VARCHAR(256) ,
    Photo FOR COLUMN PHOTO
        BLOB(2G) ,
    CustomFields FOR COLUMN CUSTFIELDS
        CLOB(2G) ,
    OtherLanguages FOR COLUMN OTHLANG
        CLOB(2G) ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Application.People_Archive.PersonID IS 'PersonID';
LABEL ON COLUMN Application.People_Archive.FullName IS 'FullName';
LABEL ON COLUMN Application.People_Archive.PreferredName IS 'PreferredName';
LABEL ON COLUMN Application.People_Archive.SearchName IS 'SearchName';
LABEL ON COLUMN Application.People_Archive.IsPermittedToLogon IS 'IsPermittedToLogon';
LABEL ON COLUMN Application.People_Archive.LogonName IS 'LogonName';
LABEL ON COLUMN Application.People_Archive.IsExternalLogonProvider IS 'IsExternalLogonProvider';
LABEL ON COLUMN Application.People_Archive.HashedPassword IS 'HashedPassword';
LABEL ON COLUMN Application.People_Archive.IsSystemUser IS 'IsSystemUser';
LABEL ON COLUMN Application.People_Archive.IsEmployee IS 'IsEmployee';
LABEL ON COLUMN Application.People_Archive.IsSalesperson IS 'IsSalesperson';
LABEL ON COLUMN Application.People_Archive.UserPreferences IS 'UserPreferences';
LABEL ON COLUMN Application.People_Archive.PhoneNumber IS 'PhoneNumber';
LABEL ON COLUMN Application.People_Archive.FaxNumber IS 'FaxNumber';
LABEL ON COLUMN Application.People_Archive.EmailAddress IS 'EmailAddress';
LABEL ON COLUMN Application.People_Archive.Photo IS 'Photo';
LABEL ON COLUMN Application.People_Archive.CustomFields IS 'CustomFields';
LABEL ON COLUMN Application.People_Archive.OtherLanguages IS 'OtherLanguages';
LABEL ON COLUMN Application.People_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Application.People_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Application.People_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Application.People_Archive IS 'People_Archive';

-- ========================================
-- Table: Application.People
-- System: APPLICATION/APPEOPLE
-- ========================================
CREATE TABLE Application.People
    FOR SYSTEM NAME APPEOPLE (
    PersonID FOR COLUMN PERSONID
        INTEGER NOT NULL,
    FullName FOR COLUMN FULLNAME
        VARCHAR(50) NOT NULL,
    PreferredName FOR COLUMN PREFNAM
        VARCHAR(50) NOT NULL,
    IsPermittedToLogon FOR COLUMN ISPRMTTLGN
        SMALLINT NOT NULL,
    LogonName FOR COLUMN LOGONNAME
        VARCHAR(50) ,
    IsExternalLogonProvider FOR COLUMN ISXTLGNPRV
        SMALLINT NOT NULL,
    HashedPassword FOR COLUMN HASHPWD
        BLOB(2G) ,
    IsSystemUser FOR COLUMN ISSYSUSER
        SMALLINT NOT NULL,
    IsEmployee FOR COLUMN ISEMPLOYEE
        SMALLINT NOT NULL,
    IsSalesperson FOR COLUMN ISSLSPRSN
        SMALLINT NOT NULL,
    UserPreferences FOR COLUMN USRPREF
        CLOB(2G) ,
    PhoneNumber FOR COLUMN PHONENBR
        VARCHAR(20) ,
    FaxNumber FOR COLUMN FAXNUMBER
        VARCHAR(20) ,
    EmailAddress FOR COLUMN EMAILADDR
        VARCHAR(256) ,
    Photo FOR COLUMN PHOTO
        BLOB(2G) ,
    CustomFields FOR COLUMN CUSTFIELDS
        CLOB(2G) ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_People PRIMARY KEY (PersonID)
);

-- Field labels (system names)
LABEL ON COLUMN Application.People.PersonID IS 'PersonID';
LABEL ON COLUMN Application.People.FullName IS 'FullName';
LABEL ON COLUMN Application.People.PreferredName IS 'PreferredName';
LABEL ON COLUMN Application.People.IsPermittedToLogon IS 'IsPermittedToLogon';
LABEL ON COLUMN Application.People.LogonName IS 'LogonName';
LABEL ON COLUMN Application.People.IsExternalLogonProvider IS 'IsExternalLogonProvider';
LABEL ON COLUMN Application.People.HashedPassword IS 'HashedPassword';
LABEL ON COLUMN Application.People.IsSystemUser IS 'IsSystemUser';
LABEL ON COLUMN Application.People.IsEmployee IS 'IsEmployee';
LABEL ON COLUMN Application.People.IsSalesperson IS 'IsSalesperson';
LABEL ON COLUMN Application.People.UserPreferences IS 'UserPreferences';
LABEL ON COLUMN Application.People.PhoneNumber IS 'PhoneNumber';
LABEL ON COLUMN Application.People.FaxNumber IS 'FaxNumber';
LABEL ON COLUMN Application.People.EmailAddress IS 'EmailAddress';
LABEL ON COLUMN Application.People.Photo IS 'Photo';
LABEL ON COLUMN Application.People.CustomFields IS 'CustomFields';
LABEL ON COLUMN Application.People.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Application.People IS 'People';

-- ========================================
-- Table: Warehouse.StockItems_Archive
-- System: WAREHOUSE/WHSTKTMS_R
-- ========================================
CREATE TABLE Warehouse.StockItems_Archive
    FOR SYSTEM NAME WHSTKTMS_R (
    StockItemID FOR COLUMN STKITEMID
        INTEGER NOT NULL,
    StockItemName FOR COLUMN STKITEMNAM
        VARCHAR(100) NOT NULL,
    SupplierID FOR COLUMN SUPPLIERID
        INTEGER NOT NULL,
    ColorID FOR COLUMN COLORID
        INTEGER ,
    UnitPackageID FOR COLUMN UNITPKGID
        INTEGER NOT NULL,
    OuterPackageID FOR COLUMN OUTERPKGID
        INTEGER NOT NULL,
    Brand FOR COLUMN BRAND
        VARCHAR(50) ,
    Size FOR COLUMN SIZE
        VARCHAR(20) ,
    LeadTimeDays FOR COLUMN LEADTMDAYS
        INTEGER NOT NULL,
    QuantityPerOuter FOR COLUMN QTYPEROUT
        INTEGER NOT NULL,
    IsChillerStock FOR COLUMN ISCHLRSTK
        SMALLINT NOT NULL,
    Barcode FOR COLUMN BARCODE
        VARCHAR(50) ,
    TaxRate FOR COLUMN TAXRATE
        DECIMAL(18, 3) NOT NULL,
    UnitPrice FOR COLUMN UNITPRICE
        DECIMAL(18, 2) NOT NULL,
    RecommendedRetailPrice FOR COLUMN RCMDRTLPRC
        DECIMAL(18, 2) ,
    TypicalWeightPerUnit FOR COLUMN TYPWGTPRUN
        DECIMAL(18, 3) NOT NULL,
    MarketingComments FOR COLUMN MKTCMT
        CLOB(2G) ,
    InternalComments FOR COLUMN INTCMT
        CLOB(2G) ,
    Photo FOR COLUMN PHOTO
        BLOB(2G) ,
    CustomFields FOR COLUMN CUSTFIELDS
        CLOB(2G) ,
    Tags FOR COLUMN TAGS
        CLOB(2G) ,
    SearchDetails FOR COLUMN SEARCHDTL
        CLOB(2G) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.StockItems_Archive.StockItemID IS 'StockItemID';
LABEL ON COLUMN Warehouse.StockItems_Archive.StockItemName IS 'StockItemName';
LABEL ON COLUMN Warehouse.StockItems_Archive.SupplierID IS 'SupplierID';
LABEL ON COLUMN Warehouse.StockItems_Archive.ColorID IS 'ColorID';
LABEL ON COLUMN Warehouse.StockItems_Archive.UnitPackageID IS 'UnitPackageID';
LABEL ON COLUMN Warehouse.StockItems_Archive.OuterPackageID IS 'OuterPackageID';
LABEL ON COLUMN Warehouse.StockItems_Archive.Brand IS 'Brand';
LABEL ON COLUMN Warehouse.StockItems_Archive.Size IS 'Size';
LABEL ON COLUMN Warehouse.StockItems_Archive.LeadTimeDays IS 'LeadTimeDays';
LABEL ON COLUMN Warehouse.StockItems_Archive.QuantityPerOuter IS 'QuantityPerOuter';
LABEL ON COLUMN Warehouse.StockItems_Archive.IsChillerStock IS 'IsChillerStock';
LABEL ON COLUMN Warehouse.StockItems_Archive.Barcode IS 'Barcode';
LABEL ON COLUMN Warehouse.StockItems_Archive.TaxRate IS 'TaxRate';
LABEL ON COLUMN Warehouse.StockItems_Archive.UnitPrice IS 'UnitPrice';
LABEL ON COLUMN Warehouse.StockItems_Archive.RecommendedRetailPrice IS 'RecommendedRetailPrice';
LABEL ON COLUMN Warehouse.StockItems_Archive.TypicalWeightPerUnit IS 'TypicalWeightPerUnit';
LABEL ON COLUMN Warehouse.StockItems_Archive.MarketingComments IS 'MarketingComments';
LABEL ON COLUMN Warehouse.StockItems_Archive.InternalComments IS 'InternalComments';
LABEL ON COLUMN Warehouse.StockItems_Archive.Photo IS 'Photo';
LABEL ON COLUMN Warehouse.StockItems_Archive.CustomFields IS 'CustomFields';
LABEL ON COLUMN Warehouse.StockItems_Archive.Tags IS 'Tags';
LABEL ON COLUMN Warehouse.StockItems_Archive.SearchDetails IS 'SearchDetails';
LABEL ON COLUMN Warehouse.StockItems_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Warehouse.StockItems_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Warehouse.StockItems_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Warehouse.StockItems_Archive IS 'StockItems_Archive';

-- ========================================
-- Table: Warehouse.StockItems
-- System: WAREHOUSE/WHSTKITEMS
-- ========================================
CREATE TABLE Warehouse.StockItems
    FOR SYSTEM NAME WHSTKITEMS (
    StockItemID FOR COLUMN STKITEMID
        INTEGER NOT NULL,
    StockItemName FOR COLUMN STKITEMNAM
        VARCHAR(100) NOT NULL,
    SupplierID FOR COLUMN SUPPLIERID
        INTEGER NOT NULL,
    ColorID FOR COLUMN COLORID
        INTEGER ,
    UnitPackageID FOR COLUMN UNITPKGID
        INTEGER NOT NULL,
    OuterPackageID FOR COLUMN OUTERPKGID
        INTEGER NOT NULL,
    Brand FOR COLUMN BRAND
        VARCHAR(50) ,
    Size FOR COLUMN SIZE
        VARCHAR(20) ,
    LeadTimeDays FOR COLUMN LEADTMDAYS
        INTEGER NOT NULL,
    QuantityPerOuter FOR COLUMN QTYPEROUT
        INTEGER NOT NULL,
    IsChillerStock FOR COLUMN ISCHLRSTK
        SMALLINT NOT NULL,
    Barcode FOR COLUMN BARCODE
        VARCHAR(50) ,
    TaxRate FOR COLUMN TAXRATE
        DECIMAL(18, 3) NOT NULL,
    UnitPrice FOR COLUMN UNITPRICE
        DECIMAL(18, 2) NOT NULL,
    RecommendedRetailPrice FOR COLUMN RCMDRTLPRC
        DECIMAL(18, 2) ,
    TypicalWeightPerUnit FOR COLUMN TYPWGTPRUN
        DECIMAL(18, 3) NOT NULL,
    MarketingComments FOR COLUMN MKTCMT
        CLOB(2G) ,
    InternalComments FOR COLUMN INTCMT
        CLOB(2G) ,
    Photo FOR COLUMN PHOTO
        BLOB(2G) ,
    CustomFields FOR COLUMN CUSTFIELDS
        CLOB(2G) ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Warehouse_StockItems PRIMARY KEY (StockItemID)
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.StockItems.StockItemID IS 'StockItemID';
LABEL ON COLUMN Warehouse.StockItems.StockItemName IS 'StockItemName';
LABEL ON COLUMN Warehouse.StockItems.SupplierID IS 'SupplierID';
LABEL ON COLUMN Warehouse.StockItems.ColorID IS 'ColorID';
LABEL ON COLUMN Warehouse.StockItems.UnitPackageID IS 'UnitPackageID';
LABEL ON COLUMN Warehouse.StockItems.OuterPackageID IS 'OuterPackageID';
LABEL ON COLUMN Warehouse.StockItems.Brand IS 'Brand';
LABEL ON COLUMN Warehouse.StockItems.Size IS 'Size';
LABEL ON COLUMN Warehouse.StockItems.LeadTimeDays IS 'LeadTimeDays';
LABEL ON COLUMN Warehouse.StockItems.QuantityPerOuter IS 'QuantityPerOuter';
LABEL ON COLUMN Warehouse.StockItems.IsChillerStock IS 'IsChillerStock';
LABEL ON COLUMN Warehouse.StockItems.Barcode IS 'Barcode';
LABEL ON COLUMN Warehouse.StockItems.TaxRate IS 'TaxRate';
LABEL ON COLUMN Warehouse.StockItems.UnitPrice IS 'UnitPrice';
LABEL ON COLUMN Warehouse.StockItems.RecommendedRetailPrice IS 'RecommendedRetailPrice';
LABEL ON COLUMN Warehouse.StockItems.TypicalWeightPerUnit IS 'TypicalWeightPerUnit';
LABEL ON COLUMN Warehouse.StockItems.MarketingComments IS 'MarketingComments';
LABEL ON COLUMN Warehouse.StockItems.InternalComments IS 'InternalComments';
LABEL ON COLUMN Warehouse.StockItems.Photo IS 'Photo';
LABEL ON COLUMN Warehouse.StockItems.CustomFields IS 'CustomFields';
LABEL ON COLUMN Warehouse.StockItems.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Warehouse.StockItems IS 'StockItems';

ALTER TABLE Warehouse.StockItems ADD CONSTRAINT UQ_Warehouse_StockItems_StockItemName UNIQUE (StockItemName);

-- ========================================
-- Table: Application.Countries_Archive
-- System: APPLICATION/APCNTRS_RC
-- ========================================
CREATE TABLE Application.Countries_Archive
    FOR SYSTEM NAME APCNTRS_RC (
    CountryID FOR COLUMN COUNTRYID
        INTEGER NOT NULL,
    CountryName FOR COLUMN COUNTRYNAM
        VARCHAR(60) NOT NULL,
    FormalName FOR COLUMN FORMALNAME
        VARCHAR(60) NOT NULL,
    IsoAlpha3Code FOR COLUMN ISOALPH3CD
        VARCHAR(3) ,
    IsoNumericCode FOR COLUMN ISONUMCD
        INTEGER ,
    CountryType FOR COLUMN COUNTRYTYP
        VARCHAR(20) ,
    LatestRecordedPopulation FOR COLUMN LSTRCDPOP
        BIGINT ,
    Continent FOR COLUMN CONTINENT
        VARCHAR(30) NOT NULL,
    Region FOR COLUMN REGION
        VARCHAR(30) NOT NULL,
    Subregion FOR COLUMN SUBREGION
        VARCHAR(30) NOT NULL,
    Border FOR COLUMN BORDER
        CLOB(2G) ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Application.Countries_Archive.CountryID IS 'CountryID';
LABEL ON COLUMN Application.Countries_Archive.CountryName IS 'CountryName';
LABEL ON COLUMN Application.Countries_Archive.FormalName IS 'FormalName';
LABEL ON COLUMN Application.Countries_Archive.IsoAlpha3Code IS 'IsoAlpha3Code';
LABEL ON COLUMN Application.Countries_Archive.IsoNumericCode IS 'IsoNumericCode';
LABEL ON COLUMN Application.Countries_Archive.CountryType IS 'CountryType';
LABEL ON COLUMN Application.Countries_Archive.LatestRecordedPopulation IS 'LatestRecordedPopulation';
LABEL ON COLUMN Application.Countries_Archive.Continent IS 'Continent';
LABEL ON COLUMN Application.Countries_Archive.Region IS 'Region';
LABEL ON COLUMN Application.Countries_Archive.Subregion IS 'Subregion';
LABEL ON COLUMN Application.Countries_Archive.Border IS 'Border';
LABEL ON COLUMN Application.Countries_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Application.Countries_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Application.Countries_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Application.Countries_Archive IS 'Countries_Archive';

-- ========================================
-- Table: Application.Countries
-- System: APPLICATION/APCNTRS
-- ========================================
CREATE TABLE Application.Countries
    FOR SYSTEM NAME APCNTRS (
    CountryID FOR COLUMN COUNTRYID
        INTEGER NOT NULL,
    CountryName FOR COLUMN COUNTRYNAM
        VARCHAR(60) NOT NULL,
    FormalName FOR COLUMN FORMALNAME
        VARCHAR(60) NOT NULL,
    IsoAlpha3Code FOR COLUMN ISOALPH3CD
        VARCHAR(3) ,
    IsoNumericCode FOR COLUMN ISONUMCD
        INTEGER ,
    CountryType FOR COLUMN COUNTRYTYP
        VARCHAR(20) ,
    LatestRecordedPopulation FOR COLUMN LSTRCDPOP
        BIGINT ,
    Continent FOR COLUMN CONTINENT
        VARCHAR(30) NOT NULL,
    Region FOR COLUMN REGION
        VARCHAR(30) NOT NULL,
    Subregion FOR COLUMN SUBREGION
        VARCHAR(30) NOT NULL,
    Border FOR COLUMN BORDER
        CLOB(2G) ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_Countries PRIMARY KEY (CountryID)
);

-- Field labels (system names)
LABEL ON COLUMN Application.Countries.CountryID IS 'CountryID';
LABEL ON COLUMN Application.Countries.CountryName IS 'CountryName';
LABEL ON COLUMN Application.Countries.FormalName IS 'FormalName';
LABEL ON COLUMN Application.Countries.IsoAlpha3Code IS 'IsoAlpha3Code';
LABEL ON COLUMN Application.Countries.IsoNumericCode IS 'IsoNumericCode';
LABEL ON COLUMN Application.Countries.CountryType IS 'CountryType';
LABEL ON COLUMN Application.Countries.LatestRecordedPopulation IS 'LatestRecordedPopulation';
LABEL ON COLUMN Application.Countries.Continent IS 'Continent';
LABEL ON COLUMN Application.Countries.Region IS 'Region';
LABEL ON COLUMN Application.Countries.Subregion IS 'Subregion';
LABEL ON COLUMN Application.Countries.Border IS 'Border';
LABEL ON COLUMN Application.Countries.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Application.Countries IS 'Countries';

ALTER TABLE Application.Countries ADD CONSTRAINT UQ_Application_Countries_CountryName UNIQUE (CountryName);

ALTER TABLE Application.Countries ADD CONSTRAINT UQ_Application_Countries_FormalName UNIQUE (FormalName);

-- ========================================
-- Table: Application.DeliveryMethods_Archive
-- System: APPLICATION/APDLVMTHDS
-- ========================================
CREATE TABLE Application.DeliveryMethods_Archive
    FOR SYSTEM NAME APDLVMTHDS (
    DeliveryMethodID FOR COLUMN DELVMTHDID
        INTEGER NOT NULL,
    DeliveryMethodName FOR COLUMN DLVMTHDNM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Application.DeliveryMethods_Archive.DeliveryMethodID IS 'DeliveryMethodID';
LABEL ON COLUMN Application.DeliveryMethods_Archive.DeliveryMethodName IS 'DeliveryMethodName';
LABEL ON COLUMN Application.DeliveryMethods_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Application.DeliveryMethods_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Application.DeliveryMethods_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Application.DeliveryMethods_Archive IS 'DeliveryMethods_Archive';

-- ========================================
-- Table: Application.DeliveryMethods
-- System: APPLICATION/APDLVMTHDS
-- ========================================
CREATE TABLE Application.DeliveryMethods
    FOR SYSTEM NAME APDLVMTHDS (
    DeliveryMethodID FOR COLUMN DELVMTHDID
        INTEGER NOT NULL,
    DeliveryMethodName FOR COLUMN DLVMTHDNM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_DeliveryMethods PRIMARY KEY (DeliveryMethodID)
);

-- Field labels (system names)
LABEL ON COLUMN Application.DeliveryMethods.DeliveryMethodID IS 'DeliveryMethodID';
LABEL ON COLUMN Application.DeliveryMethods.DeliveryMethodName IS 'DeliveryMethodName';
LABEL ON COLUMN Application.DeliveryMethods.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Application.DeliveryMethods IS 'DeliveryMethods';

ALTER TABLE Application.DeliveryMethods ADD CONSTRAINT UQ_Application_DeliveryMethods_DeliveryMethodName UNIQUE (DeliveryMethodName);

-- ========================================
-- Table: Application.PaymentMethods_Archive
-- System: APPLICATION/APPMTMTHDS
-- ========================================
CREATE TABLE Application.PaymentMethods_Archive
    FOR SYSTEM NAME APPMTMTHDS (
    PaymentMethodID FOR COLUMN PMTMTHDID
        INTEGER NOT NULL,
    PaymentMethodName FOR COLUMN PMTMTHDNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Application.PaymentMethods_Archive.PaymentMethodID IS 'PaymentMethodID';
LABEL ON COLUMN Application.PaymentMethods_Archive.PaymentMethodName IS 'PaymentMethodName';
LABEL ON COLUMN Application.PaymentMethods_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Application.PaymentMethods_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Application.PaymentMethods_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Application.PaymentMethods_Archive IS 'PaymentMethods_Archive';

-- ========================================
-- Table: Application.PaymentMethods
-- System: APPLICATION/APPMTMTHDS
-- ========================================
CREATE TABLE Application.PaymentMethods
    FOR SYSTEM NAME APPMTMTHDS (
    PaymentMethodID FOR COLUMN PMTMTHDID
        INTEGER NOT NULL,
    PaymentMethodName FOR COLUMN PMTMTHDNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_PaymentMethods PRIMARY KEY (PaymentMethodID)
);

-- Field labels (system names)
LABEL ON COLUMN Application.PaymentMethods.PaymentMethodID IS 'PaymentMethodID';
LABEL ON COLUMN Application.PaymentMethods.PaymentMethodName IS 'PaymentMethodName';
LABEL ON COLUMN Application.PaymentMethods.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Application.PaymentMethods IS 'PaymentMethods';

ALTER TABLE Application.PaymentMethods ADD CONSTRAINT UQ_Application_PaymentMethods_PaymentMethodName UNIQUE (PaymentMethodName);

-- ========================================
-- Table: Purchasing.SupplierCategories_Archive
-- System: PURCHASING/PUSPLCTGRS
-- ========================================
CREATE TABLE Purchasing.SupplierCategories_Archive
    FOR SYSTEM NAME PUSPLCTGRS (
    SupplierCategoryID FOR COLUMN SUPLCATID
        INTEGER NOT NULL,
    SupplierCategoryName FOR COLUMN SUPLCATNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Purchasing.SupplierCategories_Archive.SupplierCategoryID IS 'SupplierCategoryID';
LABEL ON COLUMN Purchasing.SupplierCategories_Archive.SupplierCategoryName IS 'SupplierCategoryName';
LABEL ON COLUMN Purchasing.SupplierCategories_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Purchasing.SupplierCategories_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Purchasing.SupplierCategories_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Purchasing.SupplierCategories_Archive IS 'SupplierCategories_Archive';

-- ========================================
-- Table: Purchasing.SupplierCategories
-- System: PURCHASING/PUSPLCTGRS
-- ========================================
CREATE TABLE Purchasing.SupplierCategories
    FOR SYSTEM NAME PUSPLCTGRS (
    SupplierCategoryID FOR COLUMN SUPLCATID
        INTEGER NOT NULL,
    SupplierCategoryName FOR COLUMN SUPLCATNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Purchasing_SupplierCategories PRIMARY KEY (SupplierCategoryID)
);

-- Field labels (system names)
LABEL ON COLUMN Purchasing.SupplierCategories.SupplierCategoryID IS 'SupplierCategoryID';
LABEL ON COLUMN Purchasing.SupplierCategories.SupplierCategoryName IS 'SupplierCategoryName';
LABEL ON COLUMN Purchasing.SupplierCategories.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Purchasing.SupplierCategories IS 'SupplierCategories';

ALTER TABLE Purchasing.SupplierCategories ADD CONSTRAINT UQ_Purchasing_SupplierCategories_SupplierCategoryName UNIQUE (SupplierCategoryName);

-- ========================================
-- Table: Sales.BuyingGroups_Archive
-- System: SALES/SLBYGRPS_R
-- ========================================
CREATE TABLE Sales.BuyingGroups_Archive
    FOR SYSTEM NAME SLBYGRPS_R (
    BuyingGroupID FOR COLUMN BUYGRPID
        INTEGER NOT NULL,
    BuyingGroupName FOR COLUMN BUYGRPNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Sales.BuyingGroups_Archive.BuyingGroupID IS 'BuyingGroupID';
LABEL ON COLUMN Sales.BuyingGroups_Archive.BuyingGroupName IS 'BuyingGroupName';
LABEL ON COLUMN Sales.BuyingGroups_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Sales.BuyingGroups_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Sales.BuyingGroups_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Sales.BuyingGroups_Archive IS 'BuyingGroups_Archive';

-- ========================================
-- Table: Sales.BuyingGroups
-- System: SALES/SLBUYGRPS
-- ========================================
CREATE TABLE Sales.BuyingGroups
    FOR SYSTEM NAME SLBUYGRPS (
    BuyingGroupID FOR COLUMN BUYGRPID
        INTEGER NOT NULL,
    BuyingGroupName FOR COLUMN BUYGRPNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Sales_BuyingGroups PRIMARY KEY (BuyingGroupID)
);

-- Field labels (system names)
LABEL ON COLUMN Sales.BuyingGroups.BuyingGroupID IS 'BuyingGroupID';
LABEL ON COLUMN Sales.BuyingGroups.BuyingGroupName IS 'BuyingGroupName';
LABEL ON COLUMN Sales.BuyingGroups.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Sales.BuyingGroups IS 'BuyingGroups';

ALTER TABLE Sales.BuyingGroups ADD CONSTRAINT UQ_Sales_BuyingGroups_BuyingGroupName UNIQUE (BuyingGroupName);

-- ========================================
-- Table: Sales.CustomerCategories_Archive
-- System: SALES/SLCSTCTGRS
-- ========================================
CREATE TABLE Sales.CustomerCategories_Archive
    FOR SYSTEM NAME SLCSTCTGRS (
    CustomerCategoryID FOR COLUMN CUSTCATID
        INTEGER NOT NULL,
    CustomerCategoryName FOR COLUMN CUSTCATNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Sales.CustomerCategories_Archive.CustomerCategoryID IS 'CustomerCategoryID';
LABEL ON COLUMN Sales.CustomerCategories_Archive.CustomerCategoryName IS 'CustomerCategoryName';
LABEL ON COLUMN Sales.CustomerCategories_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Sales.CustomerCategories_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Sales.CustomerCategories_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Sales.CustomerCategories_Archive IS 'CustomerCategories_Archive';

-- ========================================
-- Table: Sales.CustomerCategories
-- System: SALES/SLCSTCTGRS
-- ========================================
CREATE TABLE Sales.CustomerCategories
    FOR SYSTEM NAME SLCSTCTGRS (
    CustomerCategoryID FOR COLUMN CUSTCATID
        INTEGER NOT NULL,
    CustomerCategoryName FOR COLUMN CUSTCATNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Sales_CustomerCategories PRIMARY KEY (CustomerCategoryID)
);

-- Field labels (system names)
LABEL ON COLUMN Sales.CustomerCategories.CustomerCategoryID IS 'CustomerCategoryID';
LABEL ON COLUMN Sales.CustomerCategories.CustomerCategoryName IS 'CustomerCategoryName';
LABEL ON COLUMN Sales.CustomerCategories.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Sales.CustomerCategories IS 'CustomerCategories';

ALTER TABLE Sales.CustomerCategories ADD CONSTRAINT UQ_Sales_CustomerCategories_CustomerCategoryName UNIQUE (CustomerCategoryName);

-- ========================================
-- Table: Warehouse.VehicleTemperatures
-- System: WAREHOUSE/WHVHCLTMPS
-- ========================================
CREATE TABLE Warehouse.VehicleTemperatures
    FOR SYSTEM NAME WHVHCLTMPS (
    VehicleTemperatureID FOR COLUMN VHCLTMPD
        BIGINT NOT NULL,
    VehicleRegistration FOR COLUMN VHCLRGSTRT
        VARCHAR(20) NOT NULL,
    ChillerSensorNumber FOR COLUMN CHLRSNSNBR
        INTEGER NOT NULL,
    RecordedWhen FOR COLUMN RCDWHEN
        TIMESTAMP NOT NULL,
    Temperature FOR COLUMN TEMP
        DECIMAL(10, 2) NOT NULL,
    FullSensorData FOR COLUMN FLSENSDATA
        VARCHAR(1000) ,
    IsCompressed FOR COLUMN ISCMPRSSD
        SMALLINT NOT NULL,
    CompressedSensorData FOR COLUMN CMPRSSDSNS
        BLOB(2G) ,
    ,CONSTRAINT PK_Warehouse_VehicleTemperatures PRIMARY KEY (VehicleTemperatureID)
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.VehicleTemperatures.VehicleTemperatureID IS 'VehicleTemperatureID';
LABEL ON COLUMN Warehouse.VehicleTemperatures.VehicleRegistration IS 'VehicleRegistration';
LABEL ON COLUMN Warehouse.VehicleTemperatures.ChillerSensorNumber IS 'ChillerSensorNumber';
LABEL ON COLUMN Warehouse.VehicleTemperatures.RecordedWhen IS 'RecordedWhen';
LABEL ON COLUMN Warehouse.VehicleTemperatures.Temperature IS 'Temperature';
LABEL ON COLUMN Warehouse.VehicleTemperatures.FullSensorData IS 'FullSensorData';
LABEL ON COLUMN Warehouse.VehicleTemperatures.IsCompressed IS 'IsCompressed';
LABEL ON COLUMN Warehouse.VehicleTemperatures.CompressedSensorData IS 'CompressedSensorData';

LABEL ON TABLE Warehouse.VehicleTemperatures IS 'VehicleTemperatures';

-- Sequence for auto-increment column VehicleTemperatureID
CREATE SEQUENCE Warehouse.VehicleTemperatures_VehicleTemperatureID_SEQ
    FOR SYSTEM NAME VHCLTMPS_V
    START WITH 1 INCREMENT BY 1;
ALTER TABLE Warehouse.VehicleTemperatures ALTER COLUMN VehicleTemperatureID
    SET DEFAULT NEXT VALUE FOR Warehouse.VehicleTemperatures_VehicleTemperatureID_SEQ;

-- ========================================
-- Table: Application.TransactionTypes_Archive
-- System: APPLICATION/APTRNTYPS_
-- ========================================
CREATE TABLE Application.TransactionTypes_Archive
    FOR SYSTEM NAME APTRNTYPS_ (
    TransactionTypeID FOR COLUMN TRNTYPID
        INTEGER NOT NULL,
    TransactionTypeName FOR COLUMN TRNTYPNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ValidFrom FOR COLUMN VALIDFROM
        TIMESTAMP NOT NULL,
    ValidTo FOR COLUMN VALIDTO
        TIMESTAMP NOT NULL
);

-- Field labels (system names)
LABEL ON COLUMN Application.TransactionTypes_Archive.TransactionTypeID IS 'TransactionTypeID';
LABEL ON COLUMN Application.TransactionTypes_Archive.TransactionTypeName IS 'TransactionTypeName';
LABEL ON COLUMN Application.TransactionTypes_Archive.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Application.TransactionTypes_Archive.ValidFrom IS 'ValidFrom';
LABEL ON COLUMN Application.TransactionTypes_Archive.ValidTo IS 'ValidTo';

LABEL ON TABLE Application.TransactionTypes_Archive IS 'TransactionTypes_Archive';

-- ========================================
-- Table: Application.TransactionTypes
-- System: APPLICATION/APTRNTYPS
-- ========================================
CREATE TABLE Application.TransactionTypes
    FOR SYSTEM NAME APTRNTYPS (
    TransactionTypeID FOR COLUMN TRNTYPID
        INTEGER NOT NULL,
    TransactionTypeName FOR COLUMN TRNTYPNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    ,CONSTRAINT PK_Application_TransactionTypes PRIMARY KEY (TransactionTypeID)
);

-- Field labels (system names)
LABEL ON COLUMN Application.TransactionTypes.TransactionTypeID IS 'TransactionTypeID';
LABEL ON COLUMN Application.TransactionTypes.TransactionTypeName IS 'TransactionTypeName';
LABEL ON COLUMN Application.TransactionTypes.LastEditedBy IS 'LastEditedBy';

LABEL ON TABLE Application.TransactionTypes IS 'TransactionTypes';

ALTER TABLE Application.TransactionTypes ADD CONSTRAINT UQ_Application_TransactionTypes_TransactionTypeName UNIQUE (TransactionTypeName);

-- ========================================
-- Table: Application.SystemParameters
-- System: APPLICATION/APSYSPRMTR
-- ========================================
CREATE TABLE Application.SystemParameters
    FOR SYSTEM NAME APSYSPRMTR (
    SystemParameterID FOR COLUMN SYSPRMTRD
        INTEGER NOT NULL,
    DeliveryAddressLine1 FOR COLUMN DLVDDRLN1
        VARCHAR(60) NOT NULL,
    DeliveryAddressLine2 FOR COLUMN DLVDDRLN2
        VARCHAR(60) ,
    DeliveryCityID FOR COLUMN DELVCITYID
        INTEGER NOT NULL,
    DeliveryPostalCode FOR COLUMN DELVPOSTCD
        VARCHAR(10) NOT NULL,
    DeliveryLocation FOR COLUMN DELVLOC
        CLOB(2G) NOT NULL,
    PostalAddressLine1 FOR COLUMN PSTDDRLN1
        VARCHAR(60) NOT NULL,
    PostalAddressLine2 FOR COLUMN PSTDDRLN2
        VARCHAR(60) ,
    PostalCityID FOR COLUMN POSTCITYID
        INTEGER NOT NULL,
    PostalPostalCode FOR COLUMN POSTPOSTCD
        VARCHAR(10) NOT NULL,
    ApplicationSettings FOR COLUMN APPLCTNSTT
        CLOB(2G) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Application_SystemParameters PRIMARY KEY (SystemParameterID)
);

-- Field labels (system names)
LABEL ON COLUMN Application.SystemParameters.SystemParameterID IS 'SystemParameterID';
LABEL ON COLUMN Application.SystemParameters.DeliveryAddressLine1 IS 'DeliveryAddressLine1';
LABEL ON COLUMN Application.SystemParameters.DeliveryAddressLine2 IS 'DeliveryAddressLine2';
LABEL ON COLUMN Application.SystemParameters.DeliveryCityID IS 'DeliveryCityID';
LABEL ON COLUMN Application.SystemParameters.DeliveryPostalCode IS 'DeliveryPostalCode';
LABEL ON COLUMN Application.SystemParameters.DeliveryLocation IS 'DeliveryLocation';
LABEL ON COLUMN Application.SystemParameters.PostalAddressLine1 IS 'PostalAddressLine1';
LABEL ON COLUMN Application.SystemParameters.PostalAddressLine2 IS 'PostalAddressLine2';
LABEL ON COLUMN Application.SystemParameters.PostalCityID IS 'PostalCityID';
LABEL ON COLUMN Application.SystemParameters.PostalPostalCode IS 'PostalPostalCode';
LABEL ON COLUMN Application.SystemParameters.ApplicationSettings IS 'ApplicationSettings';
LABEL ON COLUMN Application.SystemParameters.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Application.SystemParameters.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Application.SystemParameters IS 'SystemParameters';

-- ========================================
-- Table: Purchasing.PurchaseOrderLines
-- System: PURCHASING/PUPRCHSRDL
-- ========================================
CREATE TABLE Purchasing.PurchaseOrderLines
    FOR SYSTEM NAME PUPRCHSRDL (
    PurchaseOrderLineID FOR COLUMN PRCHSRDLND
        INTEGER NOT NULL,
    PurchaseOrderID FOR COLUMN PRCHSRDD
        INTEGER NOT NULL,
    StockItemID FOR COLUMN STKITEMID
        INTEGER NOT NULL,
    OrderedOuters FOR COLUMN ORDEDOUTS
        INTEGER NOT NULL,
    Description FOR COLUMN DESC
        VARCHAR(100) NOT NULL,
    ReceivedOuters FOR COLUMN RCVDTS
        INTEGER NOT NULL,
    PackageTypeID FOR COLUMN PKGTYPID
        INTEGER NOT NULL,
    ExpectedUnitPricePerOuter FOR COLUMN EXPCTDNPRC
        DECIMAL(18, 2) ,
    LastReceiptDate FOR COLUMN LSTRCPTDT
        DATE ,
    IsOrderLineFinalized FOR COLUMN ISRDLNFNLZ
        SMALLINT NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Purchasing_PurchaseOrderLines PRIMARY KEY (PurchaseOrderLineID)
);

-- Field labels (system names)
LABEL ON COLUMN Purchasing.PurchaseOrderLines.PurchaseOrderLineID IS 'PurchaseOrderLineID';
LABEL ON COLUMN Purchasing.PurchaseOrderLines.PurchaseOrderID IS 'PurchaseOrderID';
LABEL ON COLUMN Purchasing.PurchaseOrderLines.StockItemID IS 'StockItemID';
LABEL ON COLUMN Purchasing.PurchaseOrderLines.OrderedOuters IS 'OrderedOuters';
LABEL ON COLUMN Purchasing.PurchaseOrderLines.Description IS 'Description';
LABEL ON COLUMN Purchasing.PurchaseOrderLines.ReceivedOuters IS 'ReceivedOuters';
LABEL ON COLUMN Purchasing.PurchaseOrderLines.PackageTypeID IS 'PackageTypeID';
LABEL ON COLUMN Purchasing.PurchaseOrderLines.ExpectedUnitPricePerOuter IS 'ExpectedUnitPricePerOuter';
LABEL ON COLUMN Purchasing.PurchaseOrderLines.LastReceiptDate IS 'LastReceiptDate';
LABEL ON COLUMN Purchasing.PurchaseOrderLines.IsOrderLineFinalized IS 'IsOrderLineFinalized';
LABEL ON COLUMN Purchasing.PurchaseOrderLines.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Purchasing.PurchaseOrderLines.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Purchasing.PurchaseOrderLines IS 'PurchaseOrderLines';

-- ========================================
-- Table: Purchasing.PurchaseOrders
-- System: PURCHASING/PUPRCHSRDS
-- ========================================
CREATE TABLE Purchasing.PurchaseOrders
    FOR SYSTEM NAME PUPRCHSRDS (
    PurchaseOrderID FOR COLUMN PRCHSRDD
        INTEGER NOT NULL,
    SupplierID FOR COLUMN SUPPLIERID
        INTEGER NOT NULL,
    OrderDate FOR COLUMN ORDERDATE
        DATE NOT NULL,
    DeliveryMethodID FOR COLUMN DELVMTHDID
        INTEGER NOT NULL,
    ContactPersonID FOR COLUMN CNTCTPRSND
        INTEGER NOT NULL,
    ExpectedDeliveryDate FOR COLUMN EXPCTDDLVD
        DATE ,
    SupplierReference FOR COLUMN SUPLREF
        VARCHAR(20) ,
    IsOrderFinalized FOR COLUMN ISRDFNLZD
        SMALLINT NOT NULL,
    Comments FOR COLUMN COMMENTS
        CLOB(2G) ,
    InternalComments FOR COLUMN INTCMT
        CLOB(2G) ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Purchasing_PurchaseOrders PRIMARY KEY (PurchaseOrderID)
);

-- Field labels (system names)
LABEL ON COLUMN Purchasing.PurchaseOrders.PurchaseOrderID IS 'PurchaseOrderID';
LABEL ON COLUMN Purchasing.PurchaseOrders.SupplierID IS 'SupplierID';
LABEL ON COLUMN Purchasing.PurchaseOrders.OrderDate IS 'OrderDate';
LABEL ON COLUMN Purchasing.PurchaseOrders.DeliveryMethodID IS 'DeliveryMethodID';
LABEL ON COLUMN Purchasing.PurchaseOrders.ContactPersonID IS 'ContactPersonID';
LABEL ON COLUMN Purchasing.PurchaseOrders.ExpectedDeliveryDate IS 'ExpectedDeliveryDate';
LABEL ON COLUMN Purchasing.PurchaseOrders.SupplierReference IS 'SupplierReference';
LABEL ON COLUMN Purchasing.PurchaseOrders.IsOrderFinalized IS 'IsOrderFinalized';
LABEL ON COLUMN Purchasing.PurchaseOrders.Comments IS 'Comments';
LABEL ON COLUMN Purchasing.PurchaseOrders.InternalComments IS 'InternalComments';
LABEL ON COLUMN Purchasing.PurchaseOrders.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Purchasing.PurchaseOrders.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Purchasing.PurchaseOrders IS 'PurchaseOrders';

-- ========================================
-- Table: Purchasing.SupplierTransactions
-- System: PURCHASING/PUSUPLTRNS
-- ========================================
CREATE TABLE Purchasing.SupplierTransactions
    FOR SYSTEM NAME PUSUPLTRNS (
    SupplierTransactionID FOR COLUMN SUPLTRNID
        INTEGER NOT NULL,
    SupplierID FOR COLUMN SUPPLIERID
        INTEGER NOT NULL,
    TransactionTypeID FOR COLUMN TRNTYPID
        INTEGER NOT NULL,
    PurchaseOrderID FOR COLUMN PRCHSRDD
        INTEGER ,
    PaymentMethodID FOR COLUMN PMTMTHDID
        INTEGER ,
    SupplierInvoiceNumber FOR COLUMN SUPLINVNBR
        VARCHAR(20) ,
    TransactionDate FOR COLUMN TRNDT
        DATE NOT NULL,
    AmountExcludingTax FOR COLUMN AMTXCLDNGT
        DECIMAL(18, 2) NOT NULL,
    TaxAmount FOR COLUMN TAXAMOUNT
        DECIMAL(18, 2) NOT NULL,
    TransactionAmount FOR COLUMN TRNAMT
        DECIMAL(18, 2) NOT NULL,
    OutstandingBalance FOR COLUMN OTSTNDNGBL
        DECIMAL(18, 2) NOT NULL,
    FinalizationDate FOR COLUMN FNLZTNDT
        DATE ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Purchasing_SupplierTransactions PRIMARY KEY (SupplierTransactionID)
);

-- Field labels (system names)
LABEL ON COLUMN Purchasing.SupplierTransactions.SupplierTransactionID IS 'SupplierTransactionID';
LABEL ON COLUMN Purchasing.SupplierTransactions.SupplierID IS 'SupplierID';
LABEL ON COLUMN Purchasing.SupplierTransactions.TransactionTypeID IS 'TransactionTypeID';
LABEL ON COLUMN Purchasing.SupplierTransactions.PurchaseOrderID IS 'PurchaseOrderID';
LABEL ON COLUMN Purchasing.SupplierTransactions.PaymentMethodID IS 'PaymentMethodID';
LABEL ON COLUMN Purchasing.SupplierTransactions.SupplierInvoiceNumber IS 'SupplierInvoiceNumber';
LABEL ON COLUMN Purchasing.SupplierTransactions.TransactionDate IS 'TransactionDate';
LABEL ON COLUMN Purchasing.SupplierTransactions.AmountExcludingTax IS 'AmountExcludingTax';
LABEL ON COLUMN Purchasing.SupplierTransactions.TaxAmount IS 'TaxAmount';
LABEL ON COLUMN Purchasing.SupplierTransactions.TransactionAmount IS 'TransactionAmount';
LABEL ON COLUMN Purchasing.SupplierTransactions.OutstandingBalance IS 'OutstandingBalance';
LABEL ON COLUMN Purchasing.SupplierTransactions.FinalizationDate IS 'FinalizationDate';
LABEL ON COLUMN Purchasing.SupplierTransactions.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Purchasing.SupplierTransactions.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Purchasing.SupplierTransactions IS 'SupplierTransactions';

-- ========================================
-- Table: Sales.CustomerTransactions
-- System: SALES/SLCUSTTRNS
-- ========================================
CREATE TABLE Sales.CustomerTransactions
    FOR SYSTEM NAME SLCUSTTRNS (
    CustomerTransactionID FOR COLUMN CUSTTRNID
        INTEGER NOT NULL,
    CustomerID FOR COLUMN CUSTOMERID
        INTEGER NOT NULL,
    TransactionTypeID FOR COLUMN TRNTYPID
        INTEGER NOT NULL,
    InvoiceID FOR COLUMN INVOICEID
        INTEGER ,
    PaymentMethodID FOR COLUMN PMTMTHDID
        INTEGER ,
    TransactionDate FOR COLUMN TRNDT
        DATE NOT NULL,
    AmountExcludingTax FOR COLUMN AMTXCLDNGT
        DECIMAL(18, 2) NOT NULL,
    TaxAmount FOR COLUMN TAXAMOUNT
        DECIMAL(18, 2) NOT NULL,
    TransactionAmount FOR COLUMN TRNAMT
        DECIMAL(18, 2) NOT NULL,
    OutstandingBalance FOR COLUMN OTSTNDNGBL
        DECIMAL(18, 2) NOT NULL,
    FinalizationDate FOR COLUMN FNLZTNDT
        DATE ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Sales_CustomerTransactions PRIMARY KEY (CustomerTransactionID)
);

-- Field labels (system names)
LABEL ON COLUMN Sales.CustomerTransactions.CustomerTransactionID IS 'CustomerTransactionID';
LABEL ON COLUMN Sales.CustomerTransactions.CustomerID IS 'CustomerID';
LABEL ON COLUMN Sales.CustomerTransactions.TransactionTypeID IS 'TransactionTypeID';
LABEL ON COLUMN Sales.CustomerTransactions.InvoiceID IS 'InvoiceID';
LABEL ON COLUMN Sales.CustomerTransactions.PaymentMethodID IS 'PaymentMethodID';
LABEL ON COLUMN Sales.CustomerTransactions.TransactionDate IS 'TransactionDate';
LABEL ON COLUMN Sales.CustomerTransactions.AmountExcludingTax IS 'AmountExcludingTax';
LABEL ON COLUMN Sales.CustomerTransactions.TaxAmount IS 'TaxAmount';
LABEL ON COLUMN Sales.CustomerTransactions.TransactionAmount IS 'TransactionAmount';
LABEL ON COLUMN Sales.CustomerTransactions.OutstandingBalance IS 'OutstandingBalance';
LABEL ON COLUMN Sales.CustomerTransactions.FinalizationDate IS 'FinalizationDate';
LABEL ON COLUMN Sales.CustomerTransactions.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Sales.CustomerTransactions.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Sales.CustomerTransactions IS 'CustomerTransactions';

-- ========================================
-- Table: Sales.InvoiceLines
-- System: SALES/SLINVLNS
-- ========================================
CREATE TABLE Sales.InvoiceLines
    FOR SYSTEM NAME SLINVLNS (
    InvoiceLineID FOR COLUMN INVLNID
        INTEGER NOT NULL,
    InvoiceID FOR COLUMN INVOICEID
        INTEGER NOT NULL,
    StockItemID FOR COLUMN STKITEMID
        INTEGER NOT NULL,
    Description FOR COLUMN DESC
        VARCHAR(100) NOT NULL,
    PackageTypeID FOR COLUMN PKGTYPID
        INTEGER NOT NULL,
    Quantity FOR COLUMN QUANTITY
        INTEGER NOT NULL,
    UnitPrice FOR COLUMN UNITPRICE
        DECIMAL(18, 2) ,
    TaxRate FOR COLUMN TAXRATE
        DECIMAL(18, 3) NOT NULL,
    TaxAmount FOR COLUMN TAXAMOUNT
        DECIMAL(18, 2) NOT NULL,
    LineProfit FOR COLUMN LINEPROFIT
        DECIMAL(18, 2) NOT NULL,
    ExtendedPrice FOR COLUMN EXTNDDPRC
        DECIMAL(18, 2) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Sales_InvoiceLines PRIMARY KEY (InvoiceLineID)
);

-- Field labels (system names)
LABEL ON COLUMN Sales.InvoiceLines.InvoiceLineID IS 'InvoiceLineID';
LABEL ON COLUMN Sales.InvoiceLines.InvoiceID IS 'InvoiceID';
LABEL ON COLUMN Sales.InvoiceLines.StockItemID IS 'StockItemID';
LABEL ON COLUMN Sales.InvoiceLines.Description IS 'Description';
LABEL ON COLUMN Sales.InvoiceLines.PackageTypeID IS 'PackageTypeID';
LABEL ON COLUMN Sales.InvoiceLines.Quantity IS 'Quantity';
LABEL ON COLUMN Sales.InvoiceLines.UnitPrice IS 'UnitPrice';
LABEL ON COLUMN Sales.InvoiceLines.TaxRate IS 'TaxRate';
LABEL ON COLUMN Sales.InvoiceLines.TaxAmount IS 'TaxAmount';
LABEL ON COLUMN Sales.InvoiceLines.LineProfit IS 'LineProfit';
LABEL ON COLUMN Sales.InvoiceLines.ExtendedPrice IS 'ExtendedPrice';
LABEL ON COLUMN Sales.InvoiceLines.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Sales.InvoiceLines.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Sales.InvoiceLines IS 'InvoiceLines';

-- ========================================
-- Table: Sales.Invoices
-- System: SALES/SLINVOICES
-- ========================================
CREATE TABLE Sales.Invoices
    FOR SYSTEM NAME SLINVOICES (
    InvoiceID FOR COLUMN INVOICEID
        INTEGER NOT NULL,
    CustomerID FOR COLUMN CUSTOMERID
        INTEGER NOT NULL,
    BillToCustomerID FOR COLUMN BLLTCSTD
        INTEGER NOT NULL,
    OrderID FOR COLUMN ORDERID
        INTEGER ,
    DeliveryMethodID FOR COLUMN DELVMTHDID
        INTEGER NOT NULL,
    ContactPersonID FOR COLUMN CNTCTPRSND
        INTEGER NOT NULL,
    AccountsPersonID FOR COLUMN ACCTSPRSND
        INTEGER NOT NULL,
    SalespersonPersonID FOR COLUMN SLSPRSNPRS
        INTEGER NOT NULL,
    PackedByPersonID FOR COLUMN PCKDBYPRSN
        INTEGER NOT NULL,
    InvoiceDate FOR COLUMN INVOICEDT
        DATE NOT NULL,
    CustomerPurchaseOrderNumber FOR COLUMN CSTPRCHSRD
        VARCHAR(20) ,
    IsCreditNote FOR COLUMN ISCRDTNOTE
        SMALLINT NOT NULL,
    CreditNoteReason FOR COLUMN CRDTNTRSN
        CLOB(2G) ,
    Comments FOR COLUMN COMMENTS
        CLOB(2G) ,
    DeliveryInstructions FOR COLUMN DLVNSTRCTN
        CLOB(2G) ,
    InternalComments FOR COLUMN INTCMT
        CLOB(2G) ,
    TotalDryItems FOR COLUMN TTLDRYTMS
        INTEGER NOT NULL,
    TotalChillerItems FOR COLUMN TTLCHLRTMS
        INTEGER NOT NULL,
    DeliveryRun FOR COLUMN DELVRUN
        VARCHAR(5) ,
    RunPosition FOR COLUMN RUNPOS
        VARCHAR(5) ,
    ReturnedDeliveryData FOR COLUMN RTRNDDLVDT
        CLOB(2G) ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Sales_Invoices PRIMARY KEY (InvoiceID)
);

-- Field labels (system names)
LABEL ON COLUMN Sales.Invoices.InvoiceID IS 'InvoiceID';
LABEL ON COLUMN Sales.Invoices.CustomerID IS 'CustomerID';
LABEL ON COLUMN Sales.Invoices.BillToCustomerID IS 'BillToCustomerID';
LABEL ON COLUMN Sales.Invoices.OrderID IS 'OrderID';
LABEL ON COLUMN Sales.Invoices.DeliveryMethodID IS 'DeliveryMethodID';
LABEL ON COLUMN Sales.Invoices.ContactPersonID IS 'ContactPersonID';
LABEL ON COLUMN Sales.Invoices.AccountsPersonID IS 'AccountsPersonID';
LABEL ON COLUMN Sales.Invoices.SalespersonPersonID IS 'SalespersonPersonID';
LABEL ON COLUMN Sales.Invoices.PackedByPersonID IS 'PackedByPersonID';
LABEL ON COLUMN Sales.Invoices.InvoiceDate IS 'InvoiceDate';
LABEL ON COLUMN Sales.Invoices.CustomerPurchaseOrderNumber IS 'CustomerPurchaseOrderNumber';
LABEL ON COLUMN Sales.Invoices.IsCreditNote IS 'IsCreditNote';
LABEL ON COLUMN Sales.Invoices.CreditNoteReason IS 'CreditNoteReason';
LABEL ON COLUMN Sales.Invoices.Comments IS 'Comments';
LABEL ON COLUMN Sales.Invoices.DeliveryInstructions IS 'DeliveryInstructions';
LABEL ON COLUMN Sales.Invoices.InternalComments IS 'InternalComments';
LABEL ON COLUMN Sales.Invoices.TotalDryItems IS 'TotalDryItems';
LABEL ON COLUMN Sales.Invoices.TotalChillerItems IS 'TotalChillerItems';
LABEL ON COLUMN Sales.Invoices.DeliveryRun IS 'DeliveryRun';
LABEL ON COLUMN Sales.Invoices.RunPosition IS 'RunPosition';
LABEL ON COLUMN Sales.Invoices.ReturnedDeliveryData IS 'ReturnedDeliveryData';
LABEL ON COLUMN Sales.Invoices.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Sales.Invoices.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Sales.Invoices IS 'Invoices';

-- ========================================
-- Table: Sales.OrderLines
-- System: SALES/SLORDERLNS
-- ========================================
CREATE TABLE Sales.OrderLines
    FOR SYSTEM NAME SLORDERLNS (
    OrderLineID FOR COLUMN ORDERLNID
        INTEGER NOT NULL,
    OrderID FOR COLUMN ORDERID
        INTEGER NOT NULL,
    StockItemID FOR COLUMN STKITEMID
        INTEGER NOT NULL,
    Description FOR COLUMN DESC
        VARCHAR(100) NOT NULL,
    PackageTypeID FOR COLUMN PKGTYPID
        INTEGER NOT NULL,
    Quantity FOR COLUMN QUANTITY
        INTEGER NOT NULL,
    UnitPrice FOR COLUMN UNITPRICE
        DECIMAL(18, 2) ,
    TaxRate FOR COLUMN TAXRATE
        DECIMAL(18, 3) NOT NULL,
    PickedQuantity FOR COLUMN PICKEDQTY
        INTEGER NOT NULL,
    PickingCompletedWhen FOR COLUMN PCKNGCMPLT
        TIMESTAMP ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Sales_OrderLines PRIMARY KEY (OrderLineID)
);

-- Field labels (system names)
LABEL ON COLUMN Sales.OrderLines.OrderLineID IS 'OrderLineID';
LABEL ON COLUMN Sales.OrderLines.OrderID IS 'OrderID';
LABEL ON COLUMN Sales.OrderLines.StockItemID IS 'StockItemID';
LABEL ON COLUMN Sales.OrderLines.Description IS 'Description';
LABEL ON COLUMN Sales.OrderLines.PackageTypeID IS 'PackageTypeID';
LABEL ON COLUMN Sales.OrderLines.Quantity IS 'Quantity';
LABEL ON COLUMN Sales.OrderLines.UnitPrice IS 'UnitPrice';
LABEL ON COLUMN Sales.OrderLines.TaxRate IS 'TaxRate';
LABEL ON COLUMN Sales.OrderLines.PickedQuantity IS 'PickedQuantity';
LABEL ON COLUMN Sales.OrderLines.PickingCompletedWhen IS 'PickingCompletedWhen';
LABEL ON COLUMN Sales.OrderLines.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Sales.OrderLines.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Sales.OrderLines IS 'OrderLines';

-- ========================================
-- Table: Sales.Orders
-- System: SALES/SLORDERS
-- ========================================
CREATE TABLE Sales.Orders
    FOR SYSTEM NAME SLORDERS (
    OrderID FOR COLUMN ORDERID
        INTEGER NOT NULL,
    CustomerID FOR COLUMN CUSTOMERID
        INTEGER NOT NULL,
    SalespersonPersonID FOR COLUMN SLSPRSNPRS
        INTEGER NOT NULL,
    PickedByPersonID FOR COLUMN PCKDBYPRSN
        INTEGER ,
    ContactPersonID FOR COLUMN CNTCTPRSND
        INTEGER NOT NULL,
    BackorderOrderID FOR COLUMN BCKRDRRDD
        INTEGER ,
    OrderDate FOR COLUMN ORDERDATE
        DATE NOT NULL,
    ExpectedDeliveryDate FOR COLUMN EXPCTDDLVD
        DATE NOT NULL,
    CustomerPurchaseOrderNumber FOR COLUMN CSTPRCHSRD
        VARCHAR(20) ,
    IsUndersupplyBackordered FOR COLUMN ISNDRSPPLY
        SMALLINT NOT NULL,
    Comments FOR COLUMN COMMENTS
        CLOB(2G) ,
    DeliveryInstructions FOR COLUMN DLVNSTRCTN
        CLOB(2G) ,
    InternalComments FOR COLUMN INTCMT
        CLOB(2G) ,
    PickingCompletedWhen FOR COLUMN PCKNGCMPLT
        TIMESTAMP ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Sales_Orders PRIMARY KEY (OrderID)
);

-- Field labels (system names)
LABEL ON COLUMN Sales.Orders.OrderID IS 'OrderID';
LABEL ON COLUMN Sales.Orders.CustomerID IS 'CustomerID';
LABEL ON COLUMN Sales.Orders.SalespersonPersonID IS 'SalespersonPersonID';
LABEL ON COLUMN Sales.Orders.PickedByPersonID IS 'PickedByPersonID';
LABEL ON COLUMN Sales.Orders.ContactPersonID IS 'ContactPersonID';
LABEL ON COLUMN Sales.Orders.BackorderOrderID IS 'BackorderOrderID';
LABEL ON COLUMN Sales.Orders.OrderDate IS 'OrderDate';
LABEL ON COLUMN Sales.Orders.ExpectedDeliveryDate IS 'ExpectedDeliveryDate';
LABEL ON COLUMN Sales.Orders.CustomerPurchaseOrderNumber IS 'CustomerPurchaseOrderNumber';
LABEL ON COLUMN Sales.Orders.IsUndersupplyBackordered IS 'IsUndersupplyBackordered';
LABEL ON COLUMN Sales.Orders.Comments IS 'Comments';
LABEL ON COLUMN Sales.Orders.DeliveryInstructions IS 'DeliveryInstructions';
LABEL ON COLUMN Sales.Orders.InternalComments IS 'InternalComments';
LABEL ON COLUMN Sales.Orders.PickingCompletedWhen IS 'PickingCompletedWhen';
LABEL ON COLUMN Sales.Orders.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Sales.Orders.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Sales.Orders IS 'Orders';

-- ========================================
-- Table: Sales.SpecialDeals
-- System: SALES/SLSPCLDLS
-- ========================================
CREATE TABLE Sales.SpecialDeals
    FOR SYSTEM NAME SLSPCLDLS (
    SpecialDealID FOR COLUMN SPCLDLD
        INTEGER NOT NULL,
    StockItemID FOR COLUMN STKITEMID
        INTEGER ,
    CustomerID FOR COLUMN CUSTOMERID
        INTEGER ,
    BuyingGroupID FOR COLUMN BUYGRPID
        INTEGER ,
    CustomerCategoryID FOR COLUMN CUSTCATID
        INTEGER ,
    StockGroupID FOR COLUMN STKGROUPID
        INTEGER ,
    DealDescription FOR COLUMN DEALDESC
        VARCHAR(30) NOT NULL,
    StartDate FOR COLUMN STARTDATE
        DATE NOT NULL,
    EndDate FOR COLUMN ENDDATE
        DATE NOT NULL,
    DiscountAmount FOR COLUMN DISCAMT
        DECIMAL(18, 2) ,
    DiscountPercentage FOR COLUMN DSCPRCNTG
        DECIMAL(18, 3) ,
    UnitPrice FOR COLUMN UNITPRICE
        DECIMAL(18, 2) ,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Sales_SpecialDeals PRIMARY KEY (SpecialDealID)
);

-- Field labels (system names)
LABEL ON COLUMN Sales.SpecialDeals.SpecialDealID IS 'SpecialDealID';
LABEL ON COLUMN Sales.SpecialDeals.StockItemID IS 'StockItemID';
LABEL ON COLUMN Sales.SpecialDeals.CustomerID IS 'CustomerID';
LABEL ON COLUMN Sales.SpecialDeals.BuyingGroupID IS 'BuyingGroupID';
LABEL ON COLUMN Sales.SpecialDeals.CustomerCategoryID IS 'CustomerCategoryID';
LABEL ON COLUMN Sales.SpecialDeals.StockGroupID IS 'StockGroupID';
LABEL ON COLUMN Sales.SpecialDeals.DealDescription IS 'DealDescription';
LABEL ON COLUMN Sales.SpecialDeals.StartDate IS 'StartDate';
LABEL ON COLUMN Sales.SpecialDeals.EndDate IS 'EndDate';
LABEL ON COLUMN Sales.SpecialDeals.DiscountAmount IS 'DiscountAmount';
LABEL ON COLUMN Sales.SpecialDeals.DiscountPercentage IS 'DiscountPercentage';
LABEL ON COLUMN Sales.SpecialDeals.UnitPrice IS 'UnitPrice';
LABEL ON COLUMN Sales.SpecialDeals.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Sales.SpecialDeals.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Sales.SpecialDeals IS 'SpecialDeals';

-- ========================================
-- Table: Warehouse.StockItemHoldings
-- System: WAREHOUSE/WHSTKTMHLD
-- ========================================
CREATE TABLE Warehouse.StockItemHoldings
    FOR SYSTEM NAME WHSTKTMHLD (
    StockItemID FOR COLUMN STKITEMID
        INTEGER NOT NULL,
    QuantityOnHand FOR COLUMN QTYONHAND
        INTEGER NOT NULL,
    BinLocation FOR COLUMN BINLOC
        VARCHAR(20) NOT NULL,
    LastStocktakeQuantity FOR COLUMN LSTSTKTKQT
        INTEGER NOT NULL,
    LastCostPrice FOR COLUMN LSTCSTPRC
        DECIMAL(18, 2) NOT NULL,
    ReorderLevel FOR COLUMN RRDRLVL
        INTEGER NOT NULL,
    TargetStockLevel FOR COLUMN TRGTSTKLVL
        INTEGER NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Warehouse_StockItemHoldings PRIMARY KEY (StockItemID)
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.StockItemHoldings.StockItemID IS 'StockItemID';
LABEL ON COLUMN Warehouse.StockItemHoldings.QuantityOnHand IS 'QuantityOnHand';
LABEL ON COLUMN Warehouse.StockItemHoldings.BinLocation IS 'BinLocation';
LABEL ON COLUMN Warehouse.StockItemHoldings.LastStocktakeQuantity IS 'LastStocktakeQuantity';
LABEL ON COLUMN Warehouse.StockItemHoldings.LastCostPrice IS 'LastCostPrice';
LABEL ON COLUMN Warehouse.StockItemHoldings.ReorderLevel IS 'ReorderLevel';
LABEL ON COLUMN Warehouse.StockItemHoldings.TargetStockLevel IS 'TargetStockLevel';
LABEL ON COLUMN Warehouse.StockItemHoldings.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Warehouse.StockItemHoldings.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Warehouse.StockItemHoldings IS 'StockItemHoldings';

-- ========================================
-- Table: Warehouse.StockItemStockGroups
-- System: WAREHOUSE/WHSTKTMSTK
-- ========================================
CREATE TABLE Warehouse.StockItemStockGroups
    FOR SYSTEM NAME WHSTKTMSTK (
    StockItemStockGroupID FOR COLUMN STKTMSTKGR
        INTEGER NOT NULL,
    StockItemID FOR COLUMN STKITEMID
        INTEGER NOT NULL,
    StockGroupID FOR COLUMN STKGROUPID
        INTEGER NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Warehouse_StockItemStockGroups PRIMARY KEY (StockItemStockGroupID)
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.StockItemStockGroups.StockItemStockGroupID IS 'StockItemStockGroupID';
LABEL ON COLUMN Warehouse.StockItemStockGroups.StockItemID IS 'StockItemID';
LABEL ON COLUMN Warehouse.StockItemStockGroups.StockGroupID IS 'StockGroupID';
LABEL ON COLUMN Warehouse.StockItemStockGroups.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Warehouse.StockItemStockGroups.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Warehouse.StockItemStockGroups IS 'StockItemStockGroups';

ALTER TABLE Warehouse.StockItemStockGroups ADD CONSTRAINT UQ_StockItemStockGroups_StockGroupID_Lookup UNIQUE (StockGroupID, StockItemID);

ALTER TABLE Warehouse.StockItemStockGroups ADD CONSTRAINT UQ_StockItemStockGroups_StockItemID_Lookup UNIQUE (StockItemID, StockGroupID);

-- ========================================
-- Table: Warehouse.StockItemTransactions
-- System: WAREHOUSE/WHSTKTMTRN
-- ========================================
CREATE TABLE Warehouse.StockItemTransactions
    FOR SYSTEM NAME WHSTKTMTRN (
    StockItemTransactionID FOR COLUMN STKTMTRND
        INTEGER NOT NULL,
    StockItemID FOR COLUMN STKITEMID
        INTEGER NOT NULL,
    TransactionTypeID FOR COLUMN TRNTYPID
        INTEGER NOT NULL,
    CustomerID FOR COLUMN CUSTOMERID
        INTEGER ,
    InvoiceID FOR COLUMN INVOICEID
        INTEGER ,
    SupplierID FOR COLUMN SUPPLIERID
        INTEGER ,
    PurchaseOrderID FOR COLUMN PRCHSRDD
        INTEGER ,
    TransactionOccurredWhen FOR COLUMN TRNCCRRDWH
        TIMESTAMP NOT NULL,
    Quantity FOR COLUMN QUANTITY
        DECIMAL(18, 3) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    LastEditedWhen FOR COLUMN LASTEDTWHN
        TIMESTAMP NOT NULL,
    ,CONSTRAINT PK_Warehouse_StockItemTransactions PRIMARY KEY (StockItemTransactionID)
);

-- Field labels (system names)
LABEL ON COLUMN Warehouse.StockItemTransactions.StockItemTransactionID IS 'StockItemTransactionID';
LABEL ON COLUMN Warehouse.StockItemTransactions.StockItemID IS 'StockItemID';
LABEL ON COLUMN Warehouse.StockItemTransactions.TransactionTypeID IS 'TransactionTypeID';
LABEL ON COLUMN Warehouse.StockItemTransactions.CustomerID IS 'CustomerID';
LABEL ON COLUMN Warehouse.StockItemTransactions.InvoiceID IS 'InvoiceID';
LABEL ON COLUMN Warehouse.StockItemTransactions.SupplierID IS 'SupplierID';
LABEL ON COLUMN Warehouse.StockItemTransactions.PurchaseOrderID IS 'PurchaseOrderID';
LABEL ON COLUMN Warehouse.StockItemTransactions.TransactionOccurredWhen IS 'TransactionOccurredWhen';
LABEL ON COLUMN Warehouse.StockItemTransactions.Quantity IS 'Quantity';
LABEL ON COLUMN Warehouse.StockItemTransactions.LastEditedBy IS 'LastEditedBy';
LABEL ON COLUMN Warehouse.StockItemTransactions.LastEditedWhen IS 'LastEditedWhen';

LABEL ON TABLE Warehouse.StockItemTransactions IS 'StockItemTransactions';
