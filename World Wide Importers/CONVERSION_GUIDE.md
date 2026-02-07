# MS SQL Server to IBM i DB2 DDL Conversion Guide

## Conversion Summary

**Source:** WideWorldImporters MS SQL Server Database  
**Target:** IBM i DB2  
**Conversion Date:** February 7, 2026  
**Output File:** WideWorldImporters_DB2_DDL.sql

## Overview

This document describes the conversion of the WideWorldImporters sample database from Microsoft SQL Server to IBM i DB2 format. The conversion handles the core table structures, data types, constraints, and indexes.

## What Was Converted Successfully

### 1. Data Types
All SQL Server data types have been mapped to DB2 equivalents:

| SQL Server Type | DB2 Type | Notes |
|----------------|----------|-------|
| INT | INTEGER | Direct mapping |
| BIGINT | BIGINT | Direct mapping |
| SMALLINT | SMALLINT | Direct mapping |
| BIT | SMALLINT | DB2 doesn't have BIT; use 0/1 values |
| NVARCHAR(n) | VARCHAR(n) | Unicode support in DB2 VARCHAR |
| NVARCHAR(MAX) | CLOB(2G) | Large text data |
| VARCHAR(n) | VARCHAR(n) | Direct mapping |
| VARCHAR(MAX) | CLOB(2G) | Large text data |
| VARBINARY(MAX) | BLOB(2G) | Binary large objects |
| DATETIME2(7) | TIMESTAMP | High-precision timestamps |
| DATETIME | TIMESTAMP | Direct mapping |
| DATE | DATE | Direct mapping |
| TIME | TIME | Direct mapping |
| DECIMAL(p,s) | DECIMAL(p,s) | Direct mapping |
| GEOGRAPHY | CLOB(2G) | Spatial data - see notes below |
| MONEY | DECIMAL(19,4) | Financial data |
| UNIQUEIDENTIFIER | CHAR(36) | GUIDs as strings |

### 2. Tables
All tables have been converted with:
- Proper schema qualification (e.g., Warehouse.Colors, Application.People)
- Column definitions with correct data types
- NOT NULL constraints preserved

### 3. Primary Keys
All PRIMARY KEY constraints converted:
- Maintained original constraint names
- Single and multi-column PKs supported
- Syntax: `CONSTRAINT PK_Name PRIMARY KEY (column)`

### 4. Unique Constraints
All UNIQUE constraints converted:
- Implemented as ALTER TABLE statements after table creation
- Original constraint names preserved
- Syntax: `ALTER TABLE schema.table ADD CONSTRAINT UQ_Name UNIQUE (column)`

### 5. Indexes
Regular indexes converted:
- Created as separate CREATE INDEX statements
- Index names preserved
- Syntax: `CREATE INDEX IX_Name ON schema.table (columns)`

### 6. Auto-Increment/Identity Columns
IDENTITY columns converted to DB2 sequence-based approach:
```sql
-- Sequence created for auto-increment
CREATE SEQUENCE schema.TableName_ColumnName_SEQ 
    START WITH 1 INCREMENT BY 1;

-- Default value set on column
ALTER TABLE schema.TableName ALTER COLUMN ColumnName
    SET DEFAULT NEXT VALUE FOR schema.TableName_ColumnName_SEQ;
```

## What Requires Manual Implementation

### 1. Temporal Tables (System Versioning)
**SQL Server Feature:** SYSTEM_VERSIONING with history tables  
**Status:** Not directly supported in IBM i DB2  
**Tables Affected:** Most tables have _Archive counterparts

**Manual Implementation Options:**
1. **Using Triggers:** Create BEFORE UPDATE and DELETE triggers to copy old data to archive tables
2. **Application Logic:** Handle versioning at the application layer
3. **DB2 Time Travel Query:** Use DB2 for i's temporal support (if available in your version)

**Example Trigger Approach:**
```sql
CREATE TRIGGER Warehouse.Colors_Archive_Trigger
    BEFORE UPDATE ON Warehouse.Colors
    FOR EACH ROW
BEGIN
    INSERT INTO Warehouse.Colors_Archive 
        (ColorID, ColorName, LastEditedBy, ValidFrom, ValidTo)
    VALUES 
        (OLD.ColorID, OLD.ColorName, OLD.LastEditedBy, 
         OLD.ValidFrom, CURRENT_TIMESTAMP);
END;
```

### 2. Computed Columns
**SQL Server Feature:** Computed columns with AS expression  
**Status:** Partially supported in DB2 as GENERATED ALWAYS

**Tables with Computed Columns:**
- Application.People: SearchName, OtherLanguages
- Warehouse.StockItems: Tags, SearchDetails
- Sales.Invoices: IsFinalized (appears in original)
- Application.Invoices: ConfirmedDeliveryTime, ConfirmedReceivedBy

**Manual Implementation Options:**

**Option 1: GENERATED ALWAYS (if expression is simple)**
```sql
ALTER TABLE Application.People 
    ADD COLUMN SearchName VARCHAR(101) 
    GENERATED ALWAYS AS (PreferredName || ' ' || FullName);
```

**Option 2: Triggers (for complex expressions)**
```sql
CREATE TRIGGER Application.People_Computed
    BEFORE INSERT OR UPDATE ON Application.People
    FOR EACH ROW
BEGIN
    SET NEW.SearchName = NEW.PreferredName || ' ' || NEW.FullName;
END;
```

