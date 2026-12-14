# Shipping & Logistics Database System

**Please note:** This is a student coursework project built solely to simulate an e-commerce shipping workflow. It is not affiliated with Amazon, its stock, or any of its official services. The name "Amazon" is used strictly as a case study example for simulation purposes.

## Overview

A relational database project developed for the Database Systems course in the Department of Information Systems, College of Computer and Information Sciences, Princess Nourah bint Abdulrahman University (PNU).

The project covers four phases of database development:
- **Conceptual Design (ERD):** Models five main entities (`Customer`, `Order`, `Product`, `Delivery_Company`, and the weak entity `Shipment`) with their attributes and relationships.
- **Logical Design (Relational Schema):** Maps the ERD into relational tables with primary and foreign key constraints.
- **Physical Implementation (DDL & Insertions):** Creates the tables in Oracle SQL (`CREATE TABLE`) and populates them with sample records (`INSERT INTO`).
- **Queries (DML):** Includes six reporting queries using `JOIN`, subqueries, `GROUP BY`, and `HAVING` clauses.

## Relational Schema

```text
Customer(FirstName, LastName, Phone_Number, E-mail, Account_ID)
AmazonOrder(Order_Number, Payment_Method, Account_ID, Order_Date)
Product(Product_ID, Price, Weight, Order_Number)
Delivery_Company(Name, Region)
Shipment(Shipment_ID, Name, Order_Number, Tracking_Number, SoCountry, SoCity, SoStreet, SoZipCode, DestCountry, DestCity, DestStreet, DestZipCode)
