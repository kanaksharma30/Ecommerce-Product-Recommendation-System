# E-Commerce Product Recommendation System

## Project Overview

This project is a PostgreSQL-based E-Commerce Product Recommendation System that analyzes customer purchase transactions and identifies products that are frequently bought together using Market Basket Analysis techniques.

The system helps businesses understand customer buying behavior and generate product recommendations.

---

## Database Tables

### Customers

Stores customer information.

Attributes:

* customer_id
* name
* email
* join_date

### Products

Stores product details.

Attributes:

* product_id
* name
* category
* price

### Orders

Stores customer order information.

Attributes:

* order_id
* customer_id
* order_date
* total_amount

### Order_Items

Stores products included in each order.

Attributes:

* order_item_id
* order_id
* product_id
* quantity
* unit_price

---

## Features Implemented

### Queries

1. Find top 10 product pairs most frequently purchased together.
2. Identify customers who bought Product A but never Product B.
3. Display top 3 most commonly co-purchased products for each product.
4. Calculate average order value per customer.
5. Find products not purchased during the last six months.

### Stored Procedure

* Updates product affinity scores based on customer purchase patterns.

### Trigger

* Automatically updates order total whenever a new item is added to an order.

---

## Technologies Used

* PostgreSQL
* pgAdmin 4
* SQL
* GitHub

---

## ER Diagram

The database contains the following relationships:

Customers → Orders

Orders → Order_Items

Products → Order_Items

---

## Project Structure

Ecommerce-Product-Recommendation-System/

* ecommerce_recommendation.sql
* README.md
* ER_Diagram.png
* Query_Output_1.png
* Query_Output_2.png
* Query_Output_3.png
* Query_Output_4.png
* Query_Output_5.png

---

## Author

Kanak Sharma

Internship SQL Project
