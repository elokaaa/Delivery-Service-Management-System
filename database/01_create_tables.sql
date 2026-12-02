-- Delivery Service Management System | PostgreSQL
-- Run in a new database. Drop order is safe for repeatable classroom setup.
DROP TABLE IF EXISTS delivery_issues, customer_feedback, courier_shifts, payments,
 delivery_prices, delivery_status_history, deliveries, orders, delivery_zones,
 vehicles, couriers, customer_addresses, customers CASCADE;

CREATE TABLE customers (
    customer_id      SERIAL PRIMARY KEY,
    full_name        VARCHAR(120) NOT NULL,
    phone            VARCHAR(20) NOT NULL UNIQUE,
    email            VARCHAR(120) UNIQUE,
    registered_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id       SERIAL PRIMARY KEY,
    customer_id      INT NOT NULL REFERENCES customers(customer_id),
    city             VARCHAR(80) NOT NULL,
    street           VARCHAR(120) NOT NULL,
    building         VARCHAR(20) NOT NULL,
    apartment        VARCHAR(20),
    address_type     VARCHAR(20) NOT NULL DEFAULT 'home'
);

CREATE TABLE couriers (
    courier_id       SERIAL PRIMARY KEY,
    full_name        VARCHAR(120) NOT NULL,
    phone            VARCHAR(20) NOT NULL UNIQUE,
    hire_date        DATE NOT NULL,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'active'
);

CREATE TABLE vehicles (
    vehicle_id       SERIAL PRIMARY KEY,
    courier_id       INT REFERENCES couriers(courier_id),
    vehicle_type     VARCHAR(30) NOT NULL,
    plate_number     VARCHAR(20) NOT NULL UNIQUE,
    capacity_kg      NUMERIC(7,2) NOT NULL
);

CREATE TABLE delivery_zones (
    zone_id          SERIAL PRIMARY KEY,
    zone_name        VARCHAR(80) NOT NULL UNIQUE,
    city             VARCHAR(80) NOT NULL,
    base_distance_km NUMERIC(7,2) NOT NULL,
    active           BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE orders (
    order_id         SERIAL PRIMARY KEY,
    customer_id      INT NOT NULL REFERENCES customers(customer_id),
    pickup_address_id INT NOT NULL REFERENCES customer_addresses(address_id),
    destination_address_id INT NOT NULL REFERENCES customer_addresses(address_id),
    zone_id          INT NOT NULL REFERENCES delivery_zones(zone_id),
    created_at       TIMESTAMP NOT NULL,
    promised_at     TIMESTAMP NOT NULL,
    package_weight_kg NUMERIC(7,2) NOT NULL,
    service_type     VARCHAR(20) NOT NULL DEFAULT 'standard',
    order_status     VARCHAR(20) NOT NULL DEFAULT 'new'
);

CREATE TABLE deliveries (
    delivery_id      SERIAL PRIMARY KEY,
    order_id         INT NOT NULL UNIQUE REFERENCES orders(order_id),
    courier_id       INT NOT NULL REFERENCES couriers(courier_id),
    vehicle_id       INT REFERENCES vehicles(vehicle_id),
    assigned_at      TIMESTAMP NOT NULL,
    picked_up_at     TIMESTAMP,
    delivered_at     TIMESTAMP,
    delivery_status  VARCHAR(20) NOT NULL DEFAULT 'assigned'
);

CREATE TABLE delivery_status_history (
    history_id       SERIAL PRIMARY KEY,
    delivery_id      INT NOT NULL REFERENCES deliveries(delivery_id),
    status           VARCHAR(30) NOT NULL,
    status_time      TIMESTAMP NOT NULL,
    comment          VARCHAR(250)
);

CREATE TABLE delivery_prices (
    price_id         SERIAL PRIMARY KEY,
    zone_id          INT NOT NULL REFERENCES delivery_zones(zone_id),
    service_type     VARCHAR(20) NOT NULL,
    base_price       NUMERIC(10,2) NOT NULL,
    price_per_kg     NUMERIC(10,2) NOT NULL,
    effective_from   DATE NOT NULL,
    UNIQUE(zone_id, service_type, effective_from)
);

CREATE TABLE payments (
    payment_id       SERIAL PRIMARY KEY,
    order_id         INT NOT NULL UNIQUE REFERENCES orders(order_id),
    amount           NUMERIC(10,2) NOT NULL,
    payment_method   VARCHAR(20) NOT NULL,
    payment_status   VARCHAR(20) NOT NULL DEFAULT 'pending',
    paid_at          TIMESTAMP
);

CREATE TABLE courier_shifts (
    shift_id         SERIAL PRIMARY KEY,
    courier_id       INT NOT NULL REFERENCES couriers(courier_id),
    shift_start      TIMESTAMP NOT NULL,
    shift_end        TIMESTAMP,
    shift_zone_id    INT REFERENCES delivery_zones(zone_id)
);

CREATE TABLE customer_feedback (
    feedback_id      SERIAL PRIMARY KEY,
    delivery_id      INT NOT NULL UNIQUE REFERENCES deliveries(delivery_id),
    customer_id      INT NOT NULL REFERENCES customers(customer_id),
    rating           INT NOT NULL,
    feedback_text    VARCHAR(500),
    submitted_at     TIMESTAMP NOT NULL
);

CREATE TABLE delivery_issues (
    issue_id         SERIAL PRIMARY KEY,
    delivery_id      INT NOT NULL REFERENCES deliveries(delivery_id),
    issue_type       VARCHAR(40) NOT NULL,
    description      VARCHAR(500) NOT NULL,
    reported_at      TIMESTAMP NOT NULL,
    resolution_status VARCHAR(20) NOT NULL DEFAULT 'open',
    resolved_at      TIMESTAMP
);
