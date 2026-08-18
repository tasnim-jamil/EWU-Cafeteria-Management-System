import tkinter as tk
from tkinter import messagebox, ttk
import mysql.connector

# =========================================================
# 1. DATABASE CONNECTION
# =========================================================
def connect_db():
    try:
        return mysql.connector.connect(
            host="localhost",
            user="root",
            password="",
            database="cafeteria_management"
        )
    except mysql.connector.Error as err:
        messagebox.showerror("Database Error", f"Error: {err}")
        return None

# =========================================================
# 2. LOGOUT LOGIC
# =========================================================
def logout(current_window):
    if messagebox.askyesno("Logout", "Are you sure you want to logout?"):
        current_window.destroy()
        open_login_window()

# =========================================================
# 3. LOGIN LOGIC
# =========================================================
def login_action(login_window, email_entry, password_entry):
    email = email_entry.get()
    password = password_entry.get()

    if email == "" or password == "":
        messagebox.showwarning("Input Error", "Please fill in all fields!")
        return

    db = connect_db()
    if db:
        cursor = db.cursor()
        query = "SELECT role, full_name, user_id FROM users WHERE email = %s AND password = %s"
        cursor.execute(query, (email, password))
        result = cursor.fetchone()

        if result:
            role, name, user_id = result
            messagebox.showinfo("Login Success", f"Welcome {name}!")
            login_window.destroy()
            if role == 'Admin':
                open_admin_dashboard()
            else:
                open_student_dashboard(user_id, name)
        else:
            messagebox.showerror("Login Failed", "Invalid email or password!")
        db.close()

# =========================================================
# 4. ADMIN DASHBOARD (Responsive UI)
# =========================================================
def open_admin_dashboard():
    admin_win = tk.Tk()
    admin_win.title("Admin Dashboard - Cafeteria Management")
    admin_win.geometry("1000x750")

    # --- TOP HEADER FRAME (Responsive) ---
    header_frame = tk.Frame(admin_win, bg="#ecf0f1", height=50)
    header_frame.pack(side="top", fill="x")

    tk.Label(header_frame, text="Admin Management Panel", font=("Arial", 18, "bold"), bg="#ecf0f1", fg="#2c3e50").pack(side="left", padx=20, pady=10)
    
    # Logout Button stays at the right corner regardless of window size
    tk.Button(header_frame, text="LOGOUT", command=lambda: logout(admin_win), bg="#e74c3c", fg="white", font=("Arial", 10, "bold"), padx=15).pack(side="right", padx=20)

    # --- CRUD Functions ---
    def refresh_food_table():
        for item in food_tree.get_children(): food_tree.delete(item)
        db = connect_db()
        cursor = db.cursor()
        cursor.execute("SELECT f.food_id, f.name, f.price, f.availability, c.category_name FROM food_items f LEFT JOIN categories c ON f.category_id = c.category_id")
        for row in cursor.fetchall(): food_tree.insert("", tk.END, values=row)
        db.close()

    def add_food():
        if name_var.get() == "" or price_var.get() == "":
            messagebox.showwarning("Error", "Fill all details")
            return
        db = connect_db(); cursor = db.cursor()
        cursor.execute("INSERT INTO food_items (name, price, category_id) VALUES (%s, %s, %s)", (name_var.get(), price_var.get(), cat_var.get()))
        db.commit(); db.close()
        refresh_food_table()

    def delete_food():
        selected = food_tree.selection()
        if not selected: return
        food_id = food_tree.item(selected)['values'][0]
        db = connect_db(); cursor = db.cursor()
        cursor.execute("DELETE FROM food_items WHERE food_id = %s", (food_id,))
        db.commit(); db.close()
        refresh_food_table()

    def view_all_orders():
        order_win = tk.Toplevel(admin_win); order_win.title("Student Orders"); order_win.geometry("750x450")
        tk.Label(order_win, text="All Orders History", font=("Arial", 16, "bold")).pack(pady=10)
        cols = ("Order ID", "Student Name", "Date", "Total", "Status")
        otree = ttk.Treeview(order_win, columns=cols, show="headings")
        for col in cols: otree.heading(col, text=col)
        otree.pack(fill=tk.BOTH, expand=True, padx=10, pady=10)
        db = connect_db(); cursor = db.cursor()
        cursor.execute("SELECT o.order_id, u.full_name, o.order_date, o.total_amount, o.status FROM orders o JOIN users u ON o.user_id = u.user_id ORDER BY o.order_date DESC")
        for row in cursor.fetchall(): otree.insert("", tk.END, values=row)
        db.close()

    # --- UI Components ---
    input_frame = tk.Frame(admin_win); input_frame.pack(pady=20)
    tk.Label(input_frame, text="Name:").grid(row=0, column=0)
    name_var = tk.StringVar(); tk.Entry(input_frame, textvariable=name_var).grid(row=0, column=1, padx=5)
    tk.Label(input_frame, text="Price:").grid(row=0, column=2)
    price_var = tk.StringVar(); tk.Entry(input_frame, textvariable=price_var).grid(row=0, column=3, padx=5)
    tk.Label(input_frame, text="Cat ID:").grid(row=0, column=4)
    cat_var = tk.StringVar(value="1"); tk.Entry(input_frame, textvariable=cat_var, width=5).grid(row=0, column=5, padx=5)

    btn_frame = tk.Frame(admin_win); btn_frame.pack(pady=10)
    tk.Button(btn_frame, text="ADD ITEM", command=add_food, bg="#27ae60", fg="white", width=12).grid(row=0, column=0, padx=10)
    tk.Button(btn_frame, text="DELETE", command=delete_food, bg="#e74c3c", fg="white", width=12).grid(row=0, column=1, padx=10)
    tk.Button(btn_frame, text="VIEW ALL ORDERS", command=view_all_orders, bg="#f39c12", fg="white", width=20, font=("Arial", 10, "bold")).grid(row=0, column=2, padx=10)

    food_cols = ("ID", "Name", "Price", "Status", "Category")
    food_tree = ttk.Treeview(admin_win, columns=food_cols, show="headings")
    for col in food_cols: food_tree.heading(col, text=col)
    food_tree.pack(pady=20, fill=tk.BOTH, expand=True, padx=20)
    
    refresh_food_table()
    admin_win.mainloop()

