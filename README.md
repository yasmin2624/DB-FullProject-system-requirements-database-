# 📚 Database Full Project (Library Management System)

## 📌 Overview
This project is a **Database System** for managing a **Library**, developed as part of an exam with two phases:  
1. **System Requirements & ERD/Mapping**  
2. **Database Implementation & Queries**  

The goal is to design and implement a relational database that can manage employees, users, books, authors, publishers, borrowing records, and library floors/shelves efficiently.

---

## 🛠️ Phase 1: System Requirements & ERD
- Designed an **Entity-Relationship Diagram (ERD)** for the library system.  
- Created the **schema mapping** to translate the ERD into relational tables.  
- Covered entities such as:
  - **Employees** (with supervisor relationships)  
  - **Users** (library members)  
  - **Books, Authors, and Publishers**  
  - **Floors, Shelves, and Categories**  
  - **Borrowing Records**  

---

## 🛠️ Phase 2: Database Implementation
Implemented the database and executed different SQL requirements, including:

- **Queries**:
  - Search for employees, users, and books.  
  - Aggregate queries (e.g., total programming books, borrowed books, payments).  
  - Joins across multiple tables for reports.  

- **Functions**:
  - Check if a number is even/odd.  
  - Return book titles by category.  
  - Validate user name duplication.  
  - Format dates dynamically.  

- **Stored Procedures**:
  - Manage book counts per category.  
  - Update floor managers dynamically.  

- **Views**:
  - Filter employees by city (Alex, Cairo).  
  - Count of books per shelf.  
  - Shelves with max books.  
  - Manager-floor assignments with hiring conditions.  

- **Triggers**:
  - Validate returned books and apply late fees.  
  - Restrict insert/update/delete on the Employee table.  

- **Referential Integrity Tests** to check behavior on insert, update, and delete.  

- **Security**:
  - Created login accounts with restricted permissions.  

---

## 📂 Project Structure

├── Database Exam part1.pdf # System requirements & ERD instructions

├── Database Exam Part 02.pdf # Database queries & requirements

├── ERD_Diagram.png (optional) # ERD diagram created

├── SQL_Scripts/ # All queries, functions, SPs, views, triggers

├── README.md # Project documentation


---

## 🚀 Technologies Used
- **MS SQL Server**  
- **SQL (DDL, DML, DQL, DCL, TCL)**  
- **Backup & Restore** for database files  

---

## 📊 Key Highlights
- Full database lifecycle: **requirements → ERD → schema → implementation → testing**.  
- Covers **queries, functions, stored procedures, views, triggers, referential integrity, and security**.  
- Real-world scenario: **Library Management System**.  

---

## 👩‍💻 Author
- **Yasmin Hossam** ([@yasmin2624](https://github.com/yasmin2624))  
