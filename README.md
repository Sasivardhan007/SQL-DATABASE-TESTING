# PROJECT 3 – SQL DATABASE TESTING

## 1. Project Overview
This project focuses on testing an e-commerce database using MySQL. The objective was to validate database functionality, data integrity, constraints, relationships, and negative test scenarios.

## 2. Project Objective
- Verify database table structures.
- Validate primary key and foreign key constraints.
- Test NOT NULL and UNIQUE constraints.
- Identify invalid data entries.
- Perform positive and negative database testing.
- Identify defects and verify fixes using SQL queries.

## 3. Tools Used
- MySQL Server
- MySQL Workbench
- Microsoft Excel
- Jira

## 4. Database Details
**Database Name:** ecommerce_testing

**Tables Created:**
1. Customers
2. Products
3. Orders

### Customers Table
- customer_id – Primary Key
- customer_name – NOT NULL
- email – UNIQUE
- city
- age

### Products Table
- product_id – Primary Key
- product_name – NOT NULL
- price
- stock_quantity
- category

### Orders Table
- order_id – Primary Key
- customer_id – Foreign Key
- product_id – Foreign Key
- order_date
- quantity
- total_amount

## 5. Testing Scenarios
A total of 8 test cases were executed.

| Test Case ID | Test Scenario | Result |
|---|---|---|
| TC_DB_01 | Duplicate email validation | PASS |
| TC_DB_02 | NULL customer name validation | PASS |
| TC_DB_03 | Invalid customer foreign key | PASS |
| TC_DB_04 | Invalid product foreign key | PASS |
| TC_DB_05 | Negative quantity validation | FIXED |
| TC_DB_06 | Negative total amount validation | FIXED |
| TC_DB_07 | Zero quantity validation | PASS |
| TC_DB_08 | Valid order insertion | PASS |

## 6. Defects Identified

### BUG_DB_01 – Negative Quantity Accepted
**Description:** The Orders table initially accepted negative values in the quantity column.

**Expected Result:** Negative quantities should not be accepted.

**Actual Result:** The database accepted a negative quantity.

**Fix:** Added a CHECK constraint:
`CHECK (quantity > 0)`

**Retest Result:** Negative and zero quantities were rejected.

**Jira ID:** BUG-7

**Status:** Fixed

### BUG_DB_02 – Negative Total Amount Accepted
**Description:** The Orders table initially accepted negative values in the total_amount column.

**Expected Result:** Negative total amounts should not be accepted.

**Actual Result:** The database accepted a negative total amount.

**Fix:** Added a CHECK constraint:
`CHECK (total_amount > 0)`

**Retest Result:** Negative total amounts were rejected.

**Jira ID:** BUG-8

**Status:** Fixed

## 7. SQL Concepts Practiced
- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- SELECT
- UPDATE
- DELETE
- WHERE
- ORDER BY
- COUNT
- INNER JOIN
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE Constraint
- NOT NULL Constraint
- CHECK Constraint

## 8. Test Execution Summary
- Total Test Cases Executed: 8
- Passed: 6
- Failed: 0 unresolved
- Defects Identified and Fixed: 2

Both identified defects were fixed using CHECK constraints and verified through retesting.

## 9. Final Verification
- Customers table: 5 records
- Products table: 5 records
- Orders table: 6 records
- JOIN query successfully retrieved order details along with customer and product information.
- Database constraints were verified through positive and negative test scenarios.

## 10. Key Learning Outcomes
- Gained practical experience in SQL database testing.
- Learned to validate database constraints and relationships.
- Practiced positive and negative testing.
- Identified database defects and verified fixes.
- Learned to document test cases and execution results in Excel.
- Practiced defect tracking using Jira.

## 11. Project Conclusion
Successfully completed SQL Database Testing on an e-commerce database using MySQL Workbench. Tested data integrity, database constraints, table relationships, and invalid data scenarios. Identified two defects, implemented fixes using CHECK constraints, and verified the results through retesting.

**Project Type:** Self-Learning / Practical QA Testing Project  
**Role:** QA Tester – Database Testing
