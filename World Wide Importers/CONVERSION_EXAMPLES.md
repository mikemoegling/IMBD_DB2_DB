# Conversion Examples: SQL Server to IBM i DB2

This document shows side-by-side comparisons of the original SQL Server DDL and the converted DB2 DDL for several representative tables.

---

## Example 1: Simple Table with Temporal Versioning

### SQL Server DDL
```sql
CREATE TABLE [Warehouse].[Colors](
    [ColorID] [int] NOT NULL,
    [ColorName] [nvarchar](20) NOT NULL,
    [LastEditedBy] [int] NOT NULL,
    [ValidFrom] [datetime2](7) GENERATED ALWAYS AS ROW START NOT NULL,
    [ValidTo] [datetime2](7) GENERATED ALWAYS AS ROW END NOT NULL,
 CONSTRAINT [PK_Warehouse_Colors] PRIMARY KEY CLUSTERED 
(
    [ColorID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, 
      IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, 
      ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) 
ON [USERDATA],
 CONSTRAINT [UQ_Warehouse_Colors_ColorName] UNIQUE NONCLUSTERED 
(
    [ColorName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, 
      IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, 
      ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) 
ON [USERDATA],
    PERIOD FOR SYSTEM_TIME ([ValidFrom], [ValidTo])
) ON [USERDATA]
WITH
(
SYSTEM_VERSIONING = ON (HISTORY_TABLE = [Warehouse].[Colors_Archive])
)
GO
```

### IBM i DB2 DDL
```sql
-- ========================================
-- Table: Warehouse.Colors
-- ========================================
CREATE TABLE Warehouse.Colors (
    ColorID INTEGER NOT NULL,
    ColorName VARCHAR(20) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    CONSTRAINT PK_Warehouse_Colors PRIMARY KEY (ColorID)
);

ALTER TABLE Warehouse.Colors 
    ADD CONSTRAINT UQ_Warehouse_Colors_ColorName 
    UNIQUE (ColorName);
```

### Key Changes
- `[int]` → `INTEGER`
- `[nvarchar](20)` → `VARCHAR(20)`
- `[datetime2](7)` temporal columns removed (need manual trigger implementation)
- Simplified constraint syntax (removed SQL Server-specific options)
- SYSTEM_VERSIONING removed (implement with triggers if needed)

---

## Example 2: Table with IDENTITY Column

### SQL Server DDL
```sql
CREATE TABLE [Warehouse].[ColdRoomTemperatures]
(
    [ColdRoomTemperatureID] [bigint] IDENTITY(1,1) NOT NULL,
    [ColdRoomSensorNumber] [int] NOT NULL,
    [RecordedWhen] [datetime2](7) NOT NULL,
    [Temperature] [decimal](10, 2) NOT NULL,
    [ValidFrom] [datetime2](7) GENERATED ALWAYS AS ROW START NOT NULL,
    [ValidTo] [datetime2](7) GENERATED ALWAYS AS ROW END NOT NULL,
    PERIOD FOR SYSTEM_TIME ([ValidFrom], [ValidTo]),

INDEX [IX_Warehouse_ColdRoomTemperatures_ColdRoomSensorNumber] NONCLUSTERED 
(
    [ColdRoomSensorNumber] ASC
),
 CONSTRAINT [PK_Warehouse_ColdRoomTemperatures] PRIMARY KEY NONCLUSTERED 
(
    [ColdRoomTemperatureID] ASC
)
)WITH ( MEMORY_OPTIMIZED = ON , DURABILITY = SCHEMA_AND_DATA, 
        SYSTEM_VERSIONING = ON (HISTORY_TABLE = [Warehouse].[ColdRoomTemperatures_Archive]) )
GO
```

