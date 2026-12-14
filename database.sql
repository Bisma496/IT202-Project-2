
-- IT 202 Project 2: Moving On Up
-- Phase One: MySQL Database

CREATE TABLE IF NOT EXISTS representatives (
    representative_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(30) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS clients (
    client_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS representative_clients (
    representative_id INT NOT NULL,
    client_id INT NOT NULL,
    PRIMARY KEY (representative_id, client_id),
    FOREIGN KEY (representative_id)
        REFERENCES representatives(representative_id),
    FOREIGN KEY (client_id)
        REFERENCES clients(client_id)
);

CREATE TABLE IF NOT EXISTS client_personal_info (
    client_id INT PRIMARY KEY,
    street_number VARCHAR(10) NOT NULL,
    street_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state CHAR(2) NOT NULL,
    zip_code VARCHAR(10) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    FOREIGN KEY (client_id)
        REFERENCES clients(client_id)
);

CREATE TABLE IF NOT EXISTS moving_events (
    moving_id INT PRIMARY KEY,
    representative_id INT NOT NULL,
    client_id INT NOT NULL,
    destination_street_number VARCHAR(10) NOT NULL,
    destination_street_name VARCHAR(100) NOT NULL,
    destination_city VARCHAR(50) NOT NULL,
    destination_state CHAR(2) NOT NULL,
    destination_zip VARCHAR(10) NOT NULL,
    moving_date DATE NOT NULL,
    total_weight DECIMAL(10,2) NOT NULL,
    miles DECIMAL(10,2) NOT NULL,
    total_cost DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (representative_id, client_id)
        REFERENCES representative_clients(
            representative_id, client_id
        )
);

CREATE TABLE IF NOT EXISTS special_instructions (
    moving_id INT PRIMARY KEY,
    instructions TEXT NOT NULL,
    FOREIGN KEY (moving_id)
        REFERENCES moving_events(moving_id)
        ON DELETE CASCADE
);


-- Insert 10 Moving Company Representatives
-- Fictional records for classroom testing

INSERT INTO representatives
(representative_id, first_name, last_name, password, phone, email)
VALUES
(1001, 'Jordan', 'Parker', '$2y$12$ZoBJNFqZcpJH60VQHWm9cu1zcQS0/O2ByizLLEBAMKdec1MtRm7za', '201-555-0101 ext 123', 'jordan@mou.com'),
(1002, 'Emma', 'Wilson', '$2y$12$gd/YWjw5FpefYRYnndw2q.TciB9VgPSR5u0J1WAN91RamqmcHnaX2', '201-555-0102 ext 124', 'emma@mou.com'),
(1003, 'Liam', 'Johnson', '$2y$12$7vdxKaeeQO2MyOojD55A2./ECKV9LVxwjA/.9hkW04FcR2g924n/y', '201-555-0103 ext 125', 'liam@mou.com'),
(1004, 'Olivia', 'Brown', '$2y$12$kaVM8L2t5Ec3lxlta2i2wOyIJ5BLfA1wm1Clc0JdpSYKK1rtYsipC', '201-555-0104 ext 126', 'olivia@mou.com'),
(1005, 'Noah', 'Davis', '$2y$12$7UIhcXhje8jf9r81FHLq/OMAu2UAcpi.JpEyb/OsdJv/3W8rNiFb.', '201-555-0105 ext 127', 'noah@mou.com'),
(1006, 'Ava', 'Miller', '$2y$12$ENbYMsRjHv26mPuutD6qQOOAD9dlmwS243CW2cDSfvnvaZDnllyR6', '201-555-0106 ext 128', 'ava@mou.com'),
(1007, 'Ethan', 'Moore', '$2y$12$pRnA0NgeMl/3MUBRh.mR9.a25T3Yeoub9vOBuEoUHZLPJ9iovwjHO', '201-555-0107 ext 129', 'ethan@mou.com'),
(1008, 'Sophia', 'Taylor', '$2y$12$xR69CY7qvGQIPkJTvGtNm.LMjdqAUP.Bz7pIV5OwQt5zFZPrMIsRa', '201-555-0108 ext 130', 'sophia@mou.com'),
(1009, 'Mason', 'Anderson', '$2y$12$Vb00mm5jkxg2xHEmYZVwj.AX2jYSKgAcARBGXkpjXEDiDpr8WvvfS', '201-555-0109 ext 131', 'mason@mou.com'),
(1010, 'Isabella', 'Thomas', '$2y$12$NYHOKK.mQHbAGE0a4sbgLeVp6dzWBLoNlNnJ7LerpThlJsuPA9IiC', '201-555-0110 ext 132', 'isabella@mou.com');



-- Insert 10 Clients

INSERT INTO clients (client_id, first_name, last_name)
VALUES
(2001, 'Michael', 'Smith'),
(2002, 'Emily', 'Johnson'),
(2003, 'Daniel', 'Williams'),
(2004, 'Sarah', 'Brown'),
(2005, 'David', 'Jones'),
(2006, 'Jessica', 'Garcia'),
(2007, 'James', 'Martinez'),
(2008, 'Ashley', 'Davis'),
(2009, 'Christopher', 'Wilson'),
(2010, 'Amanda', 'Taylor');

-- Connect Representatives to Clients

INSERT INTO representative_clients
(representative_id, client_id)
VALUES
(1001, 2001),
(1002, 2002),
(1003, 2003),
(1004, 2004),
(1005, 2005),
(1006, 2006),
(1007, 2007),
(1008, 2008),
(1009, 2009),
(1010, 2010);

-- One client can work with multiple representatives
INSERT INTO representative_clients
(representative_id, client_id)
VALUES
(1001, 2002),
(1003, 2005);


-- Client Personal Information
-- Fictional test data

INSERT INTO client_personal_info
(client_id, street_number, street_name, city, state, zip_code, phone)
VALUES
(2001, '101', 'Maple Street', 'Newark', 'NJ', '07102', '201-555-0201'),
(2002, '202', 'Oak Avenue', 'Jersey City', 'NJ', '07302', '201-555-0202'),
(2003, '303', 'Pine Road', 'Edison', 'NJ', '08817', '201-555-0203'),
(2004, '404', 'Cedar Lane', 'New Brunswick', 'NJ', '08901', '201-555-0204'),
(2005, '505', 'Elm Street', 'Trenton', 'NJ', '08608', '201-555-0205'),
(2006, '606', 'Birch Avenue', 'Hoboken', 'NJ', '07030', '201-555-0206'),
(2007, '707', 'Willow Road', 'Paterson', 'NJ', '07501', '201-555-0207'),
(2008, '808', 'Cherry Street', 'Elizabeth', 'NJ', '07201', '201-555-0208'),
(2009, '909', 'Spruce Lane', 'Clifton', 'NJ', '07011', '201-555-0209'),
(2010, '110', 'Walnut Avenue', 'Rahway', 'NJ', '07065', '201-555-0210');


-- Moving Event Records
-- Fictional moving bookings for all 10 clients

INSERT INTO moving_events
(moving_id, representative_id, client_id,
destination_street_number, destination_street_name,
destination_city, destination_state, destination_zip,
moving_date, total_weight, miles, total_cost)
VALUES
(3001, 1001, 2001, '210', 'Broad Street',
'Newark', 'NJ', '07102', '2027-01-15', 1500, 12, 650.00),

(3002, 1002, 2002, '325', 'Washington Street',
'Jersey City', 'NJ', '07302', '2027-01-20', 1800, 18, 780.00),

(3003, 1003, 2003, '440', 'Main Street',
'Edison', 'NJ', '08817', '2027-02-05', 2200, 25, 950.00),

(3004, 1004, 2004, '550', 'George Street',
'New Brunswick', 'NJ', '08901', '2027-02-10', 1300, 15, 600.00),

(3005, 1005, 2005, '615', 'State Street',
'Trenton', 'NJ', '08608', '2027-02-18', 2500, 35, 1150.00),

(3006, 1006, 2006, '720', 'Hudson Street',
'Hoboken', 'NJ', '07030', '2027-03-01', 1700, 20, 750.00),

(3007, 1007, 2007, '835', 'Market Street',
'Paterson', 'NJ', '07501', '2027-03-12', 2000, 28, 890.00),

(3008, 1008, 2008, '940', 'Morris Avenue',
'Elizabeth', 'NJ', '07201', '2027-03-20', 1400, 16, 620.00),

(3009, 1009, 2009, '105', 'Clifton Avenue',
'Clifton', 'NJ', '07011', '2027-04-05', 1900, 22, 820.00),

(3010, 1010, 2010, '225', 'Irving Street',
'Rahway', 'NJ', '07065', '2027-04-15', 1600, 19, 700.00);


-- Special Moving Instructions
-- Fictional instructions for all 10 moving events

INSERT INTO special_instructions (moving_id, instructions)
VALUES
(3001, 'Pack fragile glass items carefully and label all boxes.'),
(3002, 'Disassemble bedroom furniture before moving.'),
(3003, 'Use protective wrapping for electronics and televisions.'),
(3004, 'Handle antique furniture with extra care.'),
(3005, 'Provide additional packing boxes and bubble wrap.'),
(3006, 'Move large furniture using protective blankets.'),
(3007, 'Keep important documents in separate labeled boxes.'),
(3008, 'Place kitchen boxes directly in the new kitchen.'),
(3009, 'Use special packaging for mirrors and artwork.'),
(3010, 'Unload bedroom furniture first and assemble beds.');


