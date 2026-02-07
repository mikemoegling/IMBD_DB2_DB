#!/usr/bin/env python3
"""
MS SQL Server to IBM i DB2 DDL Converter
=========================================

This script converts Microsoft SQL Server DDL (Data Definition Language) to
IBM i DB2 format with system naming conventions.

Learning Topics Covered:
- File I/O and text processing
- Regular expressions (regex) for pattern matching
- String manipulation and formatting
- Dictionary usage for mappings
- List comprehensions
- Functions and modular code design
- Walrus operator (:=) for assignment expressions

Author: Claude (AI Assistant)
Date: 2026-02-07
"""

import re  # Regular expressions module for pattern matching

def convert_datatype(mssql_type):
    """
    Convert MS SQL Server data types to DB2 for i data types.
    
    Args:
        mssql_type (str): SQL Server data type (e.g., 'nvarchar(50)', 'int')
    
    Returns:
        str: Equivalent DB2 data type
    
    Learning Notes:
    - Uses 'match' from re module to find patterns
    - Walrus operator := assigns AND tests in one expression
    - Works like: if (match := pattern.match(text)) is not None
    """
    type_str = mssql_type.strip()  # Remove leading/trailing whitespace
    
    # NVARCHAR - Unicode variable-length string
    # Pattern explanation: nvarchar\s*\((\d+|max)\)
    #   nvarchar - literal text
    #   \s* - zero or more whitespace characters
    #   \( - literal opening parenthesis (escaped)
    #   (\d+|max) - capture group: one or more digits OR the word 'max'
    #   \) - literal closing parenthesis
    if match := re.match(r'nvarchar\s*\((\d+|max)\)', type_str, re.IGNORECASE):
        size = match.group(1)  # Get the captured size
        # Ternary operator: condition ? true_value : false_value (in Python: true if condition else false)
        return 'CLOB(2G)' if size == 'max' else f'VARCHAR({size})'
    
    # VARCHAR - variable-length string
    if match := re.match(r'varchar\s*\((\d+|max)\)', type_str, re.IGNORECASE):
        size = match.group(1)
        return 'CLOB(2G)' if size == 'max' else f'VARCHAR({size})'
    
    # VARBINARY - variable-length binary data
    if match := re.match(r'varbinary\s*\((\d+|max)\)', type_str, re.IGNORECASE):
        size = match.group(1)
        return 'BLOB(2G)' if size == 'max' else f'VARBINARY({size})'
    
    # DATETIME2 - high precision date/time
    if match := re.match(r'datetime2\s*\(\d+\)', type_str, re.IGNORECASE):
        return 'TIMESTAMP'
    
    # Simple type comparisons (no size parameters)
    if type_str.lower() == 'datetime':
        return 'TIMESTAMP'
    
    if type_str.lower() == 'date':
        return 'DATE'
    
    if match := re.match(r'time\s*\(\d+\)', type_str, re.IGNORECASE):
        return 'TIME'
    
    # DECIMAL/NUMERIC with precision and scale
    # Pattern: decimal(18, 2) captures 18 and 2
    if match := re.match(r'(?:decimal|numeric)\s*\((\d+)\s*,\s*(\d+)\)', type_str, re.IGNORECASE):
        # f-string formatting: f"text {variable}"
        return f'DECIMAL({match.group(1)}, {match.group(2)})'
    
    # Direct mappings (no transformation needed)
    if type_str.lower() == 'int':
        return 'INTEGER'
    
    if type_str.lower() == 'bigint':
        return 'BIGINT'
    
    if type_str.lower() == 'smallint':
        return 'SMALLINT'
    
    # BIT -> SMALLINT because DB2 doesn't have BIT type
    if type_str.lower() == 'bit':
        return 'SMALLINT'
    
    # GEOGRAPHY -> CLOB (spatial data needs DB2 Spatial Extender for proper support)
    if type_str.lower() == 'geography':
        return 'CLOB(2G)'
    
    if type_str.lower() == 'money':
        return 'DECIMAL(19, 4)'
    
    if type_str.lower() == 'uniqueidentifier':
        return 'CHAR(36)'  # GUIDs are 36 characters
    
    # Default: return as uppercase if no match
    return type_str.upper()

