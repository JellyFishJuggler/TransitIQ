-- dpots
CREATE TABLE depot(
    depot_id VARCHAR(10) PRIMARY KEY,
    depot_name VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    address VARCHAR(200),
    manager_name VARCHAR(50),
    capacity INT NOT NULL
);

-- buses
CREATE TABLE buses(
    bus_id VARCHAR(10) PRIMARY KEY,
    registration_number VARCHAR(20) UNIQUE NOT NULL,
    model VARCHAR(20) NOT NULL,
    manufacturer VARCHAR(20) NOT NULL,
    capacity INT NOT NULL,
    fuel_type VARCHAR(20),
    purchase_date DATE,
    status ENUM('Active', 'Maintenance', 'Retired') NOT NULL,
    depot_id VARCHAR(10) NOT NULL,
    FOREIGN KEY(depot_id) REFERENCES depot(depot_id)
);

CREATE TABLE drivers (
    driver_id VARCHAR(10) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15),
    license_number VARCHAR(30) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary DECIMAL(10,2),
    status ENUM('Active', 'On Leave', 'Retired') NOT NULL,
    depot_id VARCHAR(10) NOT NULL,

    FOREIGN KEY (depot_id)
        REFERENCES depot(depot_id)
);

CREATE TABLE trip_actuals (
    actual_trip_id INT AUTO_INCREMENT PRIMARY KEY,
    trip_id VARCHAR(50) NOT NULL,
    bus_id VARCHAR(10) NOT NULL,
    driver_id VARCHAR(10) NOT NULL,
    trip_date DATE NOT NULL,
    actual_departure DATETIME NOT NULL,
    actual_arrival DATETIME,
    delay_minutes INT DEFAULT 0,
    trip_status ENUM('Scheduled','Running','Completed','Cancelled') NOT NULL,

    FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id),

    FOREIGN KEY (bus_id)
        REFERENCES buses(bus_id),

    FOREIGN KEY (driver_id)
        REFERENCES drivers(driver_id)
);  

DROP TABLE passenger_counts;
DROP TABLE ticket_sales;
DROP TABLE trip_actuals;


CREATE TABLE passenger_counts (
    passenger_count_id INT AUTO_INCREMENT PRIMARY KEY,
    actual_trip_id INT NOT NULL,
    stop_id VARCHAR(20) NOT NULL,
    boarding INT DEFAULT 0,
    alighting INT DEFAULT 0,
    occupancy INT NOT NULL,

    FOREIGN KEY (actual_trip_id)
        REFERENCES trip_actuals(actual_trip_id),

    FOREIGN KEY (stop_id)
        REFERENCES stops(stop_id)
);

CREATE TABLE ticket_sales (
    ticket_sale_id INT AUTO_INCREMENT PRIMARY KEY,
    actual_trip_id INT NOT NULL,
    tickets_sold INT NOT NULL,
    revenue DECIMAL(10,2) NOT NULL,
    payment_method ENUM('Cash','Card','Mobile') NOT NULL,

    FOREIGN KEY (actual_trip_id)
        REFERENCES trip_actuals(actual_trip_id)
);





INSERT INTO depot (depot_id, depot_name, city, address, manager_name, capacity) VALUES
('D001', 'Waterloo Bus Garage', 'London', 'Cornwall Road, Waterloo, London SE1', 'James Wilson', 180),
('D002', 'Stockwell Bus Garage', 'London', 'Binfield Road, Stockwell, London SW4', 'Oliver Brown', 200),
('D003', 'Camberwell Bus Garage', 'London', 'Warham Street, Camberwell, London SE5', 'Charlotte Harris', 170),
('D004', 'Holloway Bus Garage', 'London', 'Highbury Corner, Holloway, London N7', 'Daniel Walker', 160),
('D005', 'Edgware Bus Garage', 'London', 'Colindale Avenue, Edgware, London NW9', 'Emily Taylor', 210),
('D006', 'Brixton Bus Garage', 'London', 'Brixton Hill, London SW2', 'George Robinson', 190),
('D007', 'Tottenham Bus Garage', 'London', 'Brantwood Road, Tottenham, London N17', 'Sophia Green', 175),
('D008', 'West Ham Bus Garage', 'London', 'Stephenson Street, West Ham, London E16', 'Harry Thompson', 185);

SELECT * FROM depot;

INSERT INTO buses
(bus_id, registration_number, model, manufacturer, capacity, fuel_type, purchase_date, status, depot_id)
VALUES
('B001', 'LX68 AHT', 'Enviro400 MMC', 'Alexander Dennis', 87, 'Diesel', '2019-03-15', 'Active', 'D001'),
('B002', 'LTZ1001', 'New Routemaster', 'Wrightbus', 80, 'Hybrid', '2018-07-10', 'Active', 'D001'),
('B003', 'YX19 BGU', 'StreetDeck', 'Wrightbus', 84, 'Diesel', '2020-01-21', 'Active', 'D002'),
('B004', 'SN20 CDE', 'B5LH Gemini 3', 'Volvo', 82, 'Hybrid', '2020-08-18', 'Active', 'D002'),
('B005', 'LK21 DFG', 'Enviro200EV', 'BYD ADL', 40, 'Electric', '2021-05-11', 'Active', 'D003'),
('B006', 'LTZ1045', 'New Routemaster', 'Wrightbus', 80, 'Hybrid', '2017-09-26', 'Maintenance', 'D003'),
('B007', 'YX18 EFH', 'Enviro400 MMC', 'Alexander Dennis', 87, 'Diesel', '2018-11-03', 'Active', 'D004'),
('B008', 'SN69 FJK', 'StreetDeck', 'Wrightbus', 84, 'Diesel', '2019-12-17', 'Maintenance', 'D004'),
('B009', 'LK22 GHM', 'Enviro200EV', 'BYD ADL', 40, 'Electric', '2022-04-05', 'Active', 'D005'),
('B010', 'LTZ1098', 'New Routemaster', 'Wrightbus', 80, 'Hybrid', '2019-06-28', 'Active', 'D005'),
('B011', 'YX21 HNP', 'B5LH Gemini 3', 'Volvo', 82, 'Hybrid', '2021-10-14', 'Active', 'D006'),
('B012', 'SN18 JRT', 'Enviro400 MMC', 'Alexander Dennis', 87, 'Diesel', '2018-02-08', 'Retired', 'D006'),
('B013', 'LK23 KLM', 'Enviro200EV', 'BYD ADL', 40, 'Electric', '2023-01-19', 'Active', 'D007'),
('B014', 'YX20 LNV', 'StreetDeck', 'Wrightbus', 84, 'Diesel', '2020-09-30', 'Active', 'D007'),
('B015', 'LTZ1120', 'New Routemaster', 'Wrightbus', 80, 'Hybrid', '2021-03-12', 'Active', 'D008'),
('B016', 'SN19 MPR', 'B5LH Gemini 3', 'Volvo', 82, 'Hybrid', '2019-08-22', 'Maintenance', 'D008');

