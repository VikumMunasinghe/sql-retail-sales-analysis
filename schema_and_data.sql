CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    category VARCHAR(50),
    amount DECIMAL(10, 2),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers VALUES
(1, 'Kasun Perera', 'Colombo'),
(2, 'Nimali Silva', 'Kandy'),
(3, 'Tharindu Fernando', 'Galle'),
(4, 'Dilani Jayawardena', 'Colombo'),
(5, 'Ruwan Rathnayake', 'Negombo');

INSERT INTO orders VALUES
(101, 1, '2026-01-12', 'Electronics', 45000.00, 'Completed'),
(102, 1, '2026-02-05', 'Accessories', 6500.00, 'Completed'),
(103, 2, '2026-01-20', 'Home', 18000.00, 'Completed'),
(104, 3, '2026-02-14', 'Electronics', 52000.00, 'Cancelled'),
(105, 4, '2026-02-18', 'Accessories', 12500.00, 'Completed'),
(106, 4, '2026-03-02', 'Electronics', 38000.00, 'Completed'),
(107, 5, '2026-03-10', 'Home', 9500.00, 'Completed');
