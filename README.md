# Hospital Management System

A SQL-based hospital management system built using MySQL and XAMPP.

## Project Overview
This project manages hospital operations including doctors, patients,
appointments, medical records, and rooms using a relational database.

## Database Tables
- **departments** — hospital departments with location and contact
- **doctors** — doctor info, specialization, salary, availability
- **patients** — patient details, blood group, emergency contact
- **appointments** — doctor-patient appointments with status tracking
- **medical_records** — diagnosis, prescription, treatment history
- **rooms** — room types, occupancy, and daily charges

## Technologies Used
- MySQL (MariaDB 10.4)
- XAMPP / phpMyAdmin

## How to Run
1. Install XAMPP and start Apache and MySQL
2. Open phpMyAdmin at http://localhost/phpmyadmin
3. Create a new database called `hospital_db`
4. Import `schema.sql` to create all tables
5. Import `sample_data.sql` to add sample data
6. Run queries from `queries.sql` to explore the data

## SQL Concepts Used
- INNER JOIN and LEFT JOIN
- GROUP BY and ORDER BY
- Aggregate functions — COUNT, SUM, AVG
- Foreign Keys and Constraints
- ENUM data types
- Subqueries