````md
# Company Technical Assessment – .NET 9 Console Application

This repository contains solutions for the technical assessment provided by the company.  
The goal of this submission is to demonstrate **strong problem-solving skills, clean code practices,
and production-oriented system design**.

The focus is intentionally kept on **core logic and design** rather than framework-heavy implementations.

---

## 🔧 Technology Stack

- **.NET 9**
- **C#**
- **SQL Server**
- **.NET Console Application**

---

## 📁 Project Structure

```text
Musafir_Assignments/
│
├── Question1_FruitFilter/
│   └── FruitFilter.cs
|
├── Question2_DatabaseDesign/
│   ├── DatabaseSchema.sql
│   └── MirrorManagementDB_diagram.png
|
├── Question3_LinkedList/
│   └── FindNthFromEnd.cs
|
├── Question4_CompareValues/
│   └── CompareValues.cs
|
├── Program.cs
└── Musafir_Assignments.sln
```
````

---

## Design Decisions

### Why a Console Application?

A console-based approach was chosen to keep the focus on **core problem-solving and algorithms**.
This avoids unnecessary framework boilerplate and makes the solution **easy to review, run, and evaluate**.
It also reflects real-world engineering judgment by choosing the right tool for the task.

---

## Questions Covered

### 1) Unique Fruit Filtering

Filters fruits that appear **exactly once** across two input lists by combining and grouping values.

---

### 2) Database Design – Order & Production Tracking System

A normalized relational database schema designed to manage:

- Sales representatives
- Products (Small, Medium, Large)
- Orders and order items
- Production status tracking
- Delivery tracking

#### Audit Columns

All tables include standard audit fields:

- `CreatedAt`
- `CreatedBy`
- `UpdatedAt`
- `UpdatedBy`
- `IsDeleted` (soft delete support)

These fields support traceability, operational monitoring, and production-readiness.
The SQL script also includes **safe database creation logic** using `IF NOT EXISTS`.

---

### 3) Linked List – Nth Node from End

Finds the N-th node from the end of a singly linked list using an optimal **two-pointer technique**.

- Time Complexity: `O(n)`
- Space Complexity: `O(1)`

---

### 4) Compare Two Values Without Conditionals

Determines which variable (`A` or `B`) holds the greater value **without using if-else statements or the ternary operator**.
This is achieved using mathematical evaluation and mapping logic.

---

## How to Run the Project

Ensure **.NET 9 SDK** is installed.

```bash
dotnet run Musafir_Assignments
```

The console output will display the results for all implemented questions.

---

## Database Script

The database schema can be found at:

```text
Musafir_Assignments/Question2_DatabaseDesign/DatabaseSchema.sql
```

This script can be executed directly in **SQL Server Management Studio (SSMS)**.

---

## Notes

- The solution emphasizes **clarity, maintainability, and correctness**
- Overengineering was intentionally avoided
- The structure allows easy extension into a Web API or UI layer if required in the future
