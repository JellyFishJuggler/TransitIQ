CREATE TABLE agency (
    agency_id VARCHAR(20) PRIMARY KEY,
    agency_name VARCHAR(100) NOT NULL,
    agency_url VARCHAR(255) NOT NULL,
    agency_timezone VARCHAR(50) NOT NULL,
    agency_lang VARCHAR(10),
    agency_phone VARCHAR(50),
    agency_fare_url VARCHAR(255),
    agency_email VARCHAR(100)
);

CREATE TABLE calendar (
    service_id VARCHAR(50) PRIMARY KEY,
    monday TINYINT NOT NULL,
    tuesday TINYINT NOT NULL,
    wednesday TINYINT NOT NULL,
    thursday TINYINT NOT NULL,
    friday TINYINT NOT NULL,
    saturday TINYINT NOT NULL,
    sunday TINYINT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL
);

CREATE TABLE calendar_date (
    service_id VARCHAR(50),
    date DATE,
    exception_type TINYINT,

    PRIMARY KEY (service_id, date),

    FOREIGN KEY (service_id)
        REFERENCES calendar(service_id)
);

CREATE TABLE routes (
    route_id VARCHAR(20) PRIMARY KEY,
    agency_id VARCHAR(20) NOT NULL,
    route_short_name VARCHAR(50) NOT NULL,
    route_long_name VARCHAR(100),
    route_desc VARCHAR(255),
    route_type INT NOT NULL,
    route_url VARCHAR(255),
    route_color VARCHAR(10),
    route_text_color VARCHAR(10),

    FOREIGN KEY (agency_id)
        REFERENCES agency(agency_id)
);

CREATE TABLE shapes (
    shape_id VARCHAR(30) NOT NULL,
    shape_pt_lat DECIMAL(10,8) NOT NULL,
    shape_pt_lon DECIMAL(11,8) NOT NULL,
    shape_pt_sequence INT NOT NULL,
    shape_dist_traveled DECIMAL(10,2),

    PRIMARY KEY (shape_id, shape_pt_sequence)
);

CREATE TABLE stops (
    stop_id VARCHAR(20) NOT NULL,
    stop_code VARCHAR(20),
    stop_name VARCHAR(100) NOT NULL,
    stop_desc VARCHAR(255),
    stop_lat DECIMAL(10,8) NOT NULL,
    stop_lon DECIMAL(11,8) NOT NULL,
    zone_id VARCHAR(20),
    stop_url VARCHAR(255),
    location_type TINYINT NOT NULL,
    parent_station VARCHAR(20),
    stop_timezone VARCHAR(50),
    wheelchair_boarding TINYINT NOT NULL,

    PRIMARY KEY (stop_id),

    FOREIGN KEY (parent_station)
        REFERENCES stops(stop_id)
);

CREATE TABLE trips (
    route_id VARCHAR(20) NOT NULL,
    service_id VARCHAR(50) NOT NULL,
    trip_id VARCHAR(50) NOT NULL,
    trip_headsign VARCHAR(100),
    trip_short_name VARCHAR(50),
    direction_id TINYINT NOT NULL,
    block_id INT,
    shape_id VARCHAR(30) NOT NULL,
    wheelchair_accessible TINYINT,
    bikes_allowed TINYINT,

    PRIMARY KEY (trip_id),

    FOREIGN KEY (route_id)
        REFERENCES routes(route_id),

    FOREIGN KEY (service_id)
        REFERENCES calendar(service_id),

    FOREIGN KEY (shape_id)
        REFERENCES shapes(shape_id)
);

CREATE TABLE stop_times (
    trip_id VARCHAR(50) NOT NULL,
    arrival_time TIME NOT NULL,
    departure_time TIME NOT NULL,
    stop_id VARCHAR(20) NOT NULL,
    stop_sequence INT NOT NULL,
    stop_headsign VARCHAR(100),
    pickup_type TINYINT,
    drop_off_type TINYINT,
    shape_dist_traveled DECIMAL(10,2),
    timepoint TINYINT,

    PRIMARY KEY (trip_id, stop_sequence),

    FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id),

    FOREIGN KEY (stop_id)
        REFERENCES stops(stop_id)
);

SHOW TABLES;