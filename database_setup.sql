-- 1. Create a brand-new database
CREATE DATABASE IF NOT EXISTS cafeteria_management;
USE cafeteria_management;

-- 2. Create the USER table (created first because other tables will use it)
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('Admin', 'Student') NOT NULL
);

-- 3. Create the CATEGORY table
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

-- 4. Create the FOOD_ITEMS table (depends on the categories table)
CREATE TABLE food_items (
    food_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    availability ENUM('Available', 'Out of Stock') DEFAULT 'Available',
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE SET NULL
);

-- 5. Create the ORDERS table (depends on the users table)
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10, 2) DEFAULT 0.00,
    status ENUM('Pending', 'Completed', 'Cancelled') DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 6. Create the ORDER_DETAILS table (depends on the orders and food_items tables)
CREATE TABLE order_details (
    detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    food_id INT,
    quantity INT NOT NULL,
    sub_total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (food_id) REFERENCES food_items(food_id) ON DELETE CASCADE
);

-- --------------------------------------------------------
-- Initial sample data for testing
-- --------------------------------------------------------

-- Add admin and student users
INSERT INTO users (full_name, email, password, role) VALUES 
('Admin', 'admin@ewu.com', 'admin123', 'Admin'),
('Student', 'student@std.ewubd.edu', 'student123', 'Student');

-- Add some categories
INSERT INTO categories (category_name) VALUES ('Breakfast'), ('Lunch'), ('Drinks');

-- Add some food items
INSERT INTO food_items (name, price, availability, category_id) VALUES 
('Paratha', 10.00, 'Available', 1),
('Chicken Khichuri', 150.00, 'Available', 2),
('Lemon Juice', 30.00, 'Available', 3);








INSERT INTO users (full_name, email, password, role) VALUES 
('Tasnim Jamil', 'jamil@std.ewubd.edu', 'jamil123', 'Student'),
('Rokaiya Tasnim', 'rokaiya@std.ewubd.edu', 'rokaiya123', 'Student'),
('Sk Nur Hossain', 'noor@std.ewubd.edu', 'noor123', 'Student'),
('Anika Tabassum', 'anika@std.ewubd.edu', 'student123', 'Student'),
('Sakib Ahmed', 'sakib@std.ewubd.edu', 'student123', 'Student'),
('Tanzila Akter', 'tanzila@std.ewubd.edu', 'student123', 'Student'),
('Fahim Shahriar', 'fahim@std.ewubd.edu', 'student123', 'Student'),
('Nusrat Jahan', 'nusrat1@std.ewubd.edu', 'student123', 'Student'),
('Sabbir Hossain', 'sabbir@std.ewubd.edu', 'student123', 'Student'),
('Sadia Afrin', 'sadia1@std.ewubd.edu', 'student123', 'Student'),
('Mehedi Hasan', 'mehedi1@std.ewubd.edu', 'student123', 'Student'),
('Afsana Mimi', 'mimi1@std.ewubd.edu', 'student123', 'Student'),
('Ariful Islam', 'arif1@std.ewubd.edu', 'student123', 'Student'),
('Taskin Ahmed', 'taskin@std.ewubd.edu', 'student123', 'Student'),
('Jannatul Ferdous', 'jannat@std.ewubd.edu', 'student123', 'Student'),
('Imran Hossain', 'imran@std.ewubd.edu', 'student123', 'Student'),
('Shaima Akhter', 'shaima@std.ewubd.edu', 'student123', 'Student'),
('Ashraful Islam', 'ashraf@std.ewubd.edu', 'student123', 'Student'),
('Rifat Khan', 'rifat@std.ewubd.edu', 'student123', 'Student'),
('Farhana Yasmin', 'farhana1@std.ewubd.edu', 'student123', 'Student'),
('Maruf Ahmed', 'maruf@std.ewubd.edu', 'student123', 'Student'),
('Tahmina Akter', 'tahmina@std.ewubd.edu', 'student123', 'Student'),
('Zarin Tasnim', 'zarin@std.ewubd.edu', 'student123', 'Student'),
('Faisal Mahmud', 'faisal@std.ewubd.edu', 'student123', 'Student'),
('Humayra Kabir', 'humayra@std.ewubd.edu', 'student123', 'Student'),
('Tanvir Chowdhury', 'tanvir1@std.ewubd.edu', 'student123', 'Student'),
('Israt Jahan', 'israt@std.ewubd.edu', 'student123', 'Student'),
('Nazmul Huda', 'nazmul@std.ewubd.edu', 'student123', 'Student'),
('Maliha Tabassum', 'maliha@std.ewubd.edu', 'student123', 'Student'),
('Shahriar Kabir', 'shahriar@std.ewubd.edu', 'student123', 'Student'),
('Lutfun Nahar', 'nahar@std.ewubd.edu', 'student123', 'Student'),
('Siam Ahmed', 'siam@std.ewubd.edu', 'student123', 'Student'),
('Atiqur Rahman', 'atiq@std.ewubd.edu', 'student123', 'Student'),
('Khadiza Tul Kobra', 'khadiza@std.ewubd.edu', 'student123', 'Student'),
('Zubair Bin Sayed', 'zubair@std.ewubd.edu', 'student123', 'Student'),
('Tasmia Haque', 'tasmia@std.ewubd.edu', 'student123', 'Student'),
('Asif Iqbal', 'asif@std.ewubd.edu', 'student123', 'Student'),
('Raisa Islam', 'raisa@std.ewubd.edu', 'student123', 'Student'),
('Emon Hossain', 'emon@std.ewubd.edu', 'student123', 'Student'),
('Rubaiya Khan', 'rubaiya@std.ewubd.edu', 'student123', 'Student'),
('Saidul Islam', 'saidul@std.ewubd.edu', 'student123', 'Student'),
('Adiba Tabassum', 'adiba@std.ewubd.edu', 'student123', 'Student'),
('Mushfiqur Rahim', 'mushfiq@std.ewubd.edu', 'student123', 'Student'),
('Tamim Iqbal', 'tamim@std.ewubd.edu', 'student123', 'Student'),
('Mustafizur Rahman', 'mustafiz@std.ewubd.edu', 'student123', 'Student'),
('Mashrafe Bin Mortaza', 'mash@std.ewubd.edu', 'student123', 'Student'),
('Shakib Al Hasan', 'shakib75@std.ewubd.edu', 'student123', 'Student'),
('Mahmudullah Riyad', 'riyad@std.ewubd.edu', 'student123', 'Student'),
('Litton Das', 'litton@std.ewubd.edu', 'student123', 'Student'),
('Afif Hossain', 'afif@std.ewubd.edu', 'student123', 'Student');



