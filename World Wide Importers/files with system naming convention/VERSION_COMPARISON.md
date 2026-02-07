# DDL Version Comparison

## Two Versions Provided

You now have **two versions** of the converted DDL scripts:

### 1. Standard SQL Naming Version
**File:** `WideWorldImporters_DB2_DDL.sql`

**Best For:**
- Modern applications using JDBC/ODBC with SQL naming
- New development projects
- When you don't need system naming compatibility
- Simpler, more readable DDL

**Sample:**
```sql
CREATE TABLE Warehouse.Colors (
    ColorID INTEGER NOT NULL,
    ColorName VARCHAR(20) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    CONSTRAINT PK_Warehouse_Colors PRIMARY KEY (ColorID)
);
```

**Advantages:**
- Cleaner, simpler syntax
- No system name constraints
- Easier to read and maintain
- Standard SQL compatible

---

### 2. IBM i System Naming Version  
**File:** `WideWorldImporters_DB2_DDL_SystemNaming.sql`

**Best For:**
- IBM i environments with legacy RPG/COBOL programs
- When you need system library/file compatibility
- Integration with IBM i system tools (Navigator, Query/400)
- Mixed modern + legacy environments

**Sample:**
```sql
CREATE TABLE Warehouse.Colors
    FOR SYSTEM NAME WHCOLORS (
    ColorID FOR COLUMN COLORID
        INTEGER NOT NULL,
    ColorName FOR COLUMN COLORNAME
        VARCHAR(20) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    CONSTRAINT PK_Warehouse_Colors PRIMARY KEY (ColorID)
);

LABEL ON COLUMN Warehouse.Colors.ColorID IS 'ColorID';
LABEL ON COLUMN Warehouse.Colors.ColorName IS 'ColorName';
LABEL ON COLUMN Warehouse.Colors.LastEditedBy IS 'LastEditedBy';
LABEL ON TABLE Warehouse.Colors IS 'Colors';
```

**Advantages:**
- Full IBM i compatibility
- Works with both SQL and system naming
- Labels visible in IBM i tools
- Legacy program integration
- 10-character system names for fields/files

---

## Side-by-Side Comparison

### Table Creation

#### Standard Version
```sql
CREATE TABLE Warehouse.PackageTypes (
    PackageTypeID INTEGER NOT NULL,
    PackageTypeName VARCHAR(50) NOT NULL,
    LastEditedBy INTEGER NOT NULL,
    CONSTRAINT PK_Warehouse_PackageTypes PRIMARY KEY (PackageTypeID)
);
```

#### System Naming Version
```sql
CREATE TABLE Warehouse.PackageTypes
    FOR SYSTEM NAME WHPKGTYPS (
    PackageTypeID FOR COLUMN PKGTYPID
        INTEGER NOT NULL,
    PackageTypeName FOR COLUMN PKGTYPNAM
        VARCHAR(50) NOT NULL,
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    CONSTRAINT PK_Warehouse_PackageTypes PRIMARY KEY (PackageTypeID)
);

LABEL ON COLUMN Warehouse.PackageTypes.PackageTypeID IS 'PackageTypeID';
LABEL ON COLUMN Warehouse.PackageTypes.PackageTypeName IS 'PackageTypeName';
LABEL ON COLUMN Warehouse.PackageTypes.LastEditedBy IS 'LastEditedBy';
LABEL ON TABLE Warehouse.PackageTypes IS 'PackageTypes';
```

### Complex Table Example

#### Standard Version
```sql
CREATE TABLE Application.People (
    PersonID INTEGER NOT NULL,
    FullName VARCHAR(50) NOT NULL,
    PreferredName VARCHAR(50) NOT NULL,
    IsPermittedToLogon SMALLINT NOT NULL,
    LogonName VARCHAR(50),
    PhoneNumber VARCHAR(20),
    EmailAddress VARCHAR(256),
    LastEditedBy INTEGER NOT NULL,
    CONSTRAINT PK_Application_People PRIMARY KEY (PersonID)
);
```

#### System Naming Version
```sql
CREATE TABLE Application.People
    FOR SYSTEM NAME APPOPLE (
    PersonID FOR COLUMN PERSONID
        INTEGER NOT NULL,
    FullName FOR COLUMN FULLNAME
        VARCHAR(50) NOT NULL,
    PreferredName FOR COLUMN PREFERNAME
        VARCHAR(50) NOT NULL,
    IsPermittedToLogon FOR COLUMN ISPRMTTLGN
        SMALLINT NOT NULL,
    LogonName FOR COLUMN LOGONNAME
        VARCHAR(50),
    PhoneNumber FOR COLUMN PHONENBR
        VARCHAR(20),
    EmailAddress FOR COLUMN EMAILADDR
        VARCHAR(256),
    LastEditedBy FOR COLUMN LASTEDTBY
        INTEGER NOT NULL,
    CONSTRAINT PK_Application_People PRIMARY KEY (PersonID)
);

LABEL ON COLUMN Application.People.PersonID IS 'PersonID';
LABEL ON COLUMN Application.People.FullName IS 'FullName';
LABEL ON COLUMN Application.People.PreferredName IS 'PreferredName';
LABEL ON COLUMN Application.People.IsPermittedToLogon IS 'IsPermittedToLogon';
LABEL ON COLUMN Application.People.LogonName IS 'LogonName';
LABEL ON COLUMN Application.People.PhoneNumber IS 'PhoneNumber';
LABEL ON COLUMN Application.People.EmailAddress IS 'EmailAddress';
LABEL ON COLUMN Application.People.LastEditedBy IS 'LastEditedBy';
LABEL ON TABLE Application.People IS 'People';
```