def generate_system_name(sql_name, max_length=10):
    """
    Generate IBM i system name (max 10 characters) from SQL name.
    Uses intelligent abbreviation rules.
    
    Args:
        sql_name (str): Long SQL name (e.g., 'CustomerName')
        max_length (int): Maximum length (default 10 for IBM i)
    
    Returns:
        str: Abbreviated system name (e.g., 'CUSTNAM')
    
    Learning Notes:
    - Dictionary for lookup tables (key: value pairs)
    - String replacement and manipulation
    - String slicing: string[start:end]
    - List comprehensions: [expression for item in iterable if condition]
    """
    
    # If already short enough, just uppercase it
    if len(sql_name) <= max_length:
        return sql_name.upper()
    
    # Dictionary of common abbreviations
    # Format: 'full_word': 'abbreviation'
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
    }
    
    # Try applying abbreviations
    result = sql_name
    
    # Iterate through dictionary items
    # .items() returns tuples of (key, value)
    for full, abbr in abbreviations.items():
        if full in result:  # Check if the full word is in the result
            result = result.replace(full, abbr)  # Replace with abbreviation
            if len(result) <= max_length:
                return result.upper()
    
    # If still too long, remove vowels (but keep first character)
    vowels = 'aeiouAEIOU'
    if len(result) > max_length:
        # List comprehension: [item for item in sequence if condition]
        # result[0] keeps first char, result[1:] is the rest
        result = result[0] + ''.join([c for c in result[1:] if c not in vowels])
    
    # If STILL too long, just truncate
    if len(result) > max_length:
        result = result[:max_length]  # String slicing: get first max_length chars
    
    return result.upper()

def generate_table_system_name(schema, table):
    """
    Generate system name for table with schema prefix.
    
    Args:
        schema (str): Schema name (e.g., 'Warehouse')
        table (str): Table name (e.g., 'Colors')
    
    Returns:
        str: System table name (e.g., 'WHCOLORS')
    
    Learning Notes:
    - Dictionary.get() method with default value
    - String slicing for fallback prefix
    """
    
    # Dictionary mapping schema names to 2-character prefixes
    schema_prefix = {
        'Warehouse': 'WH',
        'Application': 'AP',
        'Purchasing': 'PU',
        'Sales': 'SL'
    }
    
    # .get() method: returns value if key exists, else returns default
    # If schema not in dict, use first 2 chars uppercase as fallback
    prefix = schema_prefix.get(schema, schema[:2].upper())
    
    # Generate abbreviated table name with remaining space
    table_abbr = generate_system_name(table, max_length=10-len(prefix))
    
    # Concatenate prefix and abbreviation
    return f'{prefix}{table_abbr}'