INSERT INTO users (full_name, email, password, role) VALUES 
('Antu Chowdhury', 'antu@ewubd.edu', 'antuchowdhury123', 'Student'),
('Dr. Rezwan Ahmed', 'rezwan@ewubd.edu', 'faculty123', 'Student'),
('Shamim Hasnat', 'shamim@ewubd.edu', 'faculty123', 'Student'),
('Sanya Rahman', 'sanya@ewubd.edu', 'faculty123', 'Student'),
('Dr. M. Mofazzal Hossain', 'mofazzal@ewubd.edu', 'faculty123', 'Student'),
('Anup Kumar Paul', 'anup@ewubd.edu', 'faculty123', 'Student'),
('Dr. Gurudas Mandal', 'gurudas@ewubd.edu', 'faculty123', 'Student'),
('Syed Murtuza Baker', 'murtuza@ewubd.edu', 'faculty123', 'Student'),
('Dr. Md. Sawkat Ali', 'sawkat@ewubd.edu', 'faculty123', 'Student'),
('Tahseen Ahmed', 'tahseen@ewubd.edu', 'faculty123', 'Student'),
('Dr. Mohammad Sahab Uddin', 'sahab@ewubd.edu', 'faculty123', 'Student'),
('Rubaba Ahmed', 'rubaba@ewubd.edu', 'faculty123', 'Student'),
('Dr. Md. Mobarak Hossain', 'mobarak@ewubd.edu', 'faculty123', 'Student'),
('Zubair Ahmed', 'zubair.a@ewubd.edu', 'faculty123', 'Student'),
('Dr. Nayemul Islam', 'nayemul@ewubd.edu', 'faculty123', 'Student'),
('Sabrina Islam', 'sabrina@ewubd.edu', 'faculty123', 'Student'),
('Dr. Khaleda Begum', 'khaleda@ewubd.edu', 'faculty123', 'Student'),
('Md. Al-Amin', 'alamin@ewubd.edu', 'faculty123', 'Student'),
('Dr. Farhana Helal Mehtab', 'farhana.h@ewubd.edu', 'faculty123', 'Student'),
('Asif Khan', 'asif.k@ewubd.edu', 'faculty123', 'Student'),
('Dr. Mahbubul Haque', 'mahbub.h@ewubd.edu', 'faculty123', 'Student'),
('Jannatun Nahar', 'jannatun@ewubd.edu', 'faculty123', 'Student'),
('Dr. Sufia Islam', 'sufia@ewubd.edu', 'faculty123', 'Student'),
('Muntasir Mamun', 'muntasir@ewubd.edu', 'faculty123', 'Student'),
('Dr. Shamsun Nahar', 'shamsun@ewubd.edu', 'faculty123', 'Student'),
('Faisal Kabir', 'faisal.k@ewubd.edu', 'faculty123', 'Student'),
('Dr. Azizur Rahman', 'azizur@ewubd.edu', 'faculty123', 'Student'),
('Tasneem Sultana', 'tasneem@ewubd.edu', 'faculty123', 'Student'),
('Dr. Zahidul Islam', 'zahidul@ewubd.edu', 'faculty123', 'Student'),
('Nuzhat Fatema', 'nuzhat@ewubd.edu', 'faculty123', 'Student');












