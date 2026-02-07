#!/usr/bin/env python3
"""
Convert MS SQL Server DDL to IBM i DB2 DDL with System Naming Convention
"""
import re

def convert_datatype(mssql_type):
    """Convert MS SQL Server data types to DB2 for i data types"""
    type_str = mssql_type.strip()
    
    if match := re.match(r'nvarchar\s*\((\d+|max)\)', type_str, re.IGNORECASE):
        size = match.group(1)
        return 'CLOB(2G)' if size == 'max' else f'VARCHAR({size})'
    
    if match := re.match(r'varchar\s*\((\d+|max)\)', type_str, re.IGNORECASE):
        size = match.group(1)
        return 'CLOB(2G)' if size == 'max' else f'VARCHAR({size})'
    
    if match := re.match(r'varbinary\s*\((\d+|max)\)', type_str, re.IGNORECASE):
        size = match.group(1)
        return 'BLOB(2G)' if size == 'max' else f'VARBINARY({size})'
    
    if match := re.match(r'datetime2\s*\(\d+\)', type_str, re.IGNORECASE):
        return 'TIMESTAMP'
    
    if type_str.lower() == 'datetime':
        return 'TIMESTAMP'
    
    if type_str.lower() == 'date':
        return 'DATE'
    
    if match := re.match(r'time\s*\(\d+\)', type_str, re.IGNORECASE):
        return 'TIME'
    
    if match := re.match(r'(?:decimal|numeric)\s*\((\d+)\s*,\s*(\d+)\)', type_str, re.IGNORECASE):
        return f'DECIMAL({match.group(1)}, {match.group(2)})'
    
    if type_str.lower() == 'int':
        return 'INTEGER'
    
    if type_str.lower() == 'bigint':
        return 'BIGINT'
    
    if type_str.lower() == 'smallint':
        return 'SMALLINT'
    
    if type_str.lower() == 'bit':
        return 'SMALLINT'
    
    if type_str.lower() == 'geography':
        return 'CLOB(2G)'
    
    if type_str.lower() == 'money':
        return 'DECIMAL(19, 4)'
    
    if type_str.lower() == 'uniqueidentifier':
        return 'CHAR(36)'
    
    return type_str.upper()