### IBM i DB2 DDL
```sql
-- ========================================
-- Table: Warehouse.ColdRoomTemperatures
-- ========================================
CREATE TABLE Warehouse.ColdRoomTemperatures (
    ColdRoomTemperatureID BIGINT NOT NULL,
    ColdRoomSensorNumber INTEGER NOT NULL,
    RecordedWhen TIMESTAMP NOT NULL,
    Temperature DECIMAL(10, 2) NOT NULL,
    CONSTRAINT PK_Warehouse_ColdRoomTemperatures 
        PRIMARY KEY (ColdRoomTemperatureID)
);

CREATE INDEX IX_Warehouse_ColdRoomTemperatures_ColdRoomSensorNumber 
    ON Warehouse.ColdRoomTemperatures (ColdRoomSensorNumber);

-- Sequence for auto-increment column ColdRoomTemperatureID
CREATE SEQUENCE Warehouse.ColdRoomTemperatures_ColdRoomTemperatureID_SEQ 
    START WITH 1 INCREMENT BY 1;
    
ALTER TABLE Warehouse.ColdRoomTemperatures 
    ALTER COLUMN ColdRoomTemperatureID
    SET DEFAULT NEXT VALUE FOR Warehouse.ColdRoomTemperatures_ColdRoomTemperatureID_SEQ;
```

### Key Changes
- `IDENTITY(1,1)` → Sequence with DEFAULT NEXT VALUE
- `[bigint]` → `BIGINT`
- `[decimal](10, 2)` → `DECIMAL(10, 2)`
- Index created as separate statement
- MEMORY_OPTIMIZED removed (becomes regular table)
- Temporal columns removed

---

## Example 3: Table with Computed Columns

### SQL Server DDL
```sql
CREATE TABLE [Application].[People](
    [PersonID] [int] NOT NULL,
    [FullName] [nvarchar](50) NOT NULL,
    [PreferredName] [nvarchar](50) NOT NULL,
    [SearchName] AS (concat([PreferredName],N' ',[FullName])) PERSISTED NOT NULL,
    [IsPermittedToLogon] [bit] NOT NULL,
    [LogonName] [nvarchar](50) NULL,
    [IsExternalLogonProvider] [bit] NOT NULL,
    [HashedPassword] [varbinary](max) NULL,
    [IsSystemUser] [bit] NOT NULL,
    [IsEmployee] [bit] NOT NULL,
    [IsSalesperson] [bit] NOT NULL,
    [UserPreferences] [nvarchar](max) NULL,
    [PhoneNumber] [nvarchar](20) NULL,
    [FaxNumber] [nvarchar](20) NULL,
    [EmailAddress] [nvarchar](256) NULL,
    [Photo] [varbinary](max) NULL,
    [CustomFields] [nvarchar](max) NULL,
    [OtherLanguages] AS (json_query([CustomFields],N'$.OtherLanguages')),
    [LastEditedBy] [int] NOT NULL,
    [ValidFrom] [datetime2](7) GENERATED ALWAYS AS ROW START NOT NULL,
    [ValidTo] [datetime2](7) GENERATED ALWAYS AS ROW END NOT NULL,
 CONSTRAINT [PK_Application_People] PRIMARY KEY CLUSTERED 
(
    [PersonID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, 
      IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, 
      ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) 
ON [USERDATA],
    PERIOD FOR SYSTEM_TIME ([ValidFrom], [ValidTo])
) ON [USERDATA] TEXTIMAGE_ON [USERDATA]
WITH
(
SYSTEM_VERSIONING = ON (HISTORY_TABLE = [Application].[People_Archive])
)
GO
```

### IBM i DB2 DDL
```sql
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
    CONSTRAINT PK_Application_People PRIMARY KEY (PersonID)
);

-- Manual implementation needed for computed columns:
-- SearchName = PreferredName || ' ' || FullName
-- OtherLanguages = JSON_VALUE(CustomFields, '$.OtherLanguages')
```

### Key Changes
- `[bit]` → `SMALLINT` (use 0/1 values)
- `[varbinary](max)` → `BLOB(2G)`
- `[nvarchar](max)` → `CLOB(2G)`
- Computed columns removed (need manual implementation)
- Options for computed columns:
  1. Add as GENERATED ALWAYS columns
  2. Create trigger to populate
  3. Create view with computed expressions

---

## Example 4: Table with Spatial Data

