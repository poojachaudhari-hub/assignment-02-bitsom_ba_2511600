# ETL Decisions

### Decision 1 – Date Format Standardization
Problem: The raw dataset had inconsistent date formats (e.g., DD-MM-YYYY and MM/DD/YYYY).
Resolution: Converted all date values into standard YYYY-MM-DD format and stored them in the date dimension table.

### Decision 2 – Handling NULL Values
Problem: Some fields like category and store name contained NULL or missing values.
Resolution: Replaced NULL values with default labels such as 'Unknown' or removed invalid records where necessary.

### Decision 3 – Category Standardization
Problem: Category names had inconsistent casing (e.g., electronics, Electronics, ELECTRONICS).
Resolution: Standardized all category values to proper case (Electronics, Clothing, Groceries) before loading into dimension tables.