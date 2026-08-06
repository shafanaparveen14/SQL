CREATE TABLE Customer (
    Cid INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Product (
    PID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE "Order" (
    OID INT PRIMARY KEY,
    CId INT,
    PID INT,
    Quantity INT NOT NULL,
    FOREIGN KEY (CId) REFERENCES Customer(Cid),
    FOREIGN KEY (PID) REFERENCES Product(PID)
);

INSERT INTO Customer (Cid, Name, Email) VALUES
(101, 'Pinki', 'pinki@gmail.com'),
(102, 'Khushboo', 'khushboo@gmail.com'),
(103, 'Pawan', 'pawan@gmail.com'),
(104, 'ABC', 'abc@gmail.com'),
(105, 'XYZ', 'xyz@gmail.com');

INSERT INTO Product (PID, Name, Price) VALUES
(501, 'Tea', 420.00),
(502, 'Ghee', 650.00),
(503, 'Atta', 460.00),
(504, 'Kurta', 1299.00),
(505, 'Induction', 2499.00);

INSERT INTO "Order" (OID, CId, PID, Quantity) VALUES
(9001, 101, 501, 2),
(9002, 102, 504, 1),
(9003, 103, 502, 3),
(9004, 104, 503, 1),
(9005, 105, 505, 1),
(9006, 101, 502, 1);

SELECT 
    "Order".OID AS Order_ID,
    Customer.Name AS Customer_Name,
    Customer.Email AS Customer_Email,
    Product.Name AS Product_Name,
    Product.Price AS Unit_Price_INR,
    "Order".Quantity,
    (Product.Price * "Order".Quantity) AS Total_Bill_INR
FROM "Order"
INNER JOIN Customer ON "Order".CId = Customer.Cid
INNER JOIN Product ON "Order".PID = Product.PID
ORDER BY Order_ID;

