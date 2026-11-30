--1
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS products CASCADE;


-- 1. 

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(20)
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    price NUMERIC(12, 2)
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    product_id INT REFERENCES products(id),
    quantity INT
);

-- 2. 
INSERT INTO customers (name, phone) VALUES
('Ali', '+998901112233'),
('Vali', '+998902223344'),
('Hasan', '+998903334455'),
('Husan', '+998904445566'),
('Madina', '+998905556677');

-- 3. 
INSERT INTO products (name, price) VALUES
('Laptop', 8500000),
('Telefon', 4500000),
('Klaviatura', 250000),
('Sichqoncha', 150000),
('Monitor', 1800000);

-- 4. 
INSERT INTO orders (customer_id, product_id, quantity) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 1),
(1, 4, 2),
(4, 1, 1);


-- 5.
SELECT
    customers.id,
    customers.name,
    customers.phone,
    orders.id AS order_id,
    orders.product_id,
    orders.quantity
FROM customers
INNER JOIN orders
ON customers.id = orders.customer_id;

-- 6. 
SELECT
    customers.name AS customer_name,
    products.name AS product_name,
    products.price,
    orders.quantity
FROM orders
INNER JOIN customers
ON orders.customer_id = customers.id
INNER JOIN products
ON orders.product_id = products.id;


-- 7.

SELECT
    products.id,
    products.name,
    products.price
FROM products
LEFT JOIN orders
ON products.id = orders.product_id
WHERE orders.id IS NULL;

-- 8.
SELECT
    customers.name,
    orders.id AS order_id,
    orders.product_id,
    orders.quantity
FROM customers
FULL JOIN orders
ON customers.id = orders.customer_id;



-- 2
DROP TABLE IF EXISTS enrollments CASCADE;
DROP TABLE IF EXISTS students CASCADE;
DROP TABLE IF EXISTS courses CASCADE;

-- 1. 
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE courses (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE enrollments (
    id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(id),
    course_id INT REFERENCES courses(id)
);

-- 2.
INSERT INTO students (name) VALUES
('Ali'),
('Vali'),
('Hasan'),
('Husan'),
('Madina');

-- 3. 
INSERT INTO courses (name) VALUES
('Frontend'),
('Backend'),
('Python'),
('JavaScript'),
('Database');

-- 4.
INSERT INTO enrollments (student_id, course_id) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 1),
(4, 4);


-- 5. 

SELECT
    students.name AS student_name,
    courses.name AS course_name
FROM enrollments
INNER JOIN students
ON enrollments.student_id = students.id
INNER JOIN courses
ON enrollments.course_id = courses.id;


-- 6. 

SELECT
    students.id,
    students.name
FROM students
LEFT JOIN enrollments
ON students.id = enrollments.student_id
WHERE enrollments.id IS NULL;


-- 7. 

SELECT
    courses.id,
    courses.name
FROM courses
LEFT JOIN enrollments
ON courses.id = enrollments.course_id
WHERE enrollments.id IS NULL;


-- 8.

SELECT
    students.name AS student_name,
    courses.name AS course_name
FROM students
FULL OUTER JOIN enrollments
ON students.id = enrollments.student_id
FULL OUTER JOIN courses
ON enrollments.course_id = courses.id;
