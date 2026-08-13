-- LyteZen Motorcycles - Test Database Schema
-- Engine: PostgreSQL 13+

CREATE DATABASE lytezen_motorcycles;
-- Connect to it before running the rest of this script, e.g.:
-- \c lytezen_motorcycles

-- ============================================================
-- manufacturers
-- ============================================================
CREATE TABLE manufacturers (
    manufacturer_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    manufacturer_name   VARCHAR(100) NOT NULL UNIQUE,
    country              VARCHAR(100),
    founded_year         SMALLINT,
    website               VARCHAR(255),
    created_at            TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ============================================================
-- motorcycles (each row is a single, serialized physical unit)
-- ============================================================
CREATE TABLE motorcycles (
    motorcycle_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    manufacturer_id    INTEGER NOT NULL REFERENCES manufacturers (manufacturer_id),
    model_name          VARCHAR(100) NOT NULL,
    model_year           SMALLINT NOT NULL,
    category              VARCHAR(20) NOT NULL
        CHECK (category IN ('Cruiser', 'Sport', 'Touring', 'Standard', 'Off-Road', 'Adventure', 'Scooter')),
    engine_cc             SMALLINT,
    engine_type           VARCHAR(50),
    transmission_type    VARCHAR(30),
    color                  VARCHAR(50),
    vin                    CHAR(17) NOT NULL UNIQUE,
    condition              VARCHAR(10) NOT NULL DEFAULT 'New'
        CHECK (condition IN ('New', 'Used')),
    mileage                INTEGER NOT NULL DEFAULT 0,
    status                 VARCHAR(20) NOT NULL DEFAULT 'In Stock'
        CHECK (status IN ('In Stock', 'Sold', 'On Order', 'In Service')),
    base_price             NUMERIC(10, 2) NOT NULL,
    created_at            TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_motorcycles_manufacturer ON motorcycles (manufacturer_id);
CREATE INDEX idx_motorcycles_status ON motorcycles (status);

-- ============================================================
-- parts (stocked in quantity, not individually serialized)
-- ============================================================
CREATE TABLE parts (
    part_id             INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    manufacturer_id      INTEGER NOT NULL REFERENCES manufacturers (manufacturer_id),
    part_number           VARCHAR(50) NOT NULL UNIQUE,
    part_name             VARCHAR(150) NOT NULL,
    category               VARCHAR(30) NOT NULL
        CHECK (category IN ('Engine', 'Brakes', 'Exhaust', 'Electrical', 'Body', 'Suspension', 'Tires', 'Drivetrain', 'Accessories')),
    description             TEXT,
    unit_price              NUMERIC(10, 2) NOT NULL,
    stock_quantity          INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    created_at              TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_parts_manufacturer ON parts (manufacturer_id);
CREATE INDEX idx_parts_category ON parts (category);

-- ============================================================
-- prices (historical price log for motorcycles and parts)
-- ============================================================
CREATE TABLE prices (
    price_id           INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    motorcycle_id        INTEGER REFERENCES motorcycles (motorcycle_id),
    part_id               INTEGER REFERENCES parts (part_id),
    price                  NUMERIC(10, 2) NOT NULL,
    effective_date        DATE NOT NULL,
    end_date               DATE,
    created_at            TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_prices_one_item CHECK (
        (motorcycle_id IS NOT NULL AND part_id IS NULL) OR
        (motorcycle_id IS NULL AND part_id IS NOT NULL)
    )
);

CREATE INDEX idx_prices_motorcycle ON prices (motorcycle_id);
CREATE INDEX idx_prices_part ON prices (part_id);

-- ============================================================
-- employees
-- ============================================================
CREATE TABLE employees (
    employee_id       INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name          VARCHAR(50) NOT NULL,
    last_name            VARCHAR(50) NOT NULL,
    email                 VARCHAR(150) NOT NULL UNIQUE,
    phone                 VARCHAR(20),
    role                   VARCHAR(20) NOT NULL
        CHECK (role IN ('Sales', 'Manager', 'Technician')),
    hire_date             DATE NOT NULL,
    created_at            TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ============================================================
-- customers
-- ============================================================
CREATE TABLE customers (
    customer_id       INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name          VARCHAR(50) NOT NULL,
    last_name            VARCHAR(50) NOT NULL,
    email                 VARCHAR(150) NOT NULL UNIQUE,
    phone                 VARCHAR(20),
    address_line1        VARCHAR(150),
    address_line2        VARCHAR(150),
    city                   VARCHAR(100),
    state_province        VARCHAR(100),
    postal_code            VARCHAR(20),
    country                VARCHAR(100),
    created_at            TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ============================================================
-- orders
-- ============================================================
CREATE TABLE orders (
    order_id           INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id          INTEGER NOT NULL REFERENCES customers (customer_id),
    employee_id           INTEGER REFERENCES employees (employee_id),
    order_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    status                 VARCHAR(20) NOT NULL DEFAULT 'Pending'
        CHECK (status IN ('Pending', 'Processing', 'Completed', 'Cancelled')),
    shipping_address      VARCHAR(255),
    notes                  TEXT,
    created_at            TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_orders_employee ON orders (employee_id);
CREATE INDEX idx_orders_date ON orders (order_date);

-- ============================================================
-- purchases (order line items - one row per motorcycle or part sold)
-- ============================================================
CREATE TABLE purchases (
    purchase_id       INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id             INTEGER NOT NULL REFERENCES orders (order_id),
    motorcycle_id         INTEGER REFERENCES motorcycles (motorcycle_id),
    part_id               INTEGER REFERENCES parts (part_id),
    quantity               INTEGER NOT NULL DEFAULT 1 CHECK (quantity > 0),
    unit_price             NUMERIC(10, 2) NOT NULL,
    line_total             NUMERIC(12, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    CONSTRAINT chk_purchases_one_item CHECK (
        (motorcycle_id IS NOT NULL AND part_id IS NULL) OR
        (motorcycle_id IS NULL AND part_id IS NOT NULL)
    ),
    CONSTRAINT chk_purchases_motorcycle_qty CHECK (
        motorcycle_id IS NULL OR quantity = 1
    )
);

CREATE INDEX idx_purchases_order ON purchases (order_id);
CREATE INDEX idx_purchases_motorcycle ON purchases (motorcycle_id);
CREATE INDEX idx_purchases_part ON purchases (part_id);

-- ============================================================
-- payments
-- ============================================================
CREATE TABLE payments (
    payment_id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id              INTEGER NOT NULL REFERENCES orders (order_id),
    payment_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    amount                  NUMERIC(10, 2) NOT NULL,
    payment_method          VARCHAR(20) NOT NULL
        CHECK (payment_method IN ('Cash', 'Credit Card', 'Debit Card', 'Financing', 'Check')),
    status                   VARCHAR(20) NOT NULL DEFAULT 'Pending'
        CHECK (status IN ('Pending', 'Completed', 'Failed', 'Refunded')),
    created_at              TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_payments_order ON payments (order_id);
