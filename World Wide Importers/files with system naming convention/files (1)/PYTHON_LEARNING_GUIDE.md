# Python Learning Guide for DDL Converter

## Overview

This guide explains the Python concepts used in the MS SQL to DB2 DDL converter script. It's designed for someone learning Python who wants to understand how the code works.

## File Structure

```
convert_mssql_to_db2_commented.py  - Heavily commented version (recommended for learning)
convert_mssql_to_db2.py           - Production version (cleaner, fewer comments)
```

## Key Python Concepts Used

### 1. Regular Expressions (Regex)

**What:** Pattern matching for text  
**Why:** To find and extract specific patterns like "CREATE TABLE [schema].[table]"

#### Basic Pattern Examples:

```python
import re

# Simple match
if re.match(r'CREATE TABLE', line):
    print("Found a CREATE TABLE!")

# Capture groups (extract parts)
match = re.match(r'CREATE TABLE \[(\w+)\]\.\[(\w+)\]', line)
if match:
    schema = match.group(1)  # First captured group
    table = match.group(2)   # Second captured group
```

#### Pattern Syntax:
- `\w+` = one or more word characters (letters, digits, _)
- `\s*` = zero or more whitespace characters
- `\d+` = one or more digits
- `[abc]` = any one character: a, b, or c
- `[^\]]` = any character EXCEPT ]
- `\[` or `\(` = literal [ or ( (escaped)
- `(?:...)` = non-capturing group
- `(...)` = capturing group (saved for later use)
- `|` = OR (e.g., `max|MAX`)

#### Flags:
- `re.IGNORECASE` or `re.I` = case-insensitive matching

**In the converter:**
```python
# Match CREATE TABLE [Warehouse].[Colors]
if match := re.match(r'CREATE TABLE \[(\w+)\]\.\[(\w+)\]', line, re.IGNORECASE):
    schema = match.group(1)  # 'Warehouse'
    table = match.group(2)   # 'Colors'
```

### 2. Walrus Operator (`:=`)

**What:** Assignment expression (Python 3.8+)  
**Why:** Assign a value AND test it in one line

#### Without Walrus:
```python
match = re.match(r'pattern', text)
if match:
    # use match
    value = match.group(1)
```

#### With Walrus:
```python
if match := re.match(r'pattern', text):
    # match is assigned AND tested
    value = match.group(1)
```

**Benefit:** More concise, especially in loops

**In the converter:**
```python
# This assigns match AND checks if it's not None
if match := re.match(r'nvarchar\s*\((\d+|max)\)', type_str, re.IGNORECASE):
    size = match.group(1)
    return 'CLOB(2G)' if size == 'max' else f'VARCHAR({size})'
```

### 3. String Formatting

#### Three Ways:

**1. f-strings (Modern, Recommended)**
```python
name = "Alice"
age = 30
print(f"Hello, {name}! You are {age} years old.")
# Output: Hello, Alice! You are 30 years old.

# With expressions
print(f"Next year you'll be {age + 1}")
```

**2. .format() method**
```python
print("Hello, {}! You are {} years old.".format(name, age))
```

**3. % formatting (Old style)**
```python
print("Hello, %s! You are %d years old." % (name, age))
```

**In the converter:**
```python
# f-strings for SQL generation
output.append(f'CREATE TABLE {schema}.{table}')
output.append(f'    FOR SYSTEM NAME {table_sys_name} (')

# Building complex strings
return f'DECIMAL({match.group(1)}, {match.group(2)})'
```

### 4. List Operations

**Lists** are ordered, mutable collections

```python
# Create empty list
output = []

# Add items
output.append('first line')
output.append('second line')

# Access by index (0-based)
first = output[0]   # 'first line'
last = output[-1]   # 'second line' (negative = from end)

# Slicing
numbers = [0, 1, 2, 3, 4, 5]
numbers[1:4]    # [1, 2, 3] (start:end, end not included)
numbers[:3]     # [0, 1, 2] (start from beginning)
numbers[3:]     # [3, 4, 5] (go to end)
numbers[-2:]    # [4, 5] (last 2 items)

# Join list into string
lines = ['line 1', 'line 2', 'line 3']
text = '\n'.join(lines)  # 'line 1\nline 2\nline 3'
```

**In the converter:**
```python
# Build output line by line
output = []
output.append('-- Header')
output.append('CREATE TABLE ...')

# Join at the end
return '\n'.join(output)
```

### 5. List Comprehensions

**What:** Create lists in one line  
**Syntax:** `[expression for item in iterable if condition]`

```python
# Traditional loop
numbers = [1, 2, 3, 4, 5]
squares = []
for n in numbers:
    squares.append(n * n)
# squares = [1, 4, 9, 16, 25]

# List comprehension
squares = [n * n for n in numbers]

# With condition
even_squares = [n * n for n in numbers if n % 2 == 0]
# even_squares = [4, 16]
```

**In the converter:**
```python
# Remove vowels from string
vowels = 'aeiouAEIOU'
result = result[0] + ''.join([c for c in result[1:] if c not in vowels])

# Breakdown:
# result[1:] = all characters except first
# for c in result[1:] = iterate through each character
# if c not in vowels = only include if not a vowel
# ''.join(...) = join characters back into string
```

### 6. Dictionaries

**What:** Key-value pairs (like a lookup table)  
**Syntax:** `{key: value, key2: value2}`

```python
# Create dictionary
abbreviations = {
    'Number': 'NBR',
    'Name': 'NAM',
    'Date': 'DT'
}

# Access by key
abbr = abbreviations['Number']  # 'NBR'

# Check if key exists
if 'Number' in abbreviations:
    print("Found it!")

# Get with default value (safe way)
abbr = abbreviations.get('Number', 'NUM')  # Returns 'NBR'
abbr = abbreviations.get('Unknown', 'UNK')  # Returns 'UNK' (default)

# Iterate through dictionary
for full, abbr in abbreviations.items():
    print(f"{full} -> {abbr}")
# Output:
# Number -> NBR
# Name -> NAM
# Date -> DT
```

**In the converter:**
```python
abbreviations = {
    'Number': 'NBR',
    'Name': 'NAM',
    'Customer': 'CUST'
}

# Try to abbreviate
for full, abbr in abbreviations.items():
    if full in result:
        result = result.replace(full, abbr)
```

### 7. File I/O (Input/Output)

**Reading files:**
```python
# Good practice: use 'with' statement (auto-closes file)
with open('input.txt', 'r', encoding='utf-8') as f:
    content = f.read()  # Read entire file
    # File automatically closed when 'with' block ends

# Or read line by line
with open('input.txt', 'r') as f:
    for line in f:
        print(line.rstrip('\n'))  # rstrip removes trailing newline
```

**Writing files:**
```python
# Write mode (creates new or overwrites)
with open('output.txt', 'w', encoding='utf-8') as f:
    f.write('Hello, World!\n')
    f.write('Second line\n')

# Append mode (adds to existing file)
with open('output.txt', 'a') as f:
    f.write('Third line\n')
```

**In the converter:**
```python
# Read input
with open('/home/claude/script_ddl_utf8.sql', 'r', encoding='utf-8') as f:
    content = f.read()

# Write output
with open('/home/claude/script_db2_system_naming.sql', 'w', encoding='utf-8') as f:
    f.write(db2_ddl)
```

### 8. Functions

**What:** Reusable blocks of code  
**Why:** Organization, reusability, clarity

```python
def greet(name, age=None):
    """
    Greet a person. Age is optional.
    
    Args:
        name (str): Person's name
        age (int, optional): Person's age
    
    Returns:
        str: Greeting message
    """
    if age:
        return f"Hello, {name}! You are {age} years old."
    else:
        return f"Hello, {name}!"

# Call function
message = greet("Alice", 30)  # "Hello, Alice! You are 30 years old."
message = greet("Bob")         # "Hello, Bob!"
```

**Return values:**
```python
# Return single value
def add(a, b):
    return a + b

# Return multiple values (as tuple)
def divide_and_remainder(a, b):
    quotient = a // b
    remainder = a % b
    return quotient, remainder

q, r = divide_and_remainder(17, 5)  # q=3, r=2
```

**In the converter:**
```python
def convert_datatype(mssql_type):
    """Convert SQL Server type to DB2 type"""
    if mssql_type.lower() == 'int':
        return 'INTEGER'
    elif mssql_type.lower() == 'bit':
        return 'SMALLINT'
    # ... more conversions

# Use it
db2_type = convert_datatype('int')  # 'INTEGER'
```

### 9. Tuples

**What:** Immutable (unchangeable) sequences  
**Syntax:** `(item1, item2, item3)`

```python
# Create tuple
person = ('Alice', 30, 'Engineer')

# Unpack tuple
name, age, job = person

# Return multiple values (actually returns tuple)
def get_dimensions():
    return 100, 200, 300

width, height, depth = get_dimensions()
```

**In the converter:**
```python
# Function returns tuple of 7 values
columns, pks, uqs, idxs, identity_col, computed_cols, column_details = \
    parse_table_with_details(lines, i, schema, table)
```

### 10. Conditionals and Loops

**If/Elif/Else:**
```python
age = 20

if age < 13:
    print("Child")
elif age < 20:
    print("Teenager")
else:
    print("Adult")
```

**While loops:**
```python
i = 0
while i < 5:
    print(i)
    i += 1  # Same as: i = i + 1
# Prints: 0, 1, 2, 3, 4
```

**For loops:**
```python
# Iterate over list
fruits = ['apple', 'banana', 'cherry']
for fruit in fruits:
    print(fruit)

# Iterate with index
for i, fruit in enumerate(fruits):
    print(f"{i}: {fruit}")
# Output:
# 0: apple
# 1: banana
# 2: cherry

# Iterate over range
for i in range(5):
    print(i)  # Prints: 0, 1, 2, 3, 4

# Break and continue
for i in range(10):
    if i == 3:
        continue  # Skip rest of this iteration
    if i == 7:
        break     # Exit loop entirely
    print(i)
# Prints: 0, 1, 2, 4, 5, 6
```

**In the converter:**
```python
# While loop to process lines
i = 0
while i < len(lines):
    line = lines[i]
    
    # Process line...
    
    i += 1  # Move to next line
```

### 11. String Methods

```python
text = "  Hello World  "

text.strip()      # "Hello World" (remove leading/trailing space)
text.lstrip()     # "Hello World  " (remove leading only)
text.rstrip()     # "  Hello World" (remove trailing only)

text.upper()      # "  HELLO WORLD  "
text.lower()      # "  hello world  "

text.replace('World', 'Python')  # "  Hello Python  "

text.split()      # ['Hello', 'World'] (split on whitespace)
'a,b,c'.split(',')  # ['a', 'b', 'c']

'abc' in text     # True (substring search)
text.startswith('  Hel')  # True
text.endswith('ld  ')     # True
```

**In the converter:**
```python
# Clean line
line = lines[i].rstrip('\r')

# Check content
if 'CREATE TABLE' in line.upper():
    # Process...

# Split into lines
lines = content.split('\n')
```

## Common Patterns in the Converter

### Pattern 1: Parse Until Marker

```python
# Start at some position
i = start_idx

# Read lines until we find ')'
while i < len(lines) and ')' not in lines[i]:
    # Process line
    process(lines[i])
    i += 1

# Now i points to line with ')'
```

### Pattern 2: Build SQL Output

```python
output = []

# Header
output.append('-- Comment')

# Table definition
output.append(f'CREATE TABLE {schema}.{table} (')

for col in columns:
    output.append(f'    {col}')

output.append(');')

# Join all lines
sql = '\n'.join(output)
```

### Pattern 3: Match and Extract

```python
# Try to match pattern
if match := re.match(r'CREATE TABLE \[(\w+)\]\.\[(\w+)\]', line):
    # Extract captured groups
    schema = match.group(1)
    table = match.group(2)
    
    # Process...
```

### Pattern 4: Dictionary Lookup with Fallback

```python
# Try to get value from dictionary
prefix = schema_prefix.get(schema, schema[:2].upper())

# Means:
# - If schema is in dictionary, use that value
# - If not, use first 2 characters uppercase as default
```

## Step-by-Step: How the Converter Works

### 1. Read Input File
```python
with open('input.sql', 'r', encoding='utf-8') as f:
    content = f.read()
```

### 2. Split into Lines
```python
lines = content.split('\n')
```

### 3. Loop Through Lines
```python
i = 0
while i < len(lines):
    line = lines[i]
    # Process...
    i += 1
```

### 4. Match CREATE TABLE
```python
if match := re.match(r'CREATE TABLE \[(\w+)\]\.\[(\w+)\]', line):
    schema = match.group(1)
    table = match.group(2)
```

### 5. Parse Table Definition
- Read column definitions
- Extract data types
- Find constraints (PK, UNIQUE)
- Find indexes

### 6. Generate System Names
```python
table_sys_name = generate_table_system_name(schema, table)
col_sys_name = generate_system_name(col_name)
```

### 7. Build DB2 DDL
```python
output.append(f'CREATE TABLE {schema}.{table}')
output.append(f'    FOR SYSTEM NAME {table_sys_name} (')
# ... add columns ...
output.append(');')
```

### 8. Write Output
```python
with open('output.sql', 'w', encoding='utf-8') as f:
    f.write('\n'.join(output))
```

## Try It Yourself!

### Exercise 1: Modify Abbreviations
Add your own abbreviations to the dictionary:

```python
abbreviations = {
    'Number': 'NBR',
    'Name': 'NAM',
    # Add more here!
    'Status': 'STS',
    'Total': 'TOT',
}
```

### Exercise 2: Add a New Data Type
Add handling for a new SQL Server type:

```python
def convert_datatype(mssql_type):
    # ... existing code ...
    
    # Add this:
    if type_str.lower() == 'text':
        return 'CLOB(2G)'
```

### Exercise 3: Create a Simple Parser
Try writing a simple pattern matcher:

```python
import re

# Sample SQL
sql = "SELECT CustomerID, CustomerName FROM Customers WHERE Age > 25"

# Match SELECT statement
if match := re.match(r'SELECT (.*) FROM (\w+)', sql):
    columns = match.group(1)
    table = match.group(2)
    print(f"Columns: {columns}")
    print(f"Table: {table}")
```

## Debugging Tips

### 1. Print Debugging
```python
print(f"DEBUG: line = {line}")
print(f"DEBUG: schema = {schema}, table = {table}")
```

### 2. Check Regex Matches
```python
match = re.match(r'pattern', text)
if match:
    print(f"Matched! Groups: {match.groups()}")
else:
    print("No match")
```

### 3. Inspect Data Structures
```python
print(f"columns = {columns}")
print(f"Type: {type(columns)}")
print(f"Length: {len(columns)}")
```

## Further Learning Resources

- **Official Python Tutorial:** https://docs.python.org/3/tutorial/
- **Regex Tutorial:** https://regexone.com/
- **Real Python:** https://realpython.com/
- **Python String Formatting:** https://realpython.com/python-f-strings/

## Next Steps

1. Read through the heavily commented version
2. Try running the script with your own SQL file
3. Modify the abbreviations dictionary
4. Add support for additional data types
5. Create your own utility functions

Happy Learning! 🐍
