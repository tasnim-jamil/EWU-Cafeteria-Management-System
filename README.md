# EWU Cafeteria Management System

A comprehensive database-driven application built for **CSE302: Database Systems**. This project simulates a real-world cafeteria scenario at **East West University**, providing a seamless ordering experience for students and efficient management tools for administrators.

## 🚀 Key Features

### 👨‍💼 Admin Dashboard (Full CRUD)
- **Menu Management:** Add, Update, and Delete food items in real-time.
- **Order Monitoring:** View all student orders, including timestamps and total bills.
- **Categorization:** Manage items based on categories (Breakfast, Lunch, Drinks).

### 🎓 Student & Faculty Dashboard
- **Digital Menu:** Browse a dynamic list of 200+ available food items.
- **Easy Ordering:** Place orders instantly with a detailed confirmation message.
- **Order History:** View personal order history and total bill summaries under "My Orders".
- **Instructional Flow:** Step-by-step guidance on payment and token collection.

### 🔐 System Features
- **Role-Based Access:** Distinct interfaces for Admin and Users.
- **Responsive Navigation:** Smooth Logout functionality with adaptive layouts for all screen sizes.
- **Data Integrity:** Fully normalized database (3NF) to prevent redundancy.

## 🛠️ Tech Stack
- **Frontend:** Python (Tkinter GUI Library)
- **Backend:** MySQL (Managed via XAMPP)
- **Database Connector:** `mysql-connector-python`
- **Editor:** Visual Studio Code

## 📊 Database Design
The system architecture is based on a robust Entity-Relationship (ER) model.
- **ER Diagram:** [ER_Diagram.png]
- **Relational Model:** [Relational_Model.png]
- **Script:** Full database setup included in `database_setup.sql`.

## ⚙️ Installation & Setup
1. **Clone the Repo:** Download or clone this repository.
2. **Setup Database:** Open XAMPP, start MySQL, and import the `database_setup.sql` file via phpMyAdmin.
3. **Install Dependencies:**
   ```bash
   pip install mysql-connector-python
