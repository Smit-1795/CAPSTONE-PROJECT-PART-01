# CAPSTONE-PROJECT-PART-01
Q: 1
Part 1 — Data Foundations: SQL Extraction, Cleaning & Outlier Audit

## Student Details

Name: YOUR NAME

Course: YOUR COURSE

Subject: Data Foundations

Software Used:
- SQLite
- Python 3
- Pandas
- SciPy

---

# Dataset

The dataset used for this assignment is based on the Northwind business database.

The database consists of multiple related tables. For SQL tasks, the Customers and Orders tables were used to demonstrate primary key and foreign key relationships. For data cleaning and outlier analysis, the Invoices table was exported as a CSV because it contains continuous numeric variables required for statistical analysis.

---

# Database Schema

## Customers Table

Primary Key:
- CustomerID

## Orders Table

Primary Key:
- OrderID

Foreign Key:
- CustomerID → Customers(CustomerID)
- EmployeeID
- ShipVia



AS PER THE QUESTIONS IN THE ASSIGNMENT THERE WERE TOTAL 08 TASKS which consists of the below mentioned:

- WHERE using IN
- WHERE using NOT IN
- BETWEEN
- ORDER BY using two columns
- Subquery using NOT IN / NOT EXISTS
- LIKE query
- GROUP BY with HAVING
- INNER JOIN
- LEFT JOIN
- COUNT(DISTINCT)
- GROUP BY child count
- Orphan check
- Outlier Detection using IQR & Z-SCORE

All queries executed successfully.



# Join Justification

## INNER JOIN

The Orders table was joined with Customers to retrieve only those customers who have corresponding orders.

## LEFT JOIN

Customers was placed on the left side of the LEFT JOIN to retain all customer records, including customers who have not placed any orders.

---

# Referential Integrity

Three validation queries were executed.

## 1. COUNT(DISTINCT)

The COUNT(DISTINCT CustomerID) query was used as an initial sanity check.

## 2. Grouped Child Count

The Orders table was grouped by CustomerID to determine how many orders belong to each customer.

Result:
The relationship between Customers and Orders is One-to-Many.

## 3. Orphan Check

An orphan check was performed to identify any Orders whose CustomerID does not exist in the Customers table.

Result:
No orphan records were found.

---

# Data Cleaning

The SQL join result was exported to CSV and cleaned using Python.

# Missing Values

Missing values were identified using

df.isnull().sum()

The percentage of missing values was also calculated for every column.

---

## Imputation Strategy

### Numeric Columns

Missing values were replaced using the Median.

Reason:

Median is less affected by extreme values (outliers) than the Mean and therefore provides a more robust estimate.

### Categorical Columns

Missing values were replaced using the Mode (most frequent value).

---

## Duplicate Removal

Duplicate rows were detected using

drop_duplicates()

The number of rows before and after duplicate removal was reported.

---

# Continuous Numeric Measures

The following columns were selected for outlier detection:

- UnitPrice
- Quantity
- Discount
- ExtendedPrice
- Freight

The following columns were excluded because they are identifiers, text fields or date fields:

- CustomerID
- OrderID
- ProductID
- CustomerName
- ProductName
- ShipName
- Address
- City
- Country
- OrderDate
- RequiredDate
- ShippedDate

---

# Outlier Detection

Two methods were applied.

## IQR Method

The following formula was used:

IQR = Q3 − Q1

Lower Fence = Q1 − 1.5 × IQR

Upper Fence = Q3 + 1.5 × IQR

Rows lying outside the fences were counted as outliers.

### IQR Results

| Column | Outlier Count |
|---------|--------------:|
| UnitPrice | 31622 |
| Quantity | 49 |
| Discount | 838 |
| ExtendedPrice | 40922 |
| Freight | 0 |

---

## Z-score Method

Z-score was calculated using

Z = (x − mean) / standard deviation

Rows with

|Z| > 3

were considered outliers.

### Z-score Results

| Column | Outlier Count |
|---------|--------------:|
| UnitPrice | 7905 |
| Quantity | 77 |
| Discount | 837 |
| ExtendedPrice | 10553 |
| Freight | 0 |

---

# Comparison of IQR and Z-score

The IQR and Z-score methods produced different outlier counts.

The IQR method identified more outliers in UnitPrice and ExtendedPrice because it is based on quartiles and is less influenced by extreme values.

The Z-score method identified slightly more outliers for Quantity because it depends on the mean and standard deviation.

Both methods produced almost identical results for Discount and no outliers were detected in Freight.

---

# Conclusion

The dataset was successfully extracted using SQL, validated for referential integrity, exported to CSV, cleaned using Python, and audited for outliers using both the IQR and Z-score methods. All assignment requirements were completed successfully.
