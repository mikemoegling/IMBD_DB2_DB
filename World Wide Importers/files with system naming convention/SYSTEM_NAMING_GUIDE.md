# IBM i System Naming Convention Guide

## Overview

IBM i DB2 supports **dual naming conventions** that allow both modern SQL naming and traditional system naming to coexist. This conversion includes both:

1. **SQL Naming** - Long, descriptive names (schema.table, ColumnName)
2. **System Naming** - 10-character limits (library/file, FIELDNAME)

## File Structure

### DDL Format
Each table definition includes:

```sql
CREATE TABLE Schema.TableName
    FOR SYSTEM NAME SYSTBLNAM (
    LongColumnName FOR COLUMN SYSCOLNAM
        DATATYPE constraints,
    AnotherColumn FOR COLUMN ANOTHRCOL
        DATATYPE constraints
);

LABEL ON COLUMN Schema.TableName.LongColumnName IS 'Description';
LABEL ON TABLE Schema.TableName IS 'Table description';
```

### Key Components

1. **FOR SYSTEM NAME** - Defines the 10-character system object name
2. **FOR COLUMN** - Defines the 10-character field name
3. **LABEL ON** - Provides text descriptions visible in system tools

## Naming Convention Rules Applied

### Table System Names (10 characters max)

Format: `[Schema_Prefix][Table_Abbreviation]`

**Schema Prefixes:**
- `WH` - Warehouse
- `AP` - Application  
- `PU` - Purchasing
- `SL` - Sales

**Examples:**
| SQL Name | System Name | Breakdown |
|----------|-------------|-----------|
| Warehouse.Colors | WHCOLORS | WH + COLORS |
| Warehouse.PackageTypes | WHPKGTYPS | WH + PKGTYPS (Package→PKG, Types→TYPS) |
| Application.People | APPOPLE | AP + POPLE (People→POPLE) |
| Sales.Customers | SLCUSTOMERS | SL + CUSTOMERS (fits in 10) |
| Purchasing.Suppliers | PUSUPLS | PU + SUPLS (Suppliers→SUPLS) |

### Column System Names (10 characters max)

The conversion uses intelligent abbreviation rules:

#### Common Abbreviations Applied

| Full Word | Abbreviation | Example |
|-----------|--------------|---------|
| ID | ID | CustomerID → CUSTOMERID |
| Number | NBR | PhoneNumber → PHONENBR |
| Name | NAM | CustomerName → CUSTNAM |
| Description | DESC | ItemDescription → ITEMDESC |
| Address | ADDR | DeliveryAddress → DELVADDR |
| Line | LN | AddressLine1 → ADDRLN1 |
| Date | DT | OrderDate → ORDERDT |
| Time | TM | RecordedTime → RCDTM |
| Code | CD | PostalCode → POSTCD |
| Type | TYP | PackageType → PKGTYP |
| Category | CAT | CustomerCategory → CUSTCAT |
| Amount | AMT | TotalAmount → TOTALAMT |
| Quantity | QTY | OrderQuantity → ORDERQTY |
| Price | PRC | UnitPrice → UNITPRC |
| Customer | CUST | CustomerID → CUSTID |
| Supplier | SUPL | SupplierName → SUPLNAM |
| Employee | EMP | EmployeeID → EMPID |
| Person | PRSN | PersonID → PRSNID |
| Account | ACCT | AccountNumber → ACCTNBR |
| Transaction | TRN | TransactionID → TRNID |
| Order | ORD | OrderID → ORDID |
| Invoice | INV | InvoiceID → INVID |
| Payment | PMT | PaymentDate → PMTDT |
| Delivery | DELV | DeliveryMethod → DELVMTHD |
| Postal | POST | PostalCode → POSTCD |
| Email | EML | EmailAddress → EMLADDR |
| Phone | PHN | PhoneNumber → PHNNBR |
| Internal | INT | InternalComments → INTCMT |
| External | EXT | ExternalID → EXTID |
| Primary | PRM | PrimaryContact → PRMCNTCT |
| Alternate | ALT | AlternateContact → ALTCNTCT |
| Reference | REF | SupplierReference → SUPLREF |
| Recorded | RCD | RecordedWhen → RCDWHEN |
| Edited | EDT | LastEditedBy → LASTEDTBY |
| Valid | VLD | ValidFrom → VLDFROM |
| Temperature | TEMP | ColdRoomTemperature → CLDRMTEMP |
| Sensor | SENS | SensorNumber → SENSNBR |
| Stock | STK | StockItem → STKITM |
| Package | PKG | PackageType → PKGTYP |
| Group | GRP | StockGroup → STKGRP |
| Method | MTHD | DeliveryMethod → DELVMTHD |
| Location | LOC | DeliveryLocation → DELVLOC |