### Sequence Creation

#### Standard Version
```sql
CREATE SEQUENCE Warehouse.ColdRoomTemperatures_ColdRoomTemperatureID_SEQ 
    START WITH 1 INCREMENT BY 1;
    
ALTER TABLE Warehouse.ColdRoomTemperatures 
    ALTER COLUMN ColdRoomTemperatureID
    SET DEFAULT NEXT VALUE FOR Warehouse.ColdRoomTemperatures_ColdRoomTemperatureID_SEQ;
```

#### System Naming Version
```sql
CREATE SEQUENCE Warehouse.ColdRoomTemperatures_ColdRoomTemperatureID_SEQ
    FOR SYSTEM NAME CLDRMTMPS_
    START WITH 1 INCREMENT BY 1;
    
ALTER TABLE Warehouse.ColdRoomTemperatures 
    ALTER COLUMN ColdRoomTemperatureID
    SET DEFAULT NEXT VALUE FOR Warehouse.ColdRoomTemperatures_ColdRoomTemperatureID_SEQ;
```

---

## Which Version Should You Use?

### Use Standard Version If:
- ✅ Pure SQL application (Java, .NET, Python, etc.)
- ✅ No IBM i legacy programs
- ✅ No need for system library/file compatibility
- ✅ Prefer simpler DDL
- ✅ Don't use IBM i Navigator for i or Query/400

### Use System Naming Version If:
- ✅ IBM i environment with RPG, COBOL, or CL programs
- ✅ Need to integrate with legacy systems
- ✅ Want to use IBM i system tools (Navigator, Query/400)
- ✅ Need 10-character field names for compatibility
- ✅ Want labels visible in system displays
- ✅ Need both modern SQL and legacy system access
- ✅ Following IBM i best practices

### Can You Use Both?
**No.** Pick ONE version and use it consistently. You cannot mix approaches on the same database.

---

## Query Syntax Differences

### Standard Version Queries
```sql
-- SQL naming only
SELECT ColorID, ColorName
FROM Warehouse.Colors
WHERE ColorID = 1;

SELECT CustomerName, CreditLimit
FROM Sales.Customers
WHERE IsOnCreditHold = 0;
```

### System Naming Version Queries

**Option 1: SQL Naming (Recommended)**
```sql
-- Same as standard version - long names
SELECT ColorID, ColorName
FROM Warehouse.Colors
WHERE ColorID = 1;

SELECT CustomerName, CreditLimit
FROM Sales.Customers
WHERE IsOnCreditHold = 0;
```

**Option 2: System Naming (Legacy)**
```sql
-- Uses system names - 10 char limits
SELECT COLORID, COLORNAME
FROM WAREHOUSE/WHCOLORS
WHERE COLORID = 1;

SELECT CUSTNAM, CRDTLIMIT
FROM SALES/SLCUSTOMERS
WHERE ISNCRDTHLD = 0;
```

---

## File Size Comparison

| Metric | Standard Version | System Naming Version |
|--------|-----------------|----------------------|
| File Size | ~893 lines | ~2,216 lines |
| Tables | ~25 tables | ~25 tables |
| Additional Elements | None | FOR SYSTEM NAME clauses, LABEL ON statements |
| Readability | Higher | Lower (more verbose) |
| IBM i Compatibility | Good | Excellent |

---

## Deployment Differences

### Standard Version
1. Create schemas
2. Run DDL script
3. Add foreign keys (if needed)
4. Load data
5. Done

### System Naming Version
1. Create schemas
2. Run DDL script (includes FOR SYSTEM NAME, LABEL ON)
3. Add foreign keys (if needed)
4. Load data
5. Verify system names with `DSPFFD`
6. Verify labels in Navigator for i
7. Done

---

## Recommendation

### For Most Users: **System Naming Version**
Even if you don't have legacy programs *now*, the system naming version:
- Provides future compatibility
- Makes data accessible via all IBM i tools
- Adds no runtime overhead
- Follows IBM i best practices
- Costs nothing extra

The only downside is slightly more verbose DDL, which you only write once.

### For Pure SQL Environments: **Standard Version**
If you're certain you'll never need:
- IBM i system tools
- RPG/COBOL integration  
- 10-character field names
- System library access

Then the standard version is simpler.

---

## Documentation Files

Both versions share the same guides:
- `CONVERSION_GUIDE.md` - Conversion details, manual steps
- `CONVERSION_EXAMPLES.md` - Side-by-side examples
- `DEPLOYMENT_CHECKLIST.md` - Deployment steps

Additional for System Naming:
- `SYSTEM_NAMING_GUIDE.md` - System naming details, abbreviations, usage

---

## Summary

| Feature | Standard | System Naming |
|---------|----------|---------------|
| SQL naming support | ✅ Yes | ✅ Yes |
| System naming support | ❌ No | ✅ Yes |
| 10-char field names | ❌ No | ✅ Yes |
| Labels in tools | ❌ No | ✅ Yes |
| Legacy compatibility | ⚠️ Limited | ✅ Full |
| DDL simplicity | ✅ Simple | ⚠️ Verbose |
| File size | ✅ Smaller | ⚠️ Larger |
| IBM i best practice | ⚠️ OK | ✅ Recommended |

**Bottom Line:** For IBM i deployments, use the **System Naming Version** unless you have a specific reason not to.