def parse_sql_file(content):
    """
    Parse MS SQL DDL content and convert to DB2 with system naming.
    
    Args:
        content (str): Full content of SQL file
    
    Returns:
        str: Converted DB2 DDL
    
    Learning Notes:
    - String.split() to break into lines
    - List.append() to build output
    - While loops for iteration
    - Regular expression matching with named groups
    - List joining with '\n'.join()
    """
    
    lines = content.split('\n')  # Split on newlines to get list of lines
    output = []  # Empty list to collect output lines
    
    # Build header comments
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
    
    i = 0  # Line counter
    
    # Main parsing loop
    while i < len(lines):
        line = lines[i].rstrip('\r')  # Remove carriage return if present
        
        # Skip SQL Server specific commands
        # any() checks if any item in list evaluates to True
        if any(x in line.upper() for x in ['USE [', 'SET ANSI_NULLS', 'SET QUOTED_IDENTIFIER', 
                                              'EXEC SYS.SP_ADDEXTENDEDPROPERTY', '******']):
            i += 1
            continue  # Skip to next iteration
        
        # Match CREATE TABLE statement
        # Pattern: CREATE TABLE [schema].[table]
        # \w+ matches one or more word characters (letters, digits, underscore)
        if match := re.match(r'CREATE TABLE \[(\w+)\]\.\[(\w+)\]', line, re.IGNORECASE):
            schema = match.group(1)  # First captured group
            table = match.group(2)   # Second captured group
            
            # Parse the entire table definition
            # Returns tuple of (columns, pk, unique_constraints, indexes, identity_col, computed_cols, column_details)
            columns, pks, uqs, idxs, identity_col, computed_cols, column_details = parse_table_with_details(lines, i, schema, table)
            
            # Generate system names for this table
            table_sys_name = generate_table_system_name(schema, table)
            
            # Build output for this table
            output.append(f'-- ========================================')
            output.append(f'-- Table: {schema}.{table}')
            output.append(f'-- System: {schema.upper()}/{table_sys_name}')
            output.append(f'-- ========================================')
            
            # CREATE TABLE statement with FOR SYSTEM NAME
            output.append(f'CREATE TABLE {schema}.{table}')
            output.append(f'    FOR SYSTEM NAME {table_sys_name} (')
            
            # Iterate through columns with enumerate to get index
            # enumerate() returns (index, item) tuples
            for idx, col_info in enumerate(column_details):
                col_name = col_info['name']
                col_type = col_info['type']
                col_nullable = col_info['nullable']
                col_sys_name = generate_system_name(col_name)
                
                # Determine if we need a comma (not on last column, unless PK follows)
                comma = ',' if idx < len(column_details) - 1 or pks else ''
                
                output.append(f'    {col_name} FOR COLUMN {col_sys_name}')
                output.append(f'        {col_type} {col_nullable}{comma}')
            
            # Add primary key constraint if exists
            if pks:
                output.append(f'    ,{pks}')
            
            output.append(');')
            output.append('')
            
            # Add LABEL ON statements
            output.append(f'-- Field labels (system names)')
            for col_info in column_details:
                col_name = col_info['name']
                label_text = col_name[:50]  # Truncate to 50 chars if needed
                output.append(f"LABEL ON COLUMN {schema}.{table}.{col_name} IS '{label_text}';")
            output.append('')
            
            # Table label
            output.append(f"LABEL ON TABLE {schema}.{table} IS '{table}';")
            output.append('')
            
            # Add unique constraints
            for uq in uqs:
                output.append(uq)
                output.append('')
            
            # Add indexes
            for idx_stmt in idxs:
                output.append(idx_stmt)
                output.append('')
            
            # Add sequence for identity columns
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
            
            # Add computed column notes
            for cc in computed_cols:
                output.append(cc)
            if computed_cols:
                output.append('')
            
            # Skip to next table (past GO statement)
            while i < len(lines) and lines[i].strip().upper() != 'GO':
                i += 1
            i += 1
            continue
        
        i += 1
    
    # Join all output lines with newlines
    return '\n'.join(output)