#### Abbreviation Strategy

When a column name exceeds 10 characters:

1. **Apply common abbreviations** (see table above)
2. **Remove vowels** from non-critical parts (keeping first character)
3. **Truncate** as last resort

**Examples:**

| SQL Column Name | System Name | Strategy |
|-----------------|-------------|----------|
| ColorID | COLORID | Already ≤10 |
| ColorName | COLORNAME | Already ≤10 |
| LastEditedBy | LASTEDTBY | Edited→EDT, By preserved |
| PrimaryContactPersonID | PRMCNTCTPR | Primary→PRM, Contact→CNTCT, Person→PR |
| AlternateContactPersonID | ALTCNTCTPR | Alternate→ALT, Contact→CNTCT, Person→PR |
| DeliveryAddressLine1 | DLVDDRLN1 | Delivery→DLV, Address→ADDR, Line→LN |
| StandardDiscountPercentage | STDDSCPRCN | Standard→STD, Discount→DSC, Percentage→PRCN |
| SupplierCategoryID | SUPLCATID | Supplier→SUPL, Category→CAT |
| BankAccountNumber | BNKACCTNBR | Bank→BNK, Account→ACCT, Number→NBR |
| InternalComments | INTCMT | Internal→INT, Comments→CMT |
| ColdRoomTemperatureID | CLDRMTMPID | Cold→CLD, Room→RM, Temperature→TMP |

## Using the Generated DDL

### Querying with SQL Naming

```sql
-- Standard SQL naming (recommended for applications)
SELECT ColorID, ColorName 
FROM Warehouse.Colors
WHERE ColorID = 1;

-- Works with long, readable names
SELECT CustomerName, CreditLimit, AccountOpenedDate
FROM Sales.Customers
WHERE IsOnCreditHold = 0;
```

### Querying with System Naming

```sql
-- System naming (compatible with legacy tools)
-- Note: Use SET CURRENT SCHEMA or library list
SELECT COLORID, COLORNAME
FROM WAREHOUSE/WHCOLORS
WHERE COLORID = 1;

-- Field names are uppercase, max 10 chars
SELECT CUSTNAM, CRDTLIMIT, ACCTOPNDT
FROM SALES/SLCUSTOMERS
WHERE ISNCRDTHLD = 0;
```

### Switching Between Naming Modes

```sql
-- Use SQL naming
SET CURRENT SCHEMA = WAREHOUSE;
SELECT * FROM Colors;

-- View system names
SELECT SYSTEM_TABLE_NAME, SYSTEM_COLUMN_NAME, COLUMN_NAME
FROM QSYS2.SYSCOLUMNS
WHERE TABLE_SCHEMA = 'WAREHOUSE' 
  AND TABLE_NAME = 'COLORS';
```

## Viewing System Names

### Check Table System Names

```sql
SELECT 
    TABLE_SCHEMA,
    TABLE_NAME,
    SYSTEM_TABLE_NAME,
    SYSTEM_TABLE_SCHEMA
FROM QSYS2.SYSTABLES
WHERE TABLE_SCHEMA IN ('WAREHOUSE', 'APPLICATION', 'PURCHASING', 'SALES')
ORDER BY TABLE_SCHEMA, TABLE_NAME;
```

### Check Column System Names

```sql
SELECT 
    TABLE_NAME,
    COLUMN_NAME,
    SYSTEM_COLUMN_NAME,
    ORDINAL_POSITION,
    DATA_TYPE
FROM QSYS2.SYSCOLUMNS
WHERE TABLE_SCHEMA = 'WAREHOUSE'
  AND TABLE_NAME = 'COLORS'
ORDER BY ORDINAL_POSITION;
```

### View Labels

```sql
-- Column labels
SELECT 
    COLUMN_NAME,
    SYSTEM_COLUMN_NAME,
    COLUMN_TEXT as LABEL
FROM QSYS2.SYSCOLUMNS
WHERE TABLE_SCHEMA = 'WAREHOUSE'
  AND TABLE_NAME = 'COLORS';

-- Table label
SELECT 
    TABLE_NAME,
    TABLE_TEXT as LABEL
FROM QSYS2.SYSTABLES
WHERE TABLE_SCHEMA = 'WAREHOUSE'
  AND TABLE_NAME = 'COLORS';
```

## Label Usage

Labels appear in:
- IBM Navigator for i
- System i Access Client Solutions (ACS)
- Query/400 and Query Manager
- RPG program field descriptions
- DSPFFD (Display File Field Description)
- WRKOBJPDM and similar commands

