-- Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

-- Products Table
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Sales Representatives
CREATE TABLE Sales_Reps (
    rep_id INT PRIMARY KEY,
    rep_name VARCHAR(100)
);

-- Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    rep_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (rep_id) REFERENCES Sales_Reps(rep_id)
);

-- Order Details
CREATE TABLE Order_Details (
    order_id INT,
    product_id INT,
    quantity INT,
    total_value DECIMAL(10,2),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Sample Inserts (at least 5 rows)
INSERT INTO Customers VALUES (1, 'Pooja', 'Mumbai');
INSERT INTO Customers VALUES (2, 'Rahul', 'Delhi');

INSERT INTO Products VALUES (101, 'Laptop', 'Electronics', 50000);
INSERT INTO Products VALUES (102, 'Chair', 'Furniture', 3000);

INSERT INTO Sales_Reps VALUES (201, 'Amit');
INSERT INTO Sales_Reps VALUES (202, 'Neha');

INSERT INTO Orders VALUES (301, 1, 201, '2023-01-01');
INSERT INTO Orders VALUES (302, 2, 202, '2023-02-01');

INSERT INTO Order_Details VALUES (301, 101, 1, 50000);
INSERT INTO Order_Details VALUES (302, 102, 2, 6000);