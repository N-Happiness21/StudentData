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
Students (1) -< modules (many)

One student can be linked to many modules. Each module belongs to one student.

---

## Script Walkthrough

The script (`create database.sql`) runs in the following order:

1. **Create database** — `student_management_and_tracking`
2. **Create tables** — `students` and `modules`
3. **Insert sample data** — 5 students and 5 modules
4. **Verify data** — `SELECT *` on both tables
5. **Add NOT NULL constraints** to `students` columns
6. **Add NOT NULL constraints** to `modules` columns
7. **Drop the primary key** on `modules`
8. **Make `moduleType` nullable** again
9. **Add `moduleTextbook` column** with default `0`
10. **Create view** `student_modules`
11. **Create stored procedure** `sp_GetStudentModules`
12. **Run example queries**

---

## Sample Data

### Students

| studentID | First Name | Last Name | Gender | Address |
|---|---|---|---|---|
| 1 | Angela | Ndlovu | Female | 28 Peddington road, Protea Glen, Soweto, 1321 |
| 2 | Moon | Sky | Female | 12 Apple Street, Tsakane, Brakpan, 1550 |
| 3 | Khaya | Bembe | Male | 07 Empire road, Ormonde, Johannesburg, 1000 |
| 4 | Sihle | Smith | Male | 45677 Castle street, Duduza, Nigel, 1655 |
| 5 | Samantha | Valdez | Female | 23456 Orange road, Kwa-Thema, Springs, 1976 |

### Modules

| moduleName | moduleCode | moduleType | moduleLecturer | studentID |
|---|---|---|---|---|
| Programming | PROG6212 | Practical | E Nedows | 1 |
| IT Project Management | IPMA6212 | Theory | Sizwe M | 2 |
| System Analysis and Design | SAND6221 | Theory | Andy S | 3 |
| Database | DATA6222 | Practical | Hope Zulu | 4 |
| Human Computer Interaction | HCIN6222 | Practical | John Green | 5 |

---

## View: `student_modules`

Joins `students` and `modules` to show each student's name alongside their module code and lecturer.

```sql
CREATE VIEW student_modules AS
SELECT s.studentFName, s.studentLName, m.moduleCode, m.moduleLecturer
FROM students s
INNER JOIN modules m ON s.studentID = m.studentID;
```

## Procedure: `sp_GetStudentModules`

Returns all modules for a given `studentID`

```sql
CREATE PROCEDURE sp_GetStudentModules
    @StudentID INT
AS
BEGIN
    SELECT
        s.studentID,
        s.studentFName,
        s.studentLName,
        m.moduleName,
        m.moduleCode,
        m.moduleType,
        m.moduleLecturer
    FROM students s
    INNER JOIN modules m ON s.studentID = m.studentID
    WHERE s.studentID = @StudentID;
END;

EXEC sp_GetStudentModules @StudentID = 1;
```

## Queries: `student_modules`

Filter `students` taking Practical modules

```sql
SELECT
    s.studentFName,
    s.studentLName,
    m.moduleName,
    m.moduleType
FROM students s
INNER JOIN modules m
    ON s.studentID = m.studentID
WHERE m.moduleType = 'Practical';;
```

## Author

**Ntokozo Happiness Tshabalala** 





