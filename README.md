
# DataDigger – SQL Database Management Project

## Overview

DataDigger is a relational database management project developed using SQL. It demonstrates the practical implementation of database design, data manipulation, data retrieval, and relational integrity through a customer order management system.

The project is structured around four interconnected tables: Customers, Orders, Products, and OrderDetails. It simulates a basic business environment where customer information is maintained, orders are recorded, products are managed, and individual order details are tracked.

The primary objective is to strengthen practical SQL skills by working with real-world database operations and understanding how related data is stored, managed, and retrieved efficiently.

## Technologies Used

- **Database Language:** SQL
- **Database Management System:** MySQL-compatible SQL syntax
- **Concepts:** Relational Database Management, CRUD Operations, Aggregate Functions, Constraints, and Data Filtering

## Database Structure

The project consists of four tables, each serving a specific purpose within the database.

| Table Name | Description |
|---|---|
| Customers | Stores customer details, including customer names, email addresses, and residential addresses. |
| Orders | Maintains customer order information, including order dates and total amounts. |
| Products | Stores product information, pricing, and available inventory. |
| OrderDetails | Records the products included in each order, along with their quantities and subtotals. |

## Database Relationships

The database follows a relational structure using primary keys and foreign keys to establish connections between tables.

### Entity Relationship Overview

```text
Customers
    |
    | CustomerID (Primary Key)
    |
    | One-to-Many
    |
   Orders
    |
    | OrderID (Primary Key)
    |
    | One-to-Many
    |
OrderDetails
    |
    | ProductID (Foreign Key)
    |
    | Many-to-One
    |
 Products
```

### Key Relationships

- **Customers and Orders:** A customer can place multiple orders. Each order references a customer through CustomerID.
- **Orders and OrderDetails:** An order can contain multiple order detail records. OrderID establishes this relationship.
- **Products and OrderDetails:** A product can appear in multiple order detail records. ProductID connects the two tables.

### Constraints Implemented

- `PRIMARY KEY` – Ensures each record has a unique identifier.
- `FOREIGN KEY` – Maintains referential integrity between related tables.
- `NOT NULL` – Prevents mandatory fields from containing NULL values.
- `UNIQUE` – Prevents duplicate email addresses in the Customers table.

## SQL Concepts and Operations Implemented

### 1. Database and Table Creation

- Created a database named `Project1`.
- Created four relational tables.
- Defined appropriate column data types.
- Established primary key and foreign key relationships.
- Applied constraints to maintain data consistency.

### 2. Data Insertion

Used `INSERT INTO` statements to populate all four tables with sample records.

- Inserted customer information.
- Added customer orders with corresponding dates and amounts.
- Added product details with different prices and stock quantities.
- Recorded individual products associated with customer orders.

### 3. Data Retrieval

Used `SELECT` statements to retrieve information from database tables.

Examples include:

- Retrieving all customer records.
- Displaying all available products.
- Retrieving orders placed by a particular customer.
- Finding customers whose names begin with a specific string.
- Retrieving orders within a specified date range.

### 4. Data Modification

Used `UPDATE` statements to modify existing records.

Examples include:

- Updating a customer's address.
- Modifying an order's total amount.
- Changing the price of a specific product using its ProductID.

### 5. Data Deletion

Used `DELETE` statements to remove records based on specific conditions.

Examples include:

- Deleting a customer using CustomerID.
- Removing an order using OrderID.
- Deleting products with zero available stock.

### 6. Filtering and Sorting

Implemented SQL filtering and sorting operations using:

- `WHERE` – Filters records based on specified conditions.
- `LIKE` – Searches for records matching a particular text pattern.
- `BETWEEN` – Retrieves values within a specified range.
- `ORDER BY` – Sorts records in ascending or descending order.

### 7. Aggregate Functions

Used aggregate functions to perform calculations and summarize database information.