SELECT * FROM buses;

INSERT INTO drivers
(driver_id, first_name, last_name, phone, license_number, hire_date, salary, status, depot_id)
VALUES
('DR001', 'James', 'Wilson', '07123456701', 'WILSO801011JW9AB', '2018-04-16', 38500.00, 'Active', 'D001'),
('DR002', 'Emily', 'Carter', '07123456702', 'CARTE825031EC9CD', '2020-09-21', 37200.00, 'On Leave', 'D001'),

('DR003', 'Oliver', 'Brown', '07123456703', 'BROWN790814OB9EF', '2017-11-13', 40100.00, 'Active', 'D002'),
('DR004', 'Charlotte', 'Harris', '07123456704', 'HARRI861205CH9GH', '2021-02-08', 36500.00, 'Active', 'D002'),

('DR005', 'George', 'Robinson', '07123456705', 'ROBIN770623GR9JK', '2016-06-27', 41500.00, 'Active', 'D003'),
('DR006', 'Sophia', 'Green', '07123456706', 'GREEN900912SG9LM', '2022-01-17', 35800.00, 'Active', 'D003'),

('DR007', 'Harry', 'Thompson', '07123456707', 'THOMP811118HT9NP', '2019-07-04', 37900.00, 'Active', 'D004'),
('DR008', 'Amelia', 'White', '07123456708', 'WHITE851230AW9QR', '2018-12-10', 38800.00, 'On Leave', 'D004'),

('DR009', 'Jack', 'Taylor', '07123456709', 'TAYLO780406JT9ST', '2015-09-15', 42300.00, 'Active', 'D005'),
('DR010', 'Grace', 'Evans', '07123456710', 'EVANS920722GE9UV', '2023-03-20', 35000.00, 'Active', 'D005'),

('DR011', 'Thomas', 'Walker', '07123456711', 'WALKE830915TW9WX', '2017-05-29', 39600.00, 'Active', 'D006'),
('DR012', 'Isla', 'Hall', '07123456712', 'HALLL891101IH9YZ', '2020-08-31', 37100.00, 'Active', 'D006'),

('DR013', 'William', 'Young', '07123456713', 'YOUNG820210WY9AA', '2016-10-12', 40900.00, 'Retired', 'D007'),
('DR014', 'Mia', 'King', '07123456714', 'KINGG930415MK9BB', '2022-06-06', 35600.00, 'Active', 'D007'),

('DR015', 'Henry', 'Scott', '07123456715', 'SCOTT840927HS9CC', '2018-01-22', 39000.00, 'Active', 'D008'),
('DR016', 'Lily', 'Baker', '07123456716', 'BAKER910803LB9DD', '2021-11-15', 36700.00, 'Active', 'D008');

SELECT * FROM drivers;

SELECT * FROM trip_actuals;


INSERT INTO passenger_counts
(actual_trip_id, stop_id, boarding, alighting, occupancy)
VALUES
(1,'4900164307',12,0,12),
(1,'490010009W',8,2,18),
(1,'03700168',6,4,20),
(1,'03700166',3,5,18),

(2,'4900164307',15,0,15),
(2,'490010009W',5,3,17),
(2,'03700168',7,4,20),
(2,'03700166',2,6,16),

(3,'036006009010',9,0,9),
(3,'036006008008',6,1,14),
(3,'036006007007',4,3,15),
(3,'036006005005',2,5,12),

(4,'036006218218',11,0,11),
(4,'036006001458',8,2,17),
(4,'036006221222',5,4,18),
(4,'036006300300',3,7,14),

(5,'03700556',10,0,10),
(5,'03700335',6,2,14),
(5,'03700429',8,3,19),
(5,'03700430',2,6,15);

SELECT * FROM passenger_counts;

INSERT INTO ticket_sales
(actual_trip_id,tickets_sold,revenue,payment_method)
VALUES
(1,34,89.50,'Card'),
(2,29,71.00,'Cash'),
(3,41,118.75,'Mobile'),
(4,27,69.25,'Card'),
(5,36,94.50,'Mobile'),
(6,22,55.00,'Cash'),
(7,47,132.00,'Card'),
(8,31,82.50,'Mobile'),
(9,39,108.75,'Card'),
(10,26,65.00,'Cash'),
(11,44,121.00,'Mobile'),
(12,18,45.00,'Cash'),
(13,38,102.50,'Card'),
(14,42,116.00,'Mobile'),
(15,33,86.75,'Card'),
(16,25,63.25,'Cash');

SELECT * FROM ticket_sales;