def generate_system_name(sql_name, max_length=10):
    """
    Generate IBM i system name (max 10 chars) from SQL name
    Uses intelligent abbreviation rules
    """
    # If already short enough, return as-is (uppercase)
    if len(sql_name) <= max_length:
        return sql_name.upper()
    
    # Common abbreviations
    abbreviations = {
        'ID': 'ID',
        'Number': 'NBR',
        'Name': 'NAM',
        'Description': 'DESC',
        'Address': 'ADDR',
        'Line': 'LN',
        'Date': 'DT',
        'Time': 'TM',
        'Code': 'CD',
        'Type': 'TYP',
        'Category': 'CAT',
        'Amount': 'AMT',
        'Quantity': 'QTY',
        'Price': 'PRC',
        'Customer': 'CUST',
        'Supplier': 'SUPL',
        'Employee': 'EMP',
        'Person': 'PRSN',
        'Company': 'CO',
        'Account': 'ACCT',
        'Transaction': 'TRN',
        'Order': 'ORD',
        'Invoice': 'INV',
        'Payment': 'PMT',
        'Delivery': 'DELV',
        'Postal': 'POST',
        'Email': 'EML',
        'Phone': 'PHN',
        'Fax': 'FAX',
        'Website': 'WEB',
        'Internal': 'INT',
        'External': 'EXT',
        'Primary': 'PRM',
        'Alternate': 'ALT',
        'Reference': 'REF',
        'Recorded': 'RCD',
        'Edited': 'EDT',
        'Created': 'CRT',
        'Modified': 'MOD',
        'Updated': 'UPD',
        'Recommended': 'RCMD',
        'Retail': 'RTL',
        'Typical': 'TYP',
        'Weight': 'WGT',
        'Marketing': 'MKT',
        'Comments': 'CMT',
        'Details': 'DTL',
        'Search': 'SRCH',
        'Temperature': 'TEMP',
        'Sensor': 'SENS',
        'Valid': 'VLD',
        'Latest': 'LST',
        'Population': 'POP',
        'Province': 'PROV',
        'State': 'ST',
        'Country': 'CTRY',
        'City': 'CTY',
        'Package': 'PKG',
        'Stock': 'STK',
        'Item': 'ITM',
        'Group': 'GRP',
        'Method': 'MTHD',
        'Formal': 'FRML',
        'International': 'INTL',
        'Continent': 'CONT',
        'Region': 'RGN',
        'Subregion': 'SRGN',
        'Border': 'BRDR',
        'Location': 'LOC',
        'Alpha': 'ALPH',
        'Numeric': 'NUM',
        'Permitted': 'PRMT',
        'Logon': 'LOGN',
        'Provider': 'PROV',
        'Hashed': 'HASH',
        'Password': 'PWD',
        'System': 'SYS',
        'User': 'USR',
        'Preferences': 'PREF',
        'Custom': 'CUST',
        'Fields': 'FLD',
        'Other': 'OTH',
        'Languages': 'LANG',
        'Photo': 'PHT',
        'Barcode': 'BARC',
        'Tax': 'TAX',
        'Rate': 'RT',
        'Unit': 'UN',
        'Outer': 'OUT',
        'Chiller': 'CHLR',
        'Brand': 'BRND',
        'Size': 'SZ',
        'Lead': 'LD',
        'Days': 'DY',
        'Per': 'PR',
        'Tags': 'TAG',
        'Period': 'PRD',
        'Color': 'CLR',
        'Cold': 'CLD',
        'Room': 'RM',
        'When': 'WHN',
        'Full': 'FL',
        'Preferred': 'PREF',
        'Sales': 'SLS',
        'Territory': 'TERR',
        'Buying': 'BUY',
        'Credit': 'CRDT',
        'Limit': 'LMT',
        'Opened': 'OPN',
        'Standard': 'STD',
        'Discount': 'DISC',
        'Percentage': 'PCT',
        'Statement': 'STMT',
        'Hold': 'HLD',
        'Run': 'RUN',
        'Position': 'POS',
        'Bank': 'BNK',
        'Branch': 'BRNCH',
        'International': 'INTL',
    }
    
    # Try to apply abbreviations
    result = sql_name
    for full, abbr in abbreviations.items():
        if full in result:
            result = result.replace(full, abbr)
            if len(result) <= max_length:
                return result.upper()
    
    # If still too long, use vowel removal
    vowels = 'aeiouAEIOU'
    # Keep first character and remove vowels from rest
    if len(result) > max_length:
        result = result[0] + ''.join([c for c in result[1:] if c not in vowels])
    
    # If still too long, just truncate
    if len(result) > max_length:
        result = result[:max_length]
    
    return result.upper()

def generate_table_system_name(schema, table):
    """Generate system name for table (10 char limit)"""
    # Try schema prefix approach
    schema_prefix = {
        'Warehouse': 'WH',
        'Application': 'AP',
        'Purchasing': 'PU',
        'Sales': 'SL'
    }
    
    prefix = schema_prefix.get(schema, schema[:2].upper())
    table_abbr = generate_system_name(table, max_length=10-len(prefix))
    
    return f'{prefix}{table_abbr}'