| Function | Implementation |
|---|---|
| `SUM()` | Calculates total revenue from order details. |
| `COUNT()` | Counts how many times each product appears in order details. |
| `MAX()` | Retrieves the highest order amount or product price. |
| `MIN()` | Retrieves the lowest order amount or product price. |
| `AVG()` | Calculates the average order amount. |

### 8. Grouping and Limiting Results

- `GROUP BY` – Groups records based on ProductID.
- `LIMIT` – Restricts the number of records returned.
- `HAVING` – Filters grouped records based on aggregate conditions.

## Key SQL Queries

The following queries demonstrate some of the important database operations implemented in DataDigger.

### 1. Retrieve Customers Whose Names Start With Alice

```sql
SELECT *
FROM Customers
WHERE Name LIKE 'Alice%';
```

### 2. Retrieve Orders Within a Specific Date Range

```sql
SELECT *
FROM Orders
WHERE OrderDate BETWEEN '2026-02-01' AND '2026-02-28';
```

### 3. Retrieve Highest, Lowest, and Average Order Amount

```sql
SELECT
    MAX(TotalAmount) AS HighestAmount,
    MIN(TotalAmount) AS LowestAmount,
    AVG(TotalAmount) AS AverageAmount
FROM Orders;
```

### 4. Retrieve Products Within a Specific Price Range

```sql
SELECT *
FROM Products
WHERE Price BETWEEN 500 AND 2000;
```

### 5. Calculate Total Revenue

```sql
SELECT
    SUM(SubTotal) AS RevenueGenerated
FROM OrderDetails;
```

### 6. Retrieve the Top 3 Most Ordered Products

```sql
SELECT
    ProductID,
    COUNT(ProductID) AS TotalOrders
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalOrders DESC
LIMIT 3;
```

### 7. Count How Many Times Each Product Has Been Ordered

```sql
SELECT
    ProductID,
    COUNT(ProductID) AS TotalOrders
FROM OrderDetails
GROUP BY ProductID;
```

## Data Integrity and Constraint Handling

An important aspect of this project is understanding how foreign key constraints maintain consistency across related tables.

For example:

- An order cannot reference a CustomerID that does not exist in Customers.
- An order detail cannot reference an OrderID that does not exist in Orders.
- An order detail cannot reference a ProductID that does not exist in Products.

The project also demonstrates the impact of deleting referenced records and how foreign key constraints can prevent invalid data insertion.

Comments are included in the SQL script to explain intentionally skipped record IDs and potential foreign key constraint violations.

## Project Structure

```text
DataDigger/
│
├── DataDigger.sql
└── README.md
```

- **DataDigger.sql** – Contains database creation, table definitions, sample data, and SQL queries.
- **README.md** – Provides project documentation and an overview of the implemented concepts.

## How to Run the Project

1. Install and open MySQL Workbench or another compatible SQL environment.
2. Open the `DataDigger.sql` file.
3. Execute the database creation and selection statements.
4. Execute the table creation statements.
5. Run the INSERT statements to populate the tables.
6. Execute the remaining SQL queries to explore the database operations.

**Note:** The script uses MySQL-style `CREATE DATABASE` and `USE` statements. Some syntax may require modification when using other database systems.

## Learning Outcomes

Working on DataDigger provided practical experience with:

- Designing and implementing relational databases.
- Understanding primary keys and foreign key relationships.
- Performing CRUD operations.
- Applying constraints to maintain data integrity.
- Using aggregate functions for data analysis.
- Filtering and sorting records using SQL conditions.
- Grouping records and analyzing aggregated results.
- Understanding foreign key constraint violations.
- Writing SQL queries to solve common database management problems.

## Conclusion

DataDigger demonstrates the practical application of SQL in managing a relational database for a customer order management system.

By implementing interconnected tables and performing various database operations, the project establishes a strong foundation in relational database management and SQL query writing.

It represents a hands-on approach to learning SQL, with an emphasis on database design, data integrity, and retrieving meaningful information from structured datasets.



- Uvesh Ansari