**Option 3: Views**
Create views that include the computed columns:
```sql
CREATE VIEW Application.People_V AS
SELECT 
    PersonID,
    FullName,
    PreferredName,
    PreferredName || ' ' || FullName AS SearchName,
    -- ... other columns
FROM Application.People;
```

### 3. JSON Functions
**SQL Server Feature:** JSON_QUERY, JSON_VALUE  
**Status:** DB2 has JSON support but with different syntax

**Affected Columns:**
- Application.People.OtherLanguages uses JSON_QUERY
- Warehouse.StockItems.Tags uses JSON_QUERY

**DB2 Alternative:**
```sql
-- SQL Server: json_query([CustomFields], '$.Tags')
-- DB2 Alternative:
SELECT JSON_VALUE(CustomFields, '$.Tags') FROM ...
-- Or use JSON_TABLE for more complex queries
```

### 4. Spatial/Geographic Data
**SQL Server Type:** GEOGRAPHY  
**Current Conversion:** CLOB(2G)  
**Recommended:** DB2 Spatial Extender

**Tables with Spatial Data:**
- Application.StateProvinces.Border
- Application.Cities.Location
- Application.Countries.Border
- Purchasing.Suppliers.DeliveryLocation

**To Use DB2 Spatial:**
1. Install DB2 Spatial Extender
2. Convert CLOB columns to ST_GEOMETRY or appropriate spatial type
3. Reload spatial data using ST_GeomFromText() or similar functions

### 5. Foreign Key Constraints
**Status:** Not included in this conversion  
**Reason:** Would need complete view of all tables and relationships

**Next Steps:**
1. Review SQL Server foreign key definitions
2. Add FK constraints using:
```sql
ALTER TABLE schema.ChildTable
    ADD CONSTRAINT FK_Name
    FOREIGN KEY (ChildColumn)
    REFERENCES schema.ParentTable(ParentColumn);
```

### 6. Memory-Optimized Tables
**SQL Server Feature:** MEMORY_OPTIMIZED tables  
**Status:** Converted to regular tables  
**Affected:** Warehouse.ColdRoomTemperatures

**DB2 Alternative:**
- Use regular tables (as converted)
- Consider DB2 buffer pools for performance
- Index optimization may be needed

### 7. Full-Text Indexes
**SQL Server Feature:** Full-text search  
**Status:** Not converted  
**DB2 Alternative:** DB2 Text Search

### 8. Extended Properties
**SQL Server Feature:** sp_addextendedproperty for column/table descriptions  
**Status:** Not converted  
**DB2 Alternative:** COMMENT ON statements

**Example:**
```sql
COMMENT ON TABLE Warehouse.Colors IS 'Color lookup table';
COMMENT ON COLUMN Warehouse.Colors.ColorID IS 'Numeric ID for color';
```

## Post-Conversion Steps

### 1. Schema Creation
Create the required schemas before running the DDL:
```sql
CREATE SCHEMA Warehouse;
CREATE SCHEMA Application;
CREATE SCHEMA Purchasing;
CREATE SCHEMA Sales;
```

### 2. Review and Test
- Review all table definitions
- Test a sample table creation
- Verify data type mappings are appropriate for your data

### 3. Add Missing Elements
- Implement temporal table triggers (if needed)
- Add foreign key constraints
- Implement computed columns
- Convert spatial data properly
- Add comments/descriptions

### 4. Performance Tuning
- Review indexes for your query patterns
- Consider additional indexes
- Set up appropriate buffer pools
- Configure table spaces as needed

### 5. Data Migration
After DDL is finalized:
- Export data from SQL Server (BCP, SSIS, or similar)
- Transform data as needed (especially spatial, JSON)
- Import to DB2 (LOAD or INSERT)
- Verify data integrity

## Known Limitations

1. **Temporal Tables:** Manual trigger implementation required
2. **Computed Columns:** Need manual implementation or views
3. **JSON Functions:** Syntax differences between SQL Server and DB2
4. **Spatial Data:** Requires DB2 Spatial Extender for full functionality
5. **Memory-Optimized:** Converted to regular tables
6. **Collation:** DB2 collation settings may differ from SQL Server
7. **Case Sensitivity:** DB2 treats unquoted identifiers as uppercase

## Testing Checklist

- [ ] All schemas created
- [ ] All tables created successfully
- [ ] All primary keys working
- [ ] All unique constraints working
- [ ] All indexes created
- [ ] Identity/sequence columns increment properly
- [ ] Sample data loads correctly
- [ ] Temporal triggers tested (if implemented)
- [ ] Computed columns working (if implemented)
- [ ] Foreign keys added and tested
- [ ] Performance tested with sample queries

## Support and Resources

**IBM i DB2 Documentation:**
- IBM i SQL Reference
- DB2 for i SQL Programming Guide
- DB2 Spatial Extender Guide

**Tools:**
- IBM Data Studio for schema comparison
- IBM Navigator for i for administration
- SQL Performance Monitor for optimization

## Version History

- **v1.0 (2026-02-07):** Initial conversion from MS SQL Server DDL
  - Core tables, data types, PKs, unique constraints, indexes
  - Auto-increment via sequences
  - Spatial data as CLOB (needs conversion)
  - Temporal tables require manual implementation

---

**Questions or Issues?**  
Review this document and the generated DDL carefully. Test in a development environment before production deployment.
