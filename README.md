# Yumy Yumy Restaurant Database System

## Project Overview
This project represents a comprehensive database system designed for a small restaurant called "Yumy Yumy" using Microsoft SQL Server. The system efficiently handles all core restaurant operations, including dine-in and delivery orders, menu item management, payment handling, staff management, inventory tracking, and supplier operations.

## Database Design
The database consists of 12 fully normalized tables connected using proper one-to-many and one-to-one relationships to ensure data consistency and integrity.

**Key Entities:**
*   **Customer & Employee:** Manages delivery customer data and staff details.
*   **DiningTable, OrderHeader, OrderItem:** Handles dine-in/delivery orders and their specific itemized details.
*   **Product & Category:** Manages the restaurant's menu availability and pricing.
*   **Inventory, Supplier, PurchaseOrder:** Tracks stock levels, reorder limits, and supplier restocking operations.
*   **Payment:** Manages order transactions (Cash, Card, IBAN).

## Entity Relationship Diagram (ERD)
![Yumy Yumy ERD](YUMY_ERD.png)

## Technical Highlights
*   **Relational Database Design:** Applied primary/foreign keys and normalization techniques.
*   **Complex Queries:** Utilized advanced `JOIN` operations, aggregate functions (`SUM`, `COUNT`, `AVG`), and `GROUP BY` clauses for robust reporting (e.g., best-selling products, daily total sales).
*   **Stored Procedures:** Developed custom procedures (`sp_AddCustomer`, `sp_CreateOrder`, `sp_DailySales`) to automate frequent business transactions.