**Example:**
```sql
LABEL ON COLUMN Warehouse.Colors.ColorID IS 'ColorID';
LABEL ON COLUMN Warehouse.Colors.ColorName IS 'ColorName';
LABEL ON TABLE Warehouse.Colors IS 'Colors';
```

These labels help users understand what each field contains when viewing data through system tools.

## Best Practices

### 1. Use SQL Naming in Applications
Modern applications should use SQL naming for clarity:
```sql
-- Good: Clear and readable
SELECT CustomerName, CreditLimit 
FROM Sales.Customers
WHERE IsOnCreditHold = 0;
```

### 2. System Naming for Legacy Integration
Use system naming when interfacing with:
- RPG programs
- CL programs  
- Legacy query tools
- ODBC/JDBC drivers configured for system naming

### 3. Understand Field Name Mapping
Always document the mapping between SQL and system names:
```sql
-- Create a reference view
CREATE VIEW WAREHOUSE.COLORS_XREF AS
SELECT 
    'ColorID' as SQL_NAME, 
    'COLORID' as SYSTEM_NAME,
    'Color identifier' as DESCRIPTION
FROM SYSIBM.SYSDUMMY1
UNION ALL
SELECT 'ColorName', 'COLORNAME', 'Color name'
FROM SYSIBM.SYSDUMMY1;
```

### 4. Consistent Abbreviations
The conversion uses consistent abbreviations. Document any custom changes:
- ID always stays ID
- Number always becomes NBR
- Name always becomes NAM
- Date always becomes DT
- etc.

## Conversion Reference Tables

### All Table Mappings

| Schema | SQL Table Name | System Table Name |
|--------|---------------|-------------------|
| Warehouse | Colors | WHCOLORS |
| Warehouse | Colors_Archive | WHCLRS_RCH |
| Warehouse | PackageTypes | WHPKGTYPS |
| Warehouse | PackageTypes_Archive | WHPKGTYPS_ |
| Warehouse | StockGroups | WHSTKGRPS |
| Warehouse | StockGroups_Archive | WHSTKGRPS_ |
| Warehouse | StockItems | WHSTKITEMS |
| Warehouse | StockItems_Archive | WHSTKITMS_ |
| Warehouse | ColdRoomTemperatures | WHCLDRMTMP |
| Application | People | APPOPLE |
| Application | People_Archive | APPOPLE_RC |
| Application | Cities | APCITIES |
| Application | Cities_Archive | APCITIES_A |
| Application | StateProvinces | APSTPRV |
| Application | Countries | APCTRS |
| Purchasing | Suppliers | PUSUPLS |
| Sales | Customers | SLCUSTOMERS |

(For complete list, query the generated tables)

### Common Column Patterns

| Pattern | SQL Name | System Name |
|---------|----------|-------------|
| ID columns | TableNameID | TBLNAMID |
| Name columns | TableNameName | TBLNAMNAM |
| Date columns | SomethingDate | SMTHNGDT |
| Number columns | SomethingNumber | SMTHNGNBR |
| Code columns | SomethingCode | SMTHNGCD |
| Address Line 1 | SomethingAddressLine1 | SMTHNGALN1 |
| Valid From | ValidFrom | VALIDFROM |
| Valid To | ValidTo | VALIDTO |
| Last Edited By | LastEditedBy | LASTEDTBY |

## Troubleshooting

### Issue: "System name already exists"
**Cause:** Two different SQL objects generated the same 10-char system name  
**Solution:** Manually adjust FOR SYSTEM NAME to make unique

### Issue: "Cannot use system naming syntax"
**Cause:** Connection configured for SQL naming only  
**Solution:** Change connection properties or use SQL naming

### Issue: "Field names don't match legacy programs"
**Cause:** Generated system names differ from expected names  
**Solution:** Use FOR COLUMN to specify exact legacy field names

### Issue: "Labels not appearing"
**Cause:** LABEL ON statements not executed  
**Solution:** Ensure LABEL ON statements run after table creation

## Migration Tips

1. **Test Both Naming Modes:** Verify queries work in both SQL and system naming
2. **Document Mappings:** Keep a reference of SQL ↔ System name mappings
3. **Update Programs:** Update RPG/COBOL programs to use new system names
4. **Verify Labels:** Check labels appear correctly in Navigator for i
5. **Plan Dependencies:** Update in order: tables, views, programs, procedures

## Additional Resources

- IBM i SQL Reference: System vs SQL naming
- DB2 for i SQL Programming Guide
- IBM Navigator for i documentation
- System i Access Client Solutions guide

---

**Remember:** The dual naming approach allows modern SQL applications and legacy system programs to coexist while accessing the same data!