INSERT INTO food_items (name, price, availability, category_id) VALUES 
-- Category 1: Breakfast & Snacks (Snacks/Breakfast)
('Samosa', 15.00, 'Available', 1),
('Singara', 10.00, 'Available', 1),
('Alu Chop', 10.00, 'Available', 1),
('Vegetable Roll', 25.00, 'Available', 1),
('Chicken Roll', 40.00, 'Available', 1),
('Chicken Patties', 35.00, 'Available', 1),
('Beef Patties', 45.00, 'Available', 1),
('Egg Sandwich', 50.00, 'Available', 1),
('Chicken Sandwich', 70.00, 'Available', 1),
('Grilled Chicken Sandwich', 90.00, 'Available', 1),
('Plain Cake Slice', 20.00, 'Available', 1),
('Fruit Cake Slice', 25.00, 'Available', 1),
('Chocolate Doughnut', 50.00, 'Available', 1),
('Glazed Doughnut', 45.00, 'Available', 1),
('Chocolate Chip Cookies', 15.00, 'Available', 1),
('Masala Noodles', 40.00, 'Available', 1),
('Chicken Noodles', 60.00, 'Available', 1),
('White Sauce Pasta', 120.00, 'Available', 1),
('Red Sauce Pasta', 110.00, 'Available', 1),
('French Fries', 50.00, 'Available', 1),
('Potato Wedges', 60.00, 'Available', 1),
('Onion Rings', 40.00, 'Available', 1),
('Spring Roll', 30.00, 'Available', 1),
('Chicken Momos (6pcs)', 120.00, 'Available', 1),
('Shami Kebab', 40.00, 'Available', 1),
('Reshmi Kebab', 60.00, 'Available', 1),
('Mughlai Paratha', 80.00, 'Available', 1),
('Aloo Paratha', 40.00, 'Available', 1),
('Dal Puri', 10.00, 'Available', 1),
('Chicken Fry (1pc)', 70.00, 'Available', 1),
('Thai Soup', 80.00, 'Available', 1),
('Corn Soup', 70.00, 'Available', 1),
('Chicken Burger', 100.00, 'Available', 1),
('Beef Burger', 130.00, 'Available', 1),
('Cheese Burger', 150.00, 'Available', 1),
('Mini Pizza', 120.00, 'Available', 1),
('Chicken Stick', 45.00, 'Available', 1),
('Garlic Bread (2pcs)', 50.00, 'Available', 1),
('Hot Dog', 90.00, 'Available', 1),
('Club Sandwich', 150.00, 'Available', 1),

-- Category 2: Lunch & Main Meals
('Plain Rice', 20.00, 'Available', 2),
('Beef Bhuna', 150.00, 'Available', 2),
('Chicken Roast', 120.00, 'Available', 2),
('Egg Curry', 30.00, 'Available', 2),
('Dal Fry', 20.00, 'Available', 2),
('Mixed Vegetable', 30.00, 'Available', 2),
('Rui Fish Curry', 90.00, 'Available', 2),
('Hilsa Fish Fry', 180.00, 'Available', 2),
('Mutton Rezala', 220.00, 'Available', 2),
('Chicken Curry', 100.00, 'Available', 2),
('Beef Tehari', 140.00, 'Available', 2),
('Chicken Biryani', 160.00, 'Available', 2),
('Mutton Biryani', 220.00, 'Available', 2),
('Kacchi Biryani', 280.00, 'Available', 2),
('Vegetable Khichuri', 60.00, 'Available', 2),
('Beef Khichuri', 150.00, 'Available', 2),
('Morog Polao', 180.00, 'Available', 2),
('Chicken Fried Rice', 120.00, 'Available', 2),
('Chili Chicken', 140.00, 'Available', 2),
('Beef Sizzling', 250.00, 'Available', 2),
('Chicken Sizzling', 220.00, 'Available', 2),
('Vegetable Jhalfrezi', 80.00, 'Available', 2),
('Prawn Curry', 180.00, 'Available', 2),
('Duck Bhuna', 200.00, 'Available', 2),
('Loitta Fish Fry', 100.00, 'Available', 2),
('Shutki Bhuna', 70.00, 'Available', 2),
('Aloo Vorta', 15.00, 'Available', 2),
('Begun Vorta', 20.00, 'Available', 2),
('Taki Fish Vorta', 30.00, 'Available', 2),
('Beef Kala Bhuna', 180.00, 'Available', 2),

