

DROP TABLE Customer CASCADE CONSTRAINTS;

CREATE TABLE Customer (
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50),
    Phone_Number VARCHAR(20),
    E_mail VARCHAR(100) NOT NULL,
    Account_ID CHAR (9) CONSTRAINT Customer_pk  PRIMARY KEY
);

-- ----------------------------------

DROP TABLE AmazonOrder CASCADE CONSTRAINTS;

CREATE TABLE AmazonOrder (
    Order_Number CHAR(9) CONSTRAINT order_pk PRIMARY KEY,
    Payment_Method VARCHAR(50) NOT NULL,
    Account_ID CHAR(9),
    Order_Date TIMESTAMP,
    CONSTRAINT order_fk FOREIGN KEY (Account_ID) REFERENCES Customer(Account_ID)
);

-- ----------------------------------

DROP TABLE Product CASCADE CONSTRAINTS;

CREATE TABLE Product (
    Product_ID CHAR(90) CONSTRAINT product_pk PRIMARY KEY,
    Price NUMBER(10,2),
    Weight VARCHAR(10),
     Order_Number CHAR(9) NOT NULL,
    CONSTRAINT ordernum_fk FOREIGN KEY (Order_Number) REFERENCES AmazonOrder(Order_Number)
);

-- ----------------------------------

DROP TABLE Delivery_Company CASCADE CONSTRAINTS;

CREATE TABLE Delivery_Company (
    Name VARCHAR(100) CONSTRAINT Delivery_ComName PRIMARY KEY,
    Region VARCHAR(100) NOT NULL
);

-- ----------------------------------

DROP TABLE Shipment CASCADE CONSTRAINTS;

CREATE TABLE Shipment (
    Shipment_ID CHAR(4) PRIMARY KEY,
    Name VARCHAR(100),
    Order_Number CHAR(9),
    Tracking_Number VARCHAR(100),
    SoCountry VARCHAR(50) NOT NULL,
    SoCity VARCHAR(50) NOT NULL,
    SoStreet VARCHAR(100) NOT NULL,
    SoZipCode VARCHAR(20) NOT NULL,
    DestCountry VARCHAR(50) NOT NULL,
    DestCity VARCHAR(50) NOT NULL,
    DestStreet VARCHAR(100) NOT NULL,
    DestZipCode VARCHAR(20) NOT NULL,
    CONSTRAINT shipment_namefk FOREIGN KEY (Name) REFERENCES Delivery_Company(Name),
    CONSTRAINT shipment_ordNumfk FOREIGN KEY (Order_Number) REFERENCES AmazonOrder(Order_Number)
);


--INSERTIONS:


--Insert into customer 
INSERT INTO Customer VALUES('Aleen','Alanzi','+966500000001','AleenAlanzi@gmail.com','000000001');
INSERT INTO Customer VALUES('Mohammed','Alqahtani','+966500000002','MohALqahtani@hotmail.com','000000002');
INSERT INTO Customer VALUES('Kareem','Alotaibi','+966500000003','Kareem@hotmail.com','000000003');

-- Insert into AmazonOrder
INSERT INTO AmazonOrder VALUES('123412341','Cash','000000001',CURRENT_DATE);
INSERT INTO AmazonOrder VALUES('001122334','Credit Card','000000002',CURRENT_DATE);
INSERT INTO AmazonOrder VALUES('998877665','Cash','000000003',CURRENT_DATE);

--Insert into Product
INSERT INTO Product VALUES('0011',40.2,'40 grams','123412341');
INSERT INTO Product VALUES('0022',10,'2 grams','001122334');
INSERT INTO Product VALUES('0033',100,'2 kgs','998877665');

--Insert into Delivery_Company
INSERT INTO Delivery_Company VALUES('Aramex', 'Middle East');
INSERT INTO Delivery_Company VALUES('SMSA', 'Middle East');
INSERT INTO Delivery_Company VALUES('SPL','Saudi Arabia');

--Insert into Shipment

INSERT INTO Shipment VALUES (
    'S012', 'Aramex', '123412341', 'TRK123456SA',
    'Saudi Arabia', 'Riyadh', 'King Fahd Road', '11564',
    'United Arab Emirates', 'Dubai', 'Sheikh Zayed Road', '00000'
);

INSERT INTO Shipment VALUES (
    'S013', 'SMSA', '001122334', 'TRK234567SA',
    'Saudi Arabia', 'Al Taif', 'Airport Road', '12345',
    'Qatar', 'Doha', 'Corniche Street', '54321'
);  

INSERT INTO Shipment VALUES (
    'S014', 'SPL', '998877665', 'TRK345678SA',
    'Saudi Arabia', 'Al Taif', 'king Street', '13001',
    'Saudi Arabia', 'Jeddah', 'Palestine Street', '21577'
);

-- Three queries from lecture 9 part 1 :

--Join query for customers and their orders
SELECT 'Display customer name and the order destination: 'AS Query1 FROM DUAL;
SELECT C.FirstName, C.LastName, S.DestCity, S.DestCountry
FROM Customer C
JOIN AmazonOrder O ON C.Account_ID = O.Account_ID
JOIN Shipment S ON O.Order_Number = S.Order_Number;


--Subquery products more expensive than the average 
SELECT 'Products that are more expensive than the average:'AS Query2 FROM DUAL;

SELECT Product_ID, Price
FROM Product
WHERE Price > (SELECT AVG(Price) FROM Product);


--Query 3 by IN to find shipments with a specific information
SELECT 'List the shipment ID , tracking Number and name of the shipment company:'AS Query3 FROM DUAL;

SELECT Shipment_ID, Tracking_Number, Name
FROM Shipment
WHERE Order_Number IN (SELECT Order_Number FROM AmazonOrder WHERE Payment_Method = 'Credit Card');

--3 queries from lecture 9 part 2:

--Query 1: Count the number of orders per payment method ,group by clause 
SELECT 'Count the number of orders per payment method: 'AS Query4 FROM DUAL;
SELECT Payment_Method, COUNT(*) AS Order_Count
FROM AmazonOrder
GROUP BY Payment_Method;


-- Query 2: Number of shipment sent from each source city , group by clause :
SELECT 'Number of shipment sent from each source city: 'AS Query5 FROM DUAL;
SELECT SoCity, COUNT(*) AS Shipments_From_City
FROM Shipment
GROUP BY SoCity;

--Query 3:Payment method where total amount over 100 , group by having clauses:
SELECT 'Payment methods where total amount over 100: 'AS Query6 FROM DUAL;
SELECT O.Payment_Method, SUM(P.Price) AS Total_Amount
FROM AmazonOrder O
JOIN Product P ON O.Order_Number = P.Order_Number
GROUP BY O.Payment_Method
HAVING SUM(P.Price) > 100;