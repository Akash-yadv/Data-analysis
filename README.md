# Internship Task 4: SQL for Data Analysis  

This project demonstrates the use of *SQL for data analysis* through a step-by-step example using an *E-Commerce database*.  
It covers *database design, data cleaning, joins, aggregate functions, and analytical queries* for real-world insights.  

---

## 📂 Project Structure  
The script includes the following steps:  

### *1. Database Setup*  
- Create a database ecommerce.  
- Drop existing tables to avoid conflicts.  
- Create 4 main tables:  
  - Users  
  - Orders  
  - Products  
  - Order_Items  

### *2. Insert Sample Data*  
- Example users, orders, products, and order items are inserted.  
- Includes cases like NULL values and extra spaces in product names/categories to show *data cleaning*.  

### *3. Data Cleaning*  
- Handle NULL values by replacing them with the *mean order amount*.  
- Remove extra spaces from product names and categories.  

### *4. Analysis Queries*  
The script demonstrates multiple SQL queries for analysis:  
- *Filter Queries*: Orders greater than 1000.  
- *Aggregations*: Total and average spent by users.  
- *Joins*: INNER JOIN (users with orders) & LEFT JOIN (all users).  
- *Subquery*: Users who spent more than the average.  
- *Aggregate Functions*: Total revenue, average revenue.  
- *Per User Analysis*: Average revenue per user.  
- *Views: Create a view for **Top 5 Spenders*.  
- *Indexing*: Add index on Orders(user_id) for performance optimization.  

---

## 🛠 Features  
✔ End-to-end SQL workflow (from schema design to optimization)  
✔ Data cleaning using TRIM, COALESCE, and UPDATE  
✔ Demonstrates joins, subqueries, grouping, and aggregate functions  
✔ Performance improvement with *Indexing*  
✔ Business-oriented queries like top spenders, revenue analysis  

---

## 🚀 How to Run  
1. Copy the script into your SQL editor (MySQL/SQL Server/PostgreSQL).  
2. Run from *top to bottom* (database creation → table creation → data insertion → queries).  
3. View results of each analysis step.  


---

## 📌 Use Cases  
- Internship/learning project for *SQL data analysis*  
- Practice for *data cleaning, joins, aggregations*  
- Foundation for *E-Commerce analytics dashboards*  

---

## Author  
👤 *Akash Yadav*  
💻 Internship SQL Data Analysis Project (Task 4)