-- Category 3: Drinks & Desserts
('Milk Tea', 15.00, 'Available', 3),
('Black Tea', 10.00, 'Available', 3),
('Green Tea', 20.00, 'Available', 3),
('Ginger Tea', 15.00, 'Available', 3),
('Lemon Tea', 15.00, 'Available', 3),
('Cold Coffee', 80.00, 'Available', 3),
('Hot Coffee', 50.00, 'Available', 3),
('Cappuccino', 120.00, 'Available', 3),
('Espresso', 100.00, 'Available', 3),
('Lemonade', 40.00, 'Available', 3),
('Orange Juice', 70.00, 'Available', 3),
('Apple Juice', 80.00, 'Available', 3),
('Watermelon Juice', 60.00, 'Available', 3),
('Mango Shake', 90.00, 'Available', 3),
('Banana Shake', 70.00, 'Available', 3),
('Chocolate Shake', 100.00, 'Available', 3),
('Vanilla Shake', 90.00, 'Available', 3),
('Coke (250ml)', 35.00, 'Available', 3),
('Pepsi (250ml)', 35.00, 'Available', 3),
('7Up (250ml)', 35.00, 'Available', 3),
('Mineral Water (500ml)', 20.00, 'Available', 3),
('Lassi', 60.00, 'Available', 3),
('Borhani', 50.00, 'Available', 3),
('Sweet Curd', 40.00, 'Available', 3),
('Firni', 50.00, 'Available', 3),
('Caramel Custard', 70.00, 'Available', 3),
('Chocolate Pastry', 80.00, 'Available', 3),
('Vanilla Pastry', 70.00, 'Available', 3),
('Falooda', 120.00, 'Available', 3),
('Rasmalai (2pcs)', 80.00, 'Available', 3);



INSERT INTO food_items (name, price, availability, category_id) VALUES 
-- Category 1: More Snacks & Bakery
('Chicken Shawarma', 120.00, 'Available', 1),
('Beef Shawarma', 150.00, 'Available', 1),
('Vegetable Shawarma', 80.00, 'Available', 1),
('Chicken Lollipop (4pcs)', 140.00, 'Available', 1),
('Fish Finger (5pcs)', 150.00, 'Available', 1),
('BBQ Chicken Wings (6pcs)', 180.00, 'Available', 1),
('Honey Garlic Wings (6pcs)', 190.00, 'Available', 1),
('Crispy Chicken Skin', 60.00, 'Available', 1),
('Popcorn Chicken', 90.00, 'Available', 1),
('Naga Chicken Burger', 130.00, 'Available', 1),
('BBQ Beef Burger', 160.00, 'Available', 1),
('Chicken Cheese Pasta', 160.00, 'Available', 1),
('Oven Baked Pasta', 180.00, 'Available', 1),
('Beef Lasagna', 250.00, 'Available', 1),
('Chicken Quesadilla', 140.00, 'Available', 1),
('Beef Nachos', 130.00, 'Available', 1),
('Loaded Fries', 110.00, 'Available', 1),
('Garlic Mushroom', 120.00, 'Available', 1),
('Chicken Spring Roll', 35.00, 'Available', 1),
('Panipuri / Fuchka (10pcs)', 50.00, 'Available', 1),
('Chotpoti', 50.00, 'Available', 1),
('Dahi Fuchka', 80.00, 'Available', 1),
('Egg Pudding Slice', 30.00, 'Available', 1),
('Vanilla Muffin', 40.00, 'Available', 1),
('Chocolate Muffin', 45.00, 'Available', 1),
('Red Velvet Cupcake', 60.00, 'Available', 1),
('Brownie', 70.00, 'Available', 1),
('Cheese Cake Slice', 150.00, 'Available', 1),
('Peanut Butter Cookies', 20.00, 'Available', 1),
('Oatmeal Cookies', 25.00, 'Available', 1),
('Chicken Pot Pie', 110.00, 'Available', 1),
('Beef Patties Extra Spicy', 50.00, 'Available', 1),
('Vegetable Pakora (4pcs)', 30.00, 'Available', 1),
('Egg Chop', 15.00, 'Available', 1),
('Chicken Cutlet', 60.00, 'Available', 1),