def parse_sql_file(content):
    """Parse MS SQL DDL and convert to DB2 with system naming"""
    lines = content.split('\n')
    output = []
    
    output.append('-- ========================================')
    output.append('-- MS SQL Server to IBM i DB2 Conversion')
    output.append('-- WITH SYSTEM NAMING CONVENTION')
    output.append('-- Date: 2026-02-07')
    output.append('-- ========================================')
    output.append('-- This script includes:')
    output.append('--   1. SQL naming: SCHEMA.TABLE with long column names')
    output.append('--   2. System naming: FOR SYSTEM NAME clause (10-char limits)')
    output.append('--   3. LABEL ON statements for field text')
    output.append('-- ========================================')
    output.append('')
    output.append('-- Set SQL naming convention')
    output.append('SET CURRENT SCHEMA = WAREHOUSE;')
    output.append('')
    
    i = 0
    while i < len(lines):
        line = lines[i].rstrip('\r')
        
        # Skip SQL Server specific commands
        if any(x in line.upper() for x in ['USE [', 'SET ANSI_NULLS', 'SET QUOTED_IDENTIFIER', 
                                              'EXEC SYS.SP_ADDEXTENDEDPROPERTY', '******']):
            i += 1
            continue
        
        # Handle CREATE TABLE
        if match := re.match(r'CREATE TABLE \[(\w+)\]\.\[(\w+)\]', line, re.IGNORECASE):
            schema = match.group(1)
            table = match.group(2)
            
            # Parse table definition
            columns, pks, uqs, idxs, identity_col, computed_cols, column_details = parse_table_with_details(lines, i, schema, table)
            
            # Generate system names
            table_sys_name = generate_table_system_name(schema, table)
            
            # Generate output
            output.append(f'-- ========================================')
            output.append(f'-- Table: {schema}.{table}')
            output.append(f'-- System: {schema.upper()}/{table_sys_name}')
            output.append(f'-- ========================================')
            
            # CREATE TABLE with FOR SYSTEM NAME
            output.append(f'CREATE TABLE {schema}.{table}')
            output.append(f'    FOR SYSTEM NAME {table_sys_name} (')
            
            for idx, col_info in enumerate(column_details):
                col_name = col_info['name']
                col_type = col_info['type']
                col_nullable = col_info['nullable']
                col_sys_name = generate_system_name(col_name)
                
                comma = ',' if idx < len(column_details) - 1 or pks else ''
                
                output.append(f'    {col_name} FOR COLUMN {col_sys_name}')
                output.append(f'        {col_type} {col_nullable}{comma}')
            
            if pks:
                output.append(f'    ,{pks}')
            
            output.append(');')
            output.append('')
            
            # LABEL ON statements for field descriptions
            output.append(f'-- Field labels (system names)')
            for col_info in column_details:
                col_name = col_info['name']
                col_sys_name = generate_system_name(col_name)
                # Use column name as label text
                label_text = col_name
                if len(label_text) > 50:
                    label_text = label_text[:50]
                output.append(f"LABEL ON COLUMN {schema}.{table}.{col_name} IS '{label_text}';")
            output.append('')
            
            # LABEL ON table
            output.append(f"LABEL ON TABLE {schema}.{table} IS '{table}';")
            output.append('')
            
            # Unique constraints
            for uq in uqs:
                output.append(uq)
                output.append('')
            
            # Indexes
            for idx_stmt in idxs:
                output.append(idx_stmt)
                output.append('')
            
            # Identity sequence
            if identity_col:
                seq_name = f'{table}_{identity_col}_SEQ'
                seq_sys_name = generate_system_name(seq_name, 10)
                output.append(f'-- Sequence for auto-increment column {identity_col}')
                output.append(f'CREATE SEQUENCE {schema}.{seq_name}')
                output.append(f'    FOR SYSTEM NAME {seq_sys_name}')
                output.append(f'    START WITH 1 INCREMENT BY 1;')
                output.append(f'ALTER TABLE {schema}.{table} ALTER COLUMN {identity_col}')
                output.append(f'    SET DEFAULT NEXT VALUE FOR {schema}.{seq_name};')
                output.append('')
            
            # Computed columns notes
            for cc in computed_cols:
                output.append(cc)
            if computed_cols:
                output.append('')
            
            # Skip to next table
            while i < len(lines) and lines[i].strip().upper() != 'GO':
                i += 1
            i += 1
            continue
        
        i += 1
    
    return '\n'.join(output)

