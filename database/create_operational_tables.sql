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
    actual_trip_id VARCHAR(10) PRIMARY KEY,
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

CREATE TABLE passenger_counts (
    passenger_count_id VARCHAR(10) PRIMARY KEY,
    actual_trip_id VARCHAR(10) NOT NULL,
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
    ticket_sale_id VARCHAR(10) PRIMARY KEY,
    actual_trip_id VARCHAR(10) NOT NULL,
    tickets_sold INT NOT NULL,
    revenue DECIMAL(10,2) NOT NULL,
    payment_method ENUM('Cash','Card','Mobile') NOT NULL,

    FOREIGN KEY (actual_trip_id)
        REFERENCES trip_actuals(actual_trip_id)
);