-- Category 2: More Lunch & Main Meals
('Steamed Rice', 15.00, 'Available', 2),
('Jeera Rice', 40.00, 'Available', 2),
('Butter Rice', 50.00, 'Available', 2),
('Beef Rezala', 180.00, 'Available', 2),
('Chicken Jhal Fry', 110.00, 'Available', 2),
('Mutton Bhuna', 240.00, 'Available', 2),
('Prawn Malai Curry', 220.00, 'Available', 2),
('Crab Masala', 250.00, 'Available', 2),
('Grilled Pomfret', 300.00, 'Available', 2),
('Tandoori Chicken (Quarter)', 110.00, 'Available', 2),
('Chicken Tikka Masala', 160.00, 'Available', 2),
('Butter Chicken', 180.00, 'Available', 2),
('Palak Paneer', 140.00, 'Available', 2),
('Dal Makhani', 100.00, 'Available', 2),
('Beef Kofta Curry', 160.00, 'Available', 2),
('Chicken Do-Pyaza', 130.00, 'Available', 2),
('Vegetable Pulao', 70.00, 'Available', 2),
('Peas Pulao', 60.00, 'Available', 2),
('Hyderabadi Biryani', 250.00, 'Available', 2),
('Sindhi Biryani', 240.00, 'Available', 2),
('Beef Achari', 170.00, 'Available', 2),
('Chicken Achari', 140.00, 'Available', 2),
('Mixed Seafood Fried Rice', 200.00, 'Available', 2),
('Prawn Tempura (4pcs)', 220.00, 'Available', 2),
('Beef with Oyster Sauce', 260.00, 'Available', 2),
('Kung Pao Chicken', 230.00, 'Available', 2),
('Sweet and Sour Prawn', 240.00, 'Available', 2),
('Vegetable Chowmein', 70.00, 'Available', 2),
('Egg Chowmein', 80.00, 'Available', 2),
('Special Mixed Chowmein', 150.00, 'Available', 2),
('Beef Ribs BBQ', 450.00, 'Available', 2),
('Grilled King Prawn', 350.00, 'Available', 2),

-- Category 3: More Drinks & Sweets
('Oreo Milkshake', 120.00, 'Available', 3),
('Kitkat Milkshake', 130.00, 'Available', 3),
('Strawberry Smoothie', 110.00, 'Available', 3),
('Blueberry Smoothie', 140.00, 'Available', 3),
('Mixed Fruit Juice', 90.00, 'Available', 3),
('Pineapple Juice', 60.00, 'Available', 3),
('Papaya Juice', 50.00, 'Available', 3),
('Pomegranate Juice', 120.00, 'Available', 3),
('Sugar Cane Juice', 30.00, 'Available', 3),
('Jaljeera', 20.00, 'Available', 3),
('Lemon Mint Virgin Mojito', 90.00, 'Available', 3),
('Blue Lagoon', 110.00, 'Available', 3),
('Iced Tea (Peach)', 60.00, 'Available', 3),
('Iced Tea (Lemon)', 50.00, 'Available', 3),
('Affogato', 150.00, 'Available', 3),
('Cafe Latte', 110.00, 'Available', 3),
('Caramel Macchiato', 140.00, 'Available', 3),
('Hot Chocolate', 90.00, 'Available', 3),
('Milo Dinosaur', 70.00, 'Available', 3),
('Badam Sharbat', 50.00, 'Available', 3),
('Labang', 40.00, 'Available', 3),
('Sweet Jilapi (250g)', 60.00, 'Available', 3),
('Gulab Jamun (2pcs)', 40.00, 'Available', 3),
('Kala Jamun (2pcs)', 40.00, 'Available', 3),
('Chana Mukhi', 50.00, 'Available', 3),
('Kheer Sagar', 80.00, 'Available', 3),
('Sondesh (2pcs)', 50.00, 'Available', 3),
('Malai Chop', 60.00, 'Available', 3),
('Fruit Custard', 80.00, 'Available', 3),
('Banana Split', 150.00, 'Available', 3),
('Vanilla Ice Cream Scoop', 40.00, 'Available', 3),
('Chocolate Ice Cream Scoop', 50.00, 'Available', 3),
('Strawberry Ice Cream Scoop', 45.00, 'Available', 3);