# =========================================================
# 5. STUDENT DASHBOARD (Responsive UI)
# =========================================================
def open_student_dashboard(user_id, student_name):
    std_win = tk.Tk()
    std_win.title("Student Dashboard")
    std_win.geometry("900x700")

    # --- TOP HEADER FRAME ---
    header_frame = tk.Frame(std_win, bg="#ecf0f1", height=50)
    header_frame.pack(side="top", fill="x")

    tk.Label(header_frame, text=f"Welcome, {student_name}", font=("Arial", 16, "bold"), bg="#ecf0f1").pack(side="left", padx=20, pady=10)
    tk.Button(header_frame, text="LOGOUT", command=lambda: logout(std_win), bg="#e74c3c", fg="white", font=("Arial", 9, "bold"), padx=15).pack(side="right", padx=20)

    # --- Student Features ---
    cols = ("ID", "Item Name", "Price ($)", "Category")
    tree = ttk.Treeview(std_win, columns=cols, show="headings")
    for col in cols: tree.heading(col, text=col)
    tree.pack(pady=20, fill=tk.BOTH, expand=True, padx=20)

    def load_menu():
        for item in tree.get_children(): tree.delete(item)
        db = connect_db(); cursor = db.cursor()
        cursor.execute("SELECT f.food_id, f.name, f.price, c.category_name FROM food_items f JOIN categories c ON f.category_id = c.category_id WHERE f.availability = 'Available'")
        for row in cursor.fetchall(): tree.insert("", tk.END, values=row)
        db.close()

    def view_my_orders():
        h_win = tk.Toplevel(std_win); h_win.title("My History"); h_win.geometry("650x450")
        tk.Label(h_win, text="Your Recent Orders", font=("Arial", 14, "bold")).pack(pady=10)
        h_cols = ("Order ID", "Date", "Total Amount", "Status")
        htree = ttk.Treeview(h_win, columns=h_cols, show="headings")
        for col in h_cols: htree.heading(col, text=col)
        htree.pack(fill=tk.BOTH, expand=True, padx=15, pady=10)
        db = connect_db(); cursor = db.cursor()
        cursor.execute("SELECT order_id, order_date, total_amount, status FROM orders WHERE user_id = %s ORDER BY order_date DESC", (user_id,))
        for row in cursor.fetchall(): htree.insert("", tk.END, values=row)
        db.close()

    def place_order():
        selected = tree.selection()
        if not selected: return
        item = tree.item(selected)['values']
        food_id, price = item[0], float(item[2])
        db = connect_db(); cursor = db.cursor()
        cursor.execute("INSERT INTO orders (user_id, total_amount, status) VALUES (%s, %s, 'Pending')", (user_id, price))
        order_id = cursor.lastrowid
        cursor.execute("INSERT INTO order_details (order_id, food_id, quantity, sub_total) VALUES (%s, %s, 1, %s)", (order_id, food_id, price))
        db.commit(); db.close()
        messagebox.showinfo("Success", f"Order Successful (ID: {order_id})\nPay at counter to get token.")

    load_menu()
    btn_frame = tk.Frame(std_win); btn_frame.pack(pady=30)
    tk.Button(btn_frame, text="PLACE ORDER", command=place_order, bg="#2980b9", fg="white", font=("Arial", 12, "bold"), width=15).grid(row=0, column=0, padx=15)
    tk.Button(btn_frame, text="MY ORDERS", command=view_my_orders, bg="#f1c40f", font=("Arial", 12, "bold"), width=15).grid(row=0, column=1, padx=15)
    std_win.mainloop()

# =========================================================
# 6. OPEN LOGIN WINDOW
# =========================================================
def open_login_window():
    login_win = tk.Tk()
    login_win.title("EWU Cafeteria - Login")
    login_win.geometry("450x500")

    tk.Label(login_win, text="EWU Cafeteria System", font=("Arial", 22, "bold"), fg="#2c3e50").pack(pady=50)
    
    tk.Label(login_win, text="Email Address", font=("Arial", 10)).pack()
    email_entry = tk.Entry(login_win, width=35, font=("Arial", 11)); email_entry.pack(pady=5)
    
    tk.Label(login_win, text="Password", font=("Arial", 10)).pack()
    password_entry = tk.Entry(login_win, width=35, font=("Arial", 11), show="*"); password_entry.pack(pady=5)
    
    login_btn = tk.Button(login_win, text="LOGIN", command=lambda: login_action(login_win, email_entry, password_entry), bg="#2ecc71", fg="white", font=("Arial", 12, "bold"), width=20)
    login_btn.pack(pady=40)
    
    login_win.mainloop()

if __name__ == "__main__":
    open_login_window()