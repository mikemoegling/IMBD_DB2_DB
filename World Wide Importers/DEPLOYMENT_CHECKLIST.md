# DB2 Deployment Checklist

## Pre-Deployment

### 1. Review Files
- [ ] Read `CONVERSION_GUIDE.md` thoroughly
- [ ] Review `CONVERSION_EXAMPLES.md` for understanding
- [ ] Examine `WideWorldImporters_DB2_DDL.sql` for completeness

### 2. Environment Setup
- [ ] Identify target IBM i system
- [ ] Verify DB2 version and capabilities
- [ ] Check available disk space
- [ ] Verify user permissions for DDL operations

### 3. Schema Planning
- [ ] Decide on schema names (keep as-is or modify?)
- [ ] Plan tablespace allocation
- [ ] Determine buffer pool configuration

## Schema Creation

```sql
-- Run these first
CREATE SCHEMA Warehouse;
CREATE SCHEMA Application;  
CREATE SCHEMA Purchasing;
CREATE SCHEMA Sales;
```

- [ ] Warehouse schema created
- [ ] Application schema created
- [ ] Purchasing schema created
- [ ] Sales schema created

## DDL Execution

### Test Environment First!
- [ ] Deploy to DEV environment first
- [ ] Test a subset of tables initially
- [ ] Verify syntax compatibility with your DB2 version

### Batch Processing
Consider breaking the DDL into batches:

**Batch 1: Simple Lookup Tables**
- Warehouse.Colors
- Warehouse.PackageTypes
- Warehouse.StockGroups
- Application.DeliveryMethods
- [ ] Batch 1 complete

**Batch 2: Reference Tables**
- Application.Countries
- Application.StateProvinces
- Application.Cities
- [ ] Batch 2 complete

**Batch 3: Master Tables**
- Application.People
- Purchasing.Suppliers
- Sales.Customers
- [ ] Batch 3 complete

**Batch 4: Transaction Tables**
- Warehouse.StockItems
- Warehouse.StockItemTransactions
- Sales.Invoices
- [ ] Batch 4 complete

## Post-DDL Tasks

### 1. Verify Table Creation
```sql
-- Check all tables created
SELECT TABLE_SCHEMA, TABLE_NAME, TABLE_TYPE
FROM QSYS2.SYSTABLES
WHERE TABLE_SCHEMA IN ('WAREHOUSE', 'APPLICATION', 'PURCHASING', 'SALES')
ORDER BY TABLE_SCHEMA, TABLE_NAME;
```
- [ ] All tables present
- [ ] No errors in system logs

### 2. Verify Constraints
```sql
-- Check primary keys
SELECT CONSTRAINT_SCHEMA, CONSTRAINT_NAME, TABLE_NAME
FROM QSYS2.SYSCST
WHERE CONSTRAINT_TYPE = 'PRIMARY KEY'
  AND CONSTRAINT_SCHEMA IN ('WAREHOUSE', 'APPLICATION', 'PURCHASING', 'SALES')
ORDER BY CONSTRAINT_SCHEMA, TABLE_NAME;

-- Check unique constraints  
SELECT CONSTRAINT_SCHEMA, CONSTRAINT_NAME, TABLE_NAME
FROM QSYS2.SYSCST
WHERE CONSTRAINT_TYPE = 'UNIQUE'
  AND CONSTRAINT_SCHEMA IN ('WAREHOUSE', 'APPLICATION', 'PURCHASING', 'SALES')
ORDER BY CONSTRAINT_SCHEMA, TABLE_NAME;
```
- [ ] All primary keys exist
- [ ] All unique constraints exist

### 3. Verify Indexes
```sql
-- Check indexes
SELECT INDEX_SCHEMA, INDEX_NAME, TABLE_NAME, COLUMN_NAMES
FROM QSYS2.SYSINDEXES
WHERE INDEX_SCHEMA IN ('WAREHOUSE', 'APPLICATION', 'PURCHASING', 'SALES')
ORDER BY INDEX_SCHEMA, TABLE_NAME, INDEX_NAME;
```
- [ ] All indexes created
- [ ] Performance indexes look correct

### 4. Verify Sequences
```sql
-- Check sequences (for IDENTITY columns)
SELECT SEQUENCE_SCHEMA, SEQUENCE_NAME, START_VALUE, INCREMENT
FROM QSYS2.SYSSEQUENCES
WHERE SEQUENCE_SCHEMA IN ('WAREHOUSE', 'APPLICATION', 'PURCHASING', 'SALES')
ORDER BY SEQUENCE_SCHEMA, SEQUENCE_NAME;
```
- [ ] All sequences exist
- [ ] Default values set on columns

## Optional Enhancements

### 1. Add Comments
```sql
-- Example
COMMENT ON TABLE Warehouse.Colors 
    IS 'Standard colors for stock items';
COMMENT ON COLUMN Warehouse.Colors.ColorID 
    IS 'Numeric identifier for color';
```
- [ ] Table comments added (if desired)
- [ ] Column comments added (if desired)

