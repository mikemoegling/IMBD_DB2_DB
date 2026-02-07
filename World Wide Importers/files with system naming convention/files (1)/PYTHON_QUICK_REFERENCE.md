# Python Quick Reference Card

## Essential Syntax at a Glance

### Variables
```python
name = "Alice"          # String
age = 30                # Integer
price = 19.99           # Float
is_active = True        # Boolean
items = [1, 2, 3]       # List
person = ('Bob', 25)    # Tuple
data = {'key': 'value'} # Dictionary
```

### Strings
```python
# Creation
s = 'single quotes'
s = "double quotes"
s = '''multi
       line'''
s = f"formatted {variable}"

# Common methods
s.upper()              # UPPERCASE
s.lower()              # lowercase
s.strip()              # Remove whitespace
s.split(',')           # Split on comma
s.replace('old', 'new') # Replace
'sub' in s             # Contains check
s[0]                   # First character
s[-1]                  # Last character
s[1:4]                 # Slice (chars 1-3)
```

### Lists
```python
# Creation
lst = [1, 2, 3]
lst = []  # empty

# Common operations
lst.append(4)          # Add to end
lst.insert(0, 0)       # Insert at index
lst.remove(2)          # Remove value
lst.pop()              # Remove and return last
len(lst)               # Length
lst[0]                 # Access by index
lst[-1]                # Last item
lst[1:3]               # Slice

# Iteration
for item in lst:
    print(item)

for i, item in enumerate(lst):
    print(f"{i}: {item}")
```

### Dictionaries
```python
# Creation
d = {'name': 'Alice', 'age': 30}
d = {}  # empty

# Access
d['name']              # Get value (error if missing)
d.get('name')          # Get value (None if missing)
d.get('job', 'Unknown') # Get with default

# Modification
d['name'] = 'Bob'      # Set value
del d['age']           # Delete key

# Iteration
for key in d:
    print(key)

for key, value in d.items():
    print(f"{key}: {value}")

# Check existence
if 'name' in d:
    print("Found!")
```

### Control Flow
```python
# If/Elif/Else
if x > 10:
    print("Big")
elif x > 5:
    print("Medium")
else:
    print("Small")

# Ternary operator
result = "Big" if x > 10 else "Small"

# While loop
i = 0
while i < 5:
    print(i)
    i += 1

# For loop
for i in range(5):      # 0, 1, 2, 3, 4
    print(i)

for item in [1, 2, 3]:
    print(item)

# Break and Continue
for i in range(10):
    if i == 5:
        break           # Exit loop
    if i == 3:
        continue        # Skip to next iteration
    print(i)
```

### Functions
```python
# Basic function
def greet(name):
    return f"Hello, {name}!"

# With default parameter
def greet(name, greeting="Hello"):
    return f"{greeting}, {name}!"

# Multiple return values
def get_name_age():
    return "Alice", 30

name, age = get_name_age()

# Docstring (documentation)
def add(a, b):
    """
    Add two numbers.
    
    Args:
        a (int): First number
        b (int): Second number
    
    Returns:
        int: Sum of a and b
    """
    return a + b
```

### List Comprehensions
```python
# Basic
squares = [x*x for x in range(5)]
# [0, 1, 4, 9, 16]

# With condition
evens = [x for x in range(10) if x % 2 == 0]
# [0, 2, 4, 6, 8]

# Transform items
names = ['alice', 'bob', 'charlie']
upper = [name.upper() for name in names]
# ['ALICE', 'BOB', 'CHARLIE']
```

### File I/O
```python
# Read entire file
with open('file.txt', 'r') as f:
    content = f.read()

# Read line by line
with open('file.txt', 'r') as f:
    for line in f:
        print(line.rstrip('\n'))

# Write file
with open('file.txt', 'w') as f:
    f.write('Hello\n')
    f.write('World\n')

# Append to file
with open('file.txt', 'a') as f:
    f.write('More text\n')
```

### Regular Expressions
```python
import re

# Match at start
if re.match(r'pattern', text):
    print("Matches!")

# Search anywhere
if re.search(r'pattern', text):
    print("Found!")

# Find all matches
matches = re.findall(r'\d+', text)

# Replace
result = re.sub(r'old', 'new', text)

# With groups
match = re.match(r'(\w+):(\d+)', 'name:123')
if match:
    word = match.group(1)  # 'name'
    num = match.group(2)   # '123'

# Common patterns
\w    # Word character (a-z, A-Z, 0-9, _)
\d    # Digit (0-9)
\s    # Whitespace
.     # Any character
+     # One or more
*     # Zero or more
?     # Zero or one
\     # Escape special char
[abc] # Any of a, b, or c
[^a]  # Not a
^     # Start of string
$     # End of string
()    # Capture group
```

### Walrus Operator (Python 3.8+)
```python
# Without walrus
match = re.match(r'pattern', text)
if match:
    value = match.group(1)

# With walrus (combined assign + test)
if match := re.match(r'pattern', text):
    value = match.group(1)

# In while loop
while (line := f.readline()):
    process(line)
```