def parse_table_with_details(lines, start_idx, schema, table):
    """Parse table and return detailed column info"""
    columns = []
    column_details = []
    primary_key = None
    unique_constraints = []
    indexes = []
    identity_column = None
    computed_columns = []
    
    i = start_idx + 1
    
    while i < len(lines):
        line = lines[i].rstrip('\r')
        
        if re.match(r'\s*\)\s*(?:ON|WITH)', line, re.IGNORECASE) or line.strip() == ')':
            break
        
        # Column definition
        if col_match := re.match(r'\s*\[(\w+)\]\s+\[([^\]]+)\](?:\(([^)]+)\))?\s*(.*)', line):
            col_name = col_match.group(1)
            data_type = col_match.group(2)
            type_size = col_match.group(3) if col_match.group(3) else ''
            attributes = col_match.group(4)
            
            full_type = data_type
            if type_size:
                full_type = f'{data_type}({type_size})'
            
            # Skip temporal columns
            if 'GENERATED ALWAYS AS ROW START' in attributes or 'GENERATED ALWAYS AS ROW END' in attributes:
                i += 1
                continue
            
            # Handle IDENTITY
            if identity_match := re.search(r'IDENTITY\s*\(\d+\s*,\s*\d+\)', attributes, re.IGNORECASE):
                identity_column = col_name
            
            # Handle computed columns
            if computed_match := re.search(r'AS\s+\((.*?)\)\s*(PERSISTED)?', attributes, re.IGNORECASE):
                expr = computed_match.group(1)
                expr = re.sub(r'N\'', '\'', expr)
                computed_columns.append(f'-- Computed column: {col_name} = {expr}')
                computed_columns.append(f'-- TODO: Implement as GENERATED ALWAYS or trigger')
                i += 1
                continue
            
            # Convert data type
            db2_type = convert_datatype(full_type)
            
            # Nullable
            nullable = 'NOT NULL' if 'NOT NULL' in attributes else ''
            
            # Store column info
            column_details.append({
                'name': col_name,
                'type': db2_type,
                'nullable': nullable
            })
            
            columns.append(f'{col_name} {db2_type} {nullable}'.strip())
        
        # PRIMARY KEY
        elif pk_match := re.match(r'\s*CONSTRAINT \[(\w+)\]\s+PRIMARY KEY', line, re.IGNORECASE):
            pk_name = pk_match.group(1)
            i += 1
            pk_cols = []
            while i < len(lines) and ')' not in lines[i]:
                if col_ref := re.search(r'\[(\w+)\]', lines[i]):
                    pk_cols.append(col_ref.group(1))
                i += 1
            if pk_cols:
                primary_key = f'CONSTRAINT {pk_name} PRIMARY KEY ({", ".join(pk_cols)})'
        
        # UNIQUE constraint
        elif uq_match := re.match(r'\s*CONSTRAINT \[(\w+)\]\s+UNIQUE', line, re.IGNORECASE):
            uq_name = uq_match.group(1)
            i += 1
            uq_cols = []
            while i < len(lines) and ')' not in lines[i]:
                if col_ref := re.search(r'\[(\w+)\]', lines[i]):
                    uq_cols.append(col_ref.group(1))
                i += 1
            if uq_cols:
                unique_constraints.append(
                    f'ALTER TABLE {schema}.{table} ADD CONSTRAINT {uq_name} UNIQUE ({", ".join(uq_cols)});'
                )
        
        # INDEX
        elif idx_match := re.match(r'\s*INDEX \[(\w+)\]', line, re.IGNORECASE):
            idx_name = idx_match.group(1)
            i += 1
            idx_cols = []
            while i < len(lines) and ')' not in lines[i]:
                if col_ref := re.search(r'\[(\w+)\]', lines[i]):
                    idx_cols.append(col_ref.group(1))
                i += 1
            if idx_cols:
                indexes.append(
                    f'CREATE INDEX {idx_name} ON {schema}.{table} ({", ".join(idx_cols)});'
                )
        
        elif 'PERIOD FOR SYSTEM_TIME' in line:
            i += 1
            continue
        
        i += 1
    
    return columns, primary_key, unique_constraints, indexes, identity_column, computed_columns, column_details

def main():
    with open('/home/claude/script_ddl_utf8.sql', 'r', encoding='utf-8') as f:
        content = f.read()
    
    content = content.lstrip('\ufeff')
    
    db2_ddl = parse_sql_file(content)
    
    with open('/home/claude/script_db2_system_naming.sql', 'w', encoding='utf-8') as f:
        f.write(db2_ddl)
    
    print('Conversion complete with system naming!')
    print(f'Output file: /home/claude/script_db2_system_naming.sql')
    print(f'Lines: {len(db2_ddl.splitlines())}')

if __name__ == '__main__':
    main()