def parse_table_with_details(lines, start_idx, schema, table):
    """
    Parse a single table definition and extract all details.
    
    Args:
        lines (list): All lines from the file
        start_idx (int): Index where CREATE TABLE starts
        schema (str): Schema name
        table (str): Table name
    
    Returns:
        tuple: (columns, primary_key, unique_constraints, indexes, 
                identity_column, computed_columns, column_details)
    
    Learning Notes:
    - List manipulation (append)
    - Dictionary creation for structured data
    - Nested loops for complex parsing
    - Regular expression groups
    """
    
    # Initialize empty collections
    columns = []           # Simple column definitions
    column_details = []    # Detailed column info (list of dicts)
    primary_key = None     # String or None
    unique_constraints = []  # List of ALTER TABLE statements
    indexes = []           # List of CREATE INDEX statements
    identity_column = None   # Column name or None
    computed_columns = []    # List of comment strings
    
    i = start_idx + 1  # Start after CREATE TABLE line
    
    # Parse until end of table definition
    while i < len(lines):
        line = lines[i].rstrip('\r')
        
        # Check for end of table
        if re.match(r'\s*\)\s*(?:ON|WITH)', line, re.IGNORECASE) or line.strip() == ')':
            break
        
        # Parse column definition
        # Pattern breakdown:
        #   \s* - optional whitespace
        #   \[(\w+)\] - [ColumnName] captured
        #   \s+ - required whitespace
        #   \[([^\]]+)\] - [datatype] captured (any chars except ])
        #   (?:\(([^)]+)\))? - optional (size) captured
        #   \s* - optional whitespace
        #   (.*) - rest of line captured
        if col_match := re.match(r'\s*\[(\w+)\]\s+\[([^\]]+)\](?:\(([^)]+)\))?\s*(.*)', line):
            col_name = col_match.group(1)
            data_type = col_match.group(2)
            type_size = col_match.group(3) if col_match.group(3) else ''
            attributes = col_match.group(4)
            
            # Build full type string
            full_type = data_type
            if type_size:
                full_type = f'{data_type}({type_size})'
            
            # Skip temporal columns (SQL Server system versioning)
            if 'GENERATED ALWAYS AS ROW START' in attributes or 'GENERATED ALWAYS AS ROW END' in attributes:
                i += 1
                continue
            
            # Check for IDENTITY (auto-increment)
            if identity_match := re.search(r'IDENTITY\s*\(\d+\s*,\s*\d+\)', attributes, re.IGNORECASE):
                identity_column = col_name
            
            # Check for computed column
            if computed_match := re.search(r'AS\s+\((.*?)\)\s*(PERSISTED)?', attributes, re.IGNORECASE):
                expr = computed_match.group(1)
                # Clean up expression (remove N prefix from Unicode strings)
                expr = re.sub(r'N\'', '\'', expr)
                computed_columns.append(f'-- Computed column: {col_name} = {expr}')
                computed_columns.append(f'-- TODO: Implement as GENERATED ALWAYS or trigger')
                i += 1
                continue
            
            # Convert data type
            db2_type = convert_datatype(full_type)
            
            # Extract nullable constraint
            nullable = 'NOT NULL' if 'NOT NULL' in attributes else ''
            
            # Store detailed column info as dictionary
            column_details.append({
                'name': col_name,
                'type': db2_type,
                'nullable': nullable
            })
            
            # Also store simple string version
            columns.append(f'{col_name} {db2_type} {nullable}'.strip())
        
        # Parse PRIMARY KEY constraint
        elif pk_match := re.match(r'\s*CONSTRAINT \[(\w+)\]\s+PRIMARY KEY', line, re.IGNORECASE):
            pk_name = pk_match.group(1)
            i += 1
            pk_cols = []
            
            # Read until we find the closing parenthesis
            while i < len(lines) and ')' not in lines[i]:
                if col_ref := re.search(r'\[(\w+)\]', lines[i]):
                    pk_cols.append(col_ref.group(1))
                i += 1
            
            if pk_cols:
                # Build constraint string
                primary_key = f'CONSTRAINT {pk_name} PRIMARY KEY ({", ".join(pk_cols)})'
        
        # Parse UNIQUE constraint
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
        
        # Parse INDEX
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
        
        # Skip PERIOD FOR SYSTEM_TIME (temporal table feature)
        elif 'PERIOD FOR SYSTEM_TIME' in line:
            i += 1
            continue
        
        i += 1
    
    # Return tuple of all parsed elements
    return columns, primary_key, unique_constraints, indexes, identity_column, computed_columns, column_details

def main():
    """
    Main function - entry point of the script.
    
    Learning Notes:
    - File I/O with context managers (with statement)
    - String encoding (UTF-8)
    - BOM (Byte Order Mark) handling
    - Print for user feedback
    """
    
    # Read input file
    # 'with' statement ensures file is properly closed
    # 'r' = read mode, encoding='utf-8' handles Unicode
    with open('/home/claude/script_ddl_utf8.sql', 'r', encoding='utf-8') as f:
        content = f.read()  # Read entire file into string
    
    # Remove BOM (Byte Order Mark) if present
    # \ufeff is the Unicode BOM character
    content = content.lstrip('\ufeff')
    
    # Convert the DDL
    db2_ddl = parse_sql_file(content)
    
    # Write output file
    # 'w' = write mode (creates new file or overwrites existing)
    with open('/home/claude/script_db2_system_naming.sql', 'w', encoding='utf-8') as f:
        f.write(db2_ddl)
    
    # Print completion message
    print('Conversion complete with system naming!')
    print(f'Output file: /home/claude/script_db2_system_naming.sql')
    print(f'Lines: {len(db2_ddl.splitlines())}')

# Python idiom: only run main() if script is executed directly
# (not imported as module)
if __name__ == '__main__':
    main()