### Common Built-in Functions
```python
len(obj)               # Length
str(obj)               # Convert to string
int(s)                 # Convert to integer
float(s)               # Convert to float
max(lst)               # Maximum value
min(lst)               # Minimum value
sum(lst)               # Sum of values
sorted(lst)            # Return sorted copy
reversed(lst)          # Return reversed iterator
enumerate(lst)         # Index, value pairs
zip(lst1, lst2)        # Pair up elements
range(n)               # 0 to n-1
range(start, end)      # start to end-1
range(start, end, step) # With step

# Type checking
type(obj)              # Get type
isinstance(obj, type)  # Check if obj is type
```

### String Formatting
```python
name = "Alice"
age = 30

# f-strings (preferred)
s = f"I'm {name}, age {age}"
s = f"Next year: {age + 1}"
s = f"{name:10}"       # Pad to width 10
s = f"{age:03d}"       # 030 (pad with zeros)

# .format()
s = "I'm {}, age {}".format(name, age)
s = "I'm {name}, age {age}".format(name=name, age=age)

# % formatting (old)
s = "I'm %s, age %d" % (name, age)
```

### Exception Handling
```python
try:
    result = 10 / 0
except ZeroDivisionError:
    print("Can't divide by zero!")
except Exception as e:
    print(f"Error: {e}")
else:
    print("No error")
finally:
    print("Always runs")
```

### Important Methods

#### String Methods
```python
s.upper()              # UPPER
s.lower()              # lower
s.strip()              # Remove whitespace
s.lstrip()             # Remove left whitespace
s.rstrip()             # Remove right whitespace
s.split(sep)           # Split into list
s.join(lst)            # Join list into string
s.replace(old, new)    # Replace substring
s.startswith(prefix)   # Check prefix
s.endswith(suffix)     # Check suffix
s.isdigit()            # All digits?
s.isalpha()            # All letters?
```

#### List Methods
```python
lst.append(x)          # Add to end
lst.insert(i, x)       # Insert at index
lst.remove(x)          # Remove first x
lst.pop()              # Remove & return last
lst.pop(i)             # Remove & return at i
lst.clear()            # Remove all items
lst.sort()             # Sort in place
lst.reverse()          # Reverse in place
lst.count(x)           # Count occurrences
lst.index(x)           # Find first index
```

#### Dictionary Methods
```python
d.get(key, default)    # Get with default
d.keys()               # All keys
d.values()             # All values
d.items()              # Key-value pairs
d.update(other)        # Merge dictionaries
d.pop(key)             # Remove & return value
d.clear()              # Remove all items
```

## DDL Converter Specific Patterns

### Parse SQL Pattern
```python
# Match CREATE TABLE
if match := re.match(r'CREATE TABLE \[(\w+)\]\.\[(\w+)\]', line, re.IGNORECASE):
    schema = match.group(1)
    table = match.group(2)
```

### Build Output Pattern
```python
output = []
output.append('-- Comment')
output.append(f'CREATE TABLE {schema}.{table} (')

for col in columns:
    output.append(f'    {col}')

output.append(');')

sql = '\n'.join(output)
```

### Abbreviation Pattern
```python
abbreviations = {
    'Number': 'NBR',
    'Name': 'NAM'
}

for full, abbr in abbreviations.items():
    if full in text:
        text = text.replace(full, abbr)
```

### File Processing Pattern
```python
with open('input.sql', 'r', encoding='utf-8') as f:
    content = f.read()

# Process content...

with open('output.sql', 'w', encoding='utf-8') as f:
    f.write(result)
```

## Tips & Tricks

### Debugging
```python
# Print variable
print(f"DEBUG: x = {x}")

# Print type
print(f"Type: {type(x)}")

# Print all attributes
print(dir(obj))
```

### Common Mistakes
```python
# ❌ Wrong
if x = 5:  # Use == not =

# ✅ Correct
if x == 5:

# ❌ Wrong
lst = [1, 2, 3]
lst[3]  # IndexError (only 0-2 exist)

# ✅ Correct
lst[2]  # Last element

# ❌ Wrong
d = {'a': 1}
d['b']  # KeyError

# ✅ Correct
d.get('b', 0)  # Returns 0 if missing
```

### Best Practices
```python
# Use f-strings for formatting
s = f"Value: {x}"  # ✅
s = "Value: " + str(x)  # ❌ (slower)

# Use 'with' for files
with open('file.txt') as f:  # ✅ (auto-closes)
    content = f.read()

f = open('file.txt')  # ❌ (must remember to close)
content = f.read()
f.close()

# Use list comprehensions
squares = [x*x for x in range(5)]  # ✅

squares = []  # ❌ (more verbose)
for x in range(5):
    squares.append(x*x)
```

## Learn More

- **Python Docs:** https://docs.python.org/3/
- **Python Tutor:** http://pythontutor.com/ (visualize code execution)
- **Regex Tester:** https://regex101.com/
- **Practice:** https://leetcode.com/, https://hackerrank.com/

---

**Remember:** The best way to learn is by doing! Try modifying the converter script and see what happens.
