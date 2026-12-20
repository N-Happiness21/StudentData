# Student Management and Tracking Database

A SQL Server database project for managing students and the modules they are enrolled in. The script creates the database, tables, sample data, constraints, a view, and a stored procedure.

---

## Overview

This project demonstrates core SQL Server concepts:

- Database and table creation
- Primary keys and foreign keys
- `IDENTITY` auto-incrementing columns
- `NOT NULL` constraints via `ALTER TABLE`
- Dropping and altering constraints
- Adding columns with default values
- Views
- Stored procedures
- Basic `SELECT` queries with `JOIN`, `LIKE`, and filtering

---

## Database Schema

### Table: `students`

Stores personal details of each student.

| Column | Type | Constraints |
|---|---|---|
| `studentID` | `INT IDENTITY(1,1)` | Primary Key |
| `studentFName` | `VARCHAR(500)` | NOT NULL |
| `studentLName` | `VARCHAR(500)` | NOT NULL |
| `studentGender` | `VARCHAR(50)` | NOT NULL |
| `studentAddress` | `VARCHAR(500)` | NOT NULL |

### Table: `modules`

Stores module details. Each module is linked to one student via `studentID`.

| Column | Type | Constraints |
|---|---|---|
| `moduleName` | `VARCHAR(500)` | Primary Key (dropped later in script) |
| `moduleCode` | `VARCHAR(100)` | NOT NULL |
| `moduleType` | `VARCHAR(200)` | NULLABLE (set NOT NULL, then reverted) |
| `moduleLecturer` | `VARCHAR(200)` | NOT NULL |
| `studentID` | `INT` | Foreign Key → `students(studentID)` |
| `moduleTextbook` | `VARCHAR(255)` | NOT NULL, DEFAULT `0` (added later) |

### Relationship