### 2. Implement Temporal Tables
For tables that had SYSTEM_VERSIONING, implement triggers:
- [ ] Warehouse.Colors (if needed)
- [ ] Warehouse.PackageTypes (if needed)
- [ ] Application.People (if needed)
- [ ] Other tables as required

### 3. Implement Computed Columns
Options: Triggers, GENERATED ALWAYS, or Views
- [ ] Application.People.SearchName
- [ ] Warehouse.StockItems.Tags
- [ ] Warehouse.StockItems.SearchDetails
- [ ] Sales.Invoices.IsFinalized (if present)

### 4. Convert Spatial Data
If using DB2 Spatial Extender:
- [ ] DB2 Spatial Extender installed
- [ ] Application.StateProvinces.Border converted
- [ ] Application.Cities.Location converted
- [ ] Application.Countries.Border converted
- [ ] Purchasing.Suppliers.DeliveryLocation converted

### 5. Add Foreign Keys
Review relationships and add FKs:
- [ ] List all FK relationships from SQL Server
- [ ] Create FK scripts
- [ ] Test FK constraints
- [ ] Deploy FK constraints

## Data Migration

### 1. Export from SQL Server
- [ ] Identify export method (BCP, SSIS, CSV, etc.)
- [ ] Export all tables to staging format
- [ ] Verify export completeness

### 2. Transform Data
- [ ] Convert BIT (0/1) for SMALLINT columns
- [ ] Transform temporal data if needed
- [ ] Convert spatial data to appropriate format
- [ ] Handle JSON fields if present

### 3. Import to DB2
- [ ] Choose import method (LOAD, INSERT, IMPORT)
- [ ] Load data in dependency order (parent before child)
- [ ] Verify row counts match
- [ ] Check for data errors

### 4. Post-Load Validation
```sql
-- Row count validation
SELECT TABLE_NAME, COUNT(*) as ROW_COUNT
FROM Warehouse.Colors
GROUP BY TABLE_NAME;
```
- [ ] Row counts match source
- [ ] Sample data looks correct
- [ ] Data types holding data correctly
- [ ] No truncation issues

## Performance Tuning

### 1. Statistics
```sql
-- Update statistics on all tables
CALL QSYS2.UPDATE_STATISTICS_ALL_SCHEMAS();
```
- [ ] Statistics updated

### 2. Additional Indexes
Based on query patterns:
- [ ] Identify slow queries
- [ ] Add performance indexes as needed
- [ ] Test index effectiveness

### 3. Buffer Pools
- [ ] Configure appropriate buffer pools
- [ ] Assign tables to buffer pools
- [ ] Monitor buffer pool hit ratios

## Testing

### 1. Functional Testing
- [ ] Test INSERT operations
- [ ] Test UPDATE operations  
- [ ] Test DELETE operations
- [ ] Test queries (SELECT)
- [ ] Test joins between tables
- [ ] Test constraints work properly

### 2. Performance Testing
- [ ] Run baseline queries
- [ ] Compare to SQL Server performance
- [ ] Identify and optimize slow queries

### 3. Integration Testing
- [ ] Test with application
- [ ] Verify all features work
- [ ] Check error handling

## Production Deployment

### 1. Final Checklist
- [ ] All testing complete and passed
- [ ] Backup and recovery plan in place
- [ ] Rollback plan documented
- [ ] Change control approved

### 2. Deployment Window
- [ ] Schedule deployment
- [ ] Communicate to stakeholders
- [ ] Deploy to production
- [ ] Verify deployment

### 3. Post-Deployment
- [ ] Smoke tests passed
- [ ] Application connected successfully
- [ ] Monitor for errors
- [ ] Update documentation

## Troubleshooting

### Common Issues and Solutions

**Issue: "Schema not found"**
- Solution: Create schemas first (see Schema Creation section)

**Issue: "Data type not supported"**
- Solution: Review data type mappings in CONVERSION_GUIDE.md

**Issue: "Constraint violation during data load"**
- Solution: Load in proper order (parent tables before child tables)

**Issue: "Sequence not working for auto-increment"**
- Solution: Verify sequence exists and DEFAULT is set on column

**Issue: "Spatial data errors"**
- Solution: Use DB2 Spatial Extender or store as text temporarily

## Support Contacts

- DBA Team: _______________
- Development Team: _______________
- IBM Support: _______________

## Documentation

- Source DDL: script_ddl.sql
- Converted DDL: WideWorldImporters_DB2_DDL.sql
- This Checklist: DEPLOYMENT_CHECKLIST.md
- Conversion Guide: CONVERSION_GUIDE.md
- Examples: CONVERSION_EXAMPLES.md

---

**Date Started:** __________  
**Completed By:** __________  
**Date Completed:** __________  
**Production Deploy Date:** __________  

**Notes:**
_______________________________________________
_______________________________________________
_______________________________________________