### SQL Server DDL
```sql
CREATE TABLE [Application].[StateProvinces](
    [StateProvinceID] [int] NOT NULL,
    [StateProvinceCode] [nvarchar](5) NOT NULL,
    [StateProvinceName] [nvarchar](50) NOT NULL,
    [CountryID] [int] NOT NULL,
    [SalesTerritory] [nvarchar](50) NOT NULL,
    [Border] [geography] NULL,
    [LatestRecordedPopulation] [bigint] NULL,
    [LastEditedBy] [int] NOT NULL,
    [ValidFrom] [datetime2](7) GENERATED ALWAYS AS ROW START NOT NULL,
    [ValidTo] [datetime2](7) GENERATED ALWAYS AS ROW END NOT NULL,
 CONSTRAINT [PK_Application_StateProvinces] PRIMARY KEY CLUSTERED 
(
    [StateProvinceID] ASC
)WITH (...) ON [USERDATA],
 CONSTRAINT [UQ_Application_StateProvinces_StateProvinceName] UNIQUE NONCLUSTERED 
(
    [StateProvinceName] ASC
)WITH (...) ON [USERDATA],
    PERIOD FOR SYSTEM_TIME ([ValidFrom], [ValidTo])
) ON [USERDATA] TEXTIMAGE_ON [USERDATA]
WITH
(
SYSTEM_VERSIONING = ON (HISTORY_TABLE = [Application].[StateProvinces_Archive])
)
GO
```

### IBM i DB2 DDL
```sql
-- ========================================
-- Table: Application.StateProvinces
-- ========================================
CREATE TABLE Application.StateProvinces (
    StateProvinceID INTEGER NOT NULL,
    StateProvinceCode VARCHAR(5) NOT NULL,
    StateProvinceName VARCHAR(50) NOT NULL,
    CountryID INTEGER NOT NULL,
    SalesTerritory VARCHAR(50) NOT NULL,
    Border CLOB(2G),  -- Consider converting to ST_GEOMETRY with DB2 Spatial Extender
    LatestRecordedPopulation BIGINT,
    LastEditedBy INTEGER NOT NULL,
    CONSTRAINT PK_Application_StateProvinces 
        PRIMARY KEY (StateProvinceID)
);

ALTER TABLE Application.StateProvinces 
    ADD CONSTRAINT UQ_Application_StateProvinces_StateProvinceName 
    UNIQUE (StateProvinceName);

-- Note: For proper spatial support, consider:
-- 1. Install DB2 Spatial Extender
-- 2. ALTER TABLE Application.StateProvinces 
--    ALTER COLUMN Border SET DATA TYPE ST_GEOMETRY;
-- 3. Load spatial data using ST_GeomFromText() or similar
```

### Key Changes
- `[geography]` → `CLOB(2G)` (temporary - should use DB2 Spatial Extender)
- `[bigint]` → `BIGINT`
- NULL vs NOT NULL preserved
- For production, convert to proper spatial types

---

## Data Type Conversion Summary

| SQL Server | DB2 | Notes |
|-----------|-----|-------|
| INT | INTEGER | |
| BIGINT | BIGINT | |
| BIT | SMALLINT | Use 0/1 |
| NVARCHAR(n) | VARCHAR(n) | |
| NVARCHAR(MAX) | CLOB(2G) | |
| VARBINARY(MAX) | BLOB(2G) | |
| DATETIME2(7) | TIMESTAMP | |
| DECIMAL(p,s) | DECIMAL(p,s) | |
| GEOGRAPHY | CLOB or ST_GEOMETRY | Use Spatial Extender |
| IDENTITY(1,1) | Sequence + DEFAULT | |

---

## Next Steps

1. Review the full DDL in `WideWorldImporters_DB2_DDL.sql`
2. Read the `CONVERSION_GUIDE.md` for detailed implementation notes
3. Test table creation in development environment
4. Implement temporal triggers if needed
5. Add computed columns using preferred method
6. Convert spatial data to DB2 Spatial Extender
7. Add foreign keys
8. Migrate and test data
