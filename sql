create database medical_shop;
use medical_shop;
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    role VARCHAR(20),   -- ADMIN / CUSTOMER
    phone VARCHAR(15),
    address TEXT
);

CREATE TABLE category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100)
);
CREATE TABLE medicine (
    medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    price DOUBLE,
    quantity INT,
    expiry_date DATE,
    prescription_required BOOLEAN,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES category(category_id)
);
CREATE TABLE prescription (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    file_path VARCHAR(255),
    status VARCHAR(20),   -- Pending / Approved
    upload_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE cart (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE cart_items (
    cart_item_id INT AUTO_INCREMENT PRIMARY KEY,
    cart_id INT,
    medicine_id INT,
    quantity INT,
    FOREIGN KEY (cart_id) REFERENCES cart(cart_id),
    FOREIGN KEY (medicine_id) REFERENCES medicine(medicine_id)
);
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    total_amount DOUBLE,
    status VARCHAR(30),   -- Placed / Approved / Delivered
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    medicine_id INT,
    quantity INT,
    price DOUBLE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (medicine_id) REFERENCES medicine(medicine_id)
);

CREATE TABLE payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(50),   -- COD / Online
    payment_status VARCHAR(30),
    payment_date DATE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE products (
    product_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    brand VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock_quantity INT,
    expiry_date DATE,
    requires_prescription BOOLEAN,
    dosage_form VARCHAR(30),
    strength VARCHAR(30),
    is_active BOOLEAN,
    image_url VARCHAR(255),
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

INSERT INTO users (user_id, username)
VALUES (1, 'testuser');
SELECT * FROM users;
INSERT INTO users (email, password)
VALUES ('test@mail.com', 'test123');
 
 use medical_shop;
 SELECT * FROM users;
 SET SQL_SAFE_UPDATES = 1;
 DELETE FROM users WHERE email = null;
use medical_shop;
INSERT INTO medicine 
(name, price, quantity, expiry_date, prescription_required, category_id)
VALUES
('Paracetamol', 50, 100, '2026-06-30', false, 1),

('Ibuprofen', 80, 60, '2026-03-15', false, 1),

('Amoxicillin', 120, 40, '2025-12-20', true, 2),

('Azithromycin', 150, 30, '2025-11-10', true, 2),

('Vitamin C Tablets', 90, 200, '2027-01-05', false, 3),

('Cough Syrup', 95, 70, '2026-09-25', false, 4);

use medical_shop;

INSERT INTO category (category_id, category_name) VALUES
(1, 'Tablets'),
(2, 'Syrups'),
(3, 'Injections');

INSERT INTO users (name, email, password, role, phone, address)
VALUES ('srinu', 'srinu@gmail.com', '1234', 'ADMIN', 833087091, 'Office');
use medical_shop;
INSERT INTO products (name, brand, category, price, stock_quantity, expiry_date, requires_prescription, dosage_form, strength, is_active, image_url, created_at, updated_at) VALUES 
('Dolo 650', 'Micro Labs', 'Pain Relief', 30.50, 500, '2025-12-31', 0, 'Tablet', '650mg', 1, 'http://example.com/dolo.jpg', NOW(), NOW()),
('Benadryl DR', 'Johnson & Johnson', 'Cough Syrup', 110.00, 150, '2024-10-15', 0, 'Syrup', '100ml', 1, 'http://example.com/benadryl.jpg', NOW(), NOW()),
('Augmentin 625', 'GSK', 'Antibiotics', 240.00, 100, '2025-05-20', 1, 'Tablet', '625mg', 1, 'http://example.com/augmentin.jpg', NOW(), NOW()),
('Volini Gel', 'Sun Pharma', 'Pain Relief', 85.00, 200, '2026-01-01', 0, 'Gel', '30g', 1, 'http://example.com/volini.jpg', NOW(), NOW()),
('Shelcal 500', 'Torrent Pharma', 'Supplements', 120.00, 300, '2025-08-15', 0, 'Tablet', '500mg', 1, 'http://example.com/shelcal.jpg', NOW(), NOW());
INSERT INTO medicine (name, price, quantity, expiry_date, prescription_required, category_id) VALUES 
('Paracetamol', 50, 100, '2026-06-30', false, 1),
('Ibuprofen', 80, 60, '2026-03-15', false, 1),
('Amoxicillin', 120, 40, '2025-12-20', true, 2),
('Azithromycin', 150, 30, '2025-11-10', true, 2),
('Vitamin C Tablets', 90, 200, '2027-01-05', false, 3),
('Cough Syrup', 95, 70, '2026-09-25', false, 4);
INSERT INTO category (category_id, category_name) VALUES 
(1, 'Pain Relief'),
(2, 'Antibiotics'),
(3, 'Vitamins & Supplements'),
(4, 'First Aid');
select * from category;
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_SAFE_UPDATES = 0;

DELETE FROM category;

SET SQL_SAFE_UPDATES = 1;
SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO category (category_id, category_name) VALUES 
(5, 'Skin Care'),
(6, 'Diabetes Care'),
(7, 'Baby Care');

INSERT INTO products (name, brand, category, price, stock_quantity, expiry_date, requires_prescription, dosage_form, strength, is_active, image_url, created_at, updated_at) VALUES 
('Glycomet GP2', 'USV Ltd', 'Diabetes Care', 145.50, 200, '2025-08-20', true, 'Tablet', '2mg', true, 'http://img.com/glycomet.jpg', NOW(), NOW()),
('Himalaya Baby Lotion', 'Himalaya', 'Baby Care', 250.00, 100, '2026-02-15', false, 'Lotion', '200ml', true, 'http://img.com/himalaya.jpg', NOW(), NOW()),
('Betadine Ointment', 'Win-Medicare', 'First Aid', 110.00, 150, '2025-11-01', false, 'Ointment', '20g', true, 'http://img.com/betadine.jpg', NOW(), NOW()),
('Digene', 'Abbott', 'Gastric', 180.00, 300, '2025-12-12', false, 'Syrup', '200ml', true, 'http://img.com/digene.jpg', NOW(), NOW()),
('Cetaphil Cleanser', 'Galderma', 'Skin Care', 450.00, 50, '2026-05-10', false, 'Liquid', '125ml', true, 'http://img.com/cetaphil.jpg', NOW(), NOW()),
('Neurobion Forte', 'Procter & Gamble', 'Supplements', 40.00, 500, '2025-09-30', false, 'Tablet', 'N/A', true, 'http://img.com/neurobion.jpg', NOW(), NOW());


INSERT INTO medicine (name, price, quantity, expiry_date, prescription_required, category_id) VALUES 
-- Skin Care (Category ID 5)
('Aloe Vera Gel', 120.00, 80, '2026-07-20', false, 5),
('Clindamycin Gel', 180.00, 40, '2025-05-15', true, 5),

-- Diabetes Care (Category ID 6)
('Metformin 500', 35.00, 300, '2026-01-10', true, 6),
('Insulin Syringes', 15.00, 500, '2028-12-31', false, 6),

-- Baby Care (Category ID 7)
('Baby Powder', 190.00, 60, '2027-03-15', false, 7),
('Gripe Water', 75.00, 100, '2025-10-05', false, 7),

-- More Antibiotics (Category ID 2)
('Cefixime 200', 160.00, 50, '2025-04-25', true, 2),
('Doxycycline 100', 95.00, 70, '2025-08-12', true, 2),

-- More Pain Relief (Category ID 1)
('Diclofenac Gel', 65.00, 120, '2026-02-28', false, 1),
('Tramadol', 110.00, 30, '2025-06-15', true, 1);

SELECT * FROM category;

SELECT * FROM medicine;


CREATE TABLE order_item (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    medicine_id INT NOT NULL,
    quantity INT NOT NULL,

    CONSTRAINT fk_order_item_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),

    CONSTRAINT fk_order_item_medicine
        FOREIGN KEY (medicine_id) REFERENCES medicine(medicine_id)
);
