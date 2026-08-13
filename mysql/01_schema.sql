-- LyteZen Motorcycles - Test Database Schema
-- Engine: MySQL 8.0.16+ (CHECK constraints are parsed but not enforced before 8.0.16)

CREATE DATABASE IF NOT EXISTS lytezen_motorcycles
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE lytezen_motorcycles;

-- ============================================================
-- manufacturers
-- ============================================================
CREATE TABLE manufacturers (
    manufacturer_id     INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    manufacturer_name   VARCHAR(100) NOT NULL UNIQUE,
    country               VARCHAR(100),
    founded_year          SMALLINT,
    website                VARCHAR(255),
    created_at             DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE = InnoDB;

-- ============================================================
-- motorcycles (each row is a single, serialized physical unit)
-- ============================================================
CREATE TABLE motorcycles (
    motorcycle_id      INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    manufacturer_id       INT UNSIGNED NOT NULL,
    model_name              VARCHAR(100) NOT NULL,
    model_year                SMALLINT NOT NULL,
    category                    VARCHAR(20) NOT NULL,
    engine_cc                     SMALLINT,
    engine_type                     VARCHAR(50),
    transmission_type                 VARCHAR(30),
    color                                VARCHAR(50),
    vin                                   CHAR(17) NOT NULL UNIQUE,
    `condition`                              VARCHAR(10) NOT NULL DEFAULT 'New',
    mileage                                    INT NOT NULL DEFAULT 0,
    status                                       VARCHAR(20) NOT NULL DEFAULT 'In Stock',
    base_price                                     DECIMAL(10, 2) NOT NULL,
    created_at                                       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_motorcycles_manufacturer FOREIGN KEY (manufacturer_id) REFERENCES manufacturers (manufacturer_id),
    CONSTRAINT chk_motorcycles_category CHECK (category IN ('Cruiser', 'Sport', 'Touring', 'Standard', 'Off-Road', 'Adventure', 'Scooter')),
    CONSTRAINT chk_motorcycles_condition CHECK (`condition` IN ('New', 'Used')),
    CONSTRAINT chk_motorcycles_status CHECK (status IN ('In Stock', 'Sold', 'On Order', 'In Service'))
) ENGINE = InnoDB;

CREATE INDEX idx_motorcycles_manufacturer ON motorcycles (manufacturer_id);
CREATE INDEX idx_motorcycles_status ON motorcycles (status);

-- ============================================================
-- parts (stocked in quantity, not individually serialized)
-- ============================================================
CREATE TABLE parts (
    part_id             INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    manufacturer_id        INT UNSIGNED NOT NULL,
    part_number               VARCHAR(50) NOT NULL UNIQUE,
    part_name                    VARCHAR(150) NOT NULL,
    category                       VARCHAR(30) NOT NULL,
    description                      TEXT,
    unit_price                         DECIMAL(10, 2) NOT NULL,
    stock_quantity                       INT NOT NULL DEFAULT 0,
    created_at                             DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_parts_manufacturer FOREIGN KEY (manufacturer_id) REFERENCES manufacturers (manufacturer_id),
    CONSTRAINT chk_parts_category CHECK (category IN ('Engine', 'Brakes', 'Exhaust', 'Electrical', 'Body', 'Suspension', 'Tires', 'Drivetrain', 'Accessories')),
    CONSTRAINT chk_parts_stock_nonneg CHECK (stock_quantity >= 0)
) ENGINE = InnoDB;

CREATE INDEX idx_parts_manufacturer ON parts (manufacturer_id);
CREATE INDEX idx_parts_category ON parts (category);

-- ============================================================
-- prices (historical price log for motorcycles and parts)
-- ============================================================
CREATE TABLE prices (
    price_id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    motorcycle_id           INT UNSIGNED NULL,
    part_id                    INT UNSIGNED NULL,
    price                         DECIMAL(10, 2) NOT NULL,
    effective_date                  DATE NOT NULL,
    end_date                          DATE NULL,
    created_at                          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_prices_motorcycle FOREIGN KEY (motorcycle_id) REFERENCES motorcycles (motorcycle_id),
    CONSTRAINT fk_prices_part FOREIGN KEY (part_id) REFERENCES parts (part_id),
    CONSTRAINT chk_prices_one_item CHECK (
        (motorcycle_id IS NOT NULL AND part_id IS NULL) OR
        (motorcycle_id IS NULL AND part_id IS NOT NULL)
    )
) ENGINE = InnoDB;

CREATE INDEX idx_prices_motorcycle ON prices (motorcycle_id);
CREATE INDEX idx_prices_part ON prices (part_id);

-- ============================================================
-- employees
-- ============================================================
CREATE TABLE employees (
    employee_id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    first_name             VARCHAR(50) NOT NULL,
    last_name                 VARCHAR(50) NOT NULL,
    email                        VARCHAR(150) NOT NULL UNIQUE,
    phone                           VARCHAR(20),
    role                               VARCHAR(20) NOT NULL,
    hire_date                            DATE NOT NULL,
    created_at                              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employees_role CHECK (role IN ('Sales', 'Manager', 'Technician'))
) ENGINE = InnoDB;

-- ============================================================
-- customers
-- ============================================================
CREATE TABLE customers (
    customer_id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    first_name              VARCHAR(50) NOT NULL,
    last_name                  VARCHAR(50) NOT NULL,
    email                          VARCHAR(150) NOT NULL UNIQUE,
    phone                             VARCHAR(20),
    address_line1                        VARCHAR(150),
    address_line2                           VARCHAR(150),
    city                                        VARCHAR(100),
    state_province                                 VARCHAR(100),
    postal_code                                       VARCHAR(20),
    country                                              VARCHAR(100),
    created_at                                              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE = InnoDB;

-- ============================================================
-- orders
-- ============================================================
CREATE TABLE orders (
    order_id             INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    customer_id              INT UNSIGNED NOT NULL,
    employee_id                  INT UNSIGNED NULL,
    order_date                       DATE NOT NULL DEFAULT (CURRENT_DATE),
    status                               VARCHAR(20) NOT NULL DEFAULT 'Pending',
    shipping_address                       VARCHAR(255),
    notes                                      TEXT,
    created_at                                    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id),
    CONSTRAINT chk_orders_status CHECK (status IN ('Pending', 'Processing', 'Completed', 'Cancelled'))
) ENGINE = InnoDB;

CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_orders_employee ON orders (employee_id);
CREATE INDEX idx_orders_date ON orders (order_date);

-- ============================================================
-- purchases (order line items - one row per motorcycle or part sold)
-- ============================================================
CREATE TABLE purchases (
    purchase_id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_id                 INT UNSIGNED NOT NULL,
    motorcycle_id                INT UNSIGNED NULL,
    part_id                          INT UNSIGNED NULL,
    quantity                             INT NOT NULL DEFAULT 1,
    unit_price                              DECIMAL(10, 2) NOT NULL,
    line_total                                 DECIMAL(12, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    CONSTRAINT fk_purchases_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_purchases_motorcycle FOREIGN KEY (motorcycle_id) REFERENCES motorcycles (motorcycle_id),
    CONSTRAINT fk_purchases_part FOREIGN KEY (part_id) REFERENCES parts (part_id),
    CONSTRAINT chk_purchases_qty_positive CHECK (quantity > 0),
    CONSTRAINT chk_purchases_one_item CHECK (
        (motorcycle_id IS NOT NULL AND part_id IS NULL) OR
        (motorcycle_id IS NULL AND part_id IS NOT NULL)
    ),
    CONSTRAINT chk_purchases_motorcycle_qty CHECK (
        motorcycle_id IS NULL OR quantity = 1
    )
) ENGINE = InnoDB;

CREATE INDEX idx_purchases_order ON purchases (order_id);
CREATE INDEX idx_purchases_motorcycle ON purchases (motorcycle_id);
CREATE INDEX idx_purchases_part ON purchases (part_id);

-- ============================================================
-- payments
-- ============================================================
CREATE TABLE payments (
    payment_id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_id                 INT UNSIGNED NOT NULL,
    payment_date                 DATE NOT NULL DEFAULT (CURRENT_DATE),
    amount                           DECIMAL(10, 2) NOT NULL,
    payment_method                      VARCHAR(20) NOT NULL,
    status                                  VARCHAR(20) NOT NULL DEFAULT 'Pending',
    created_at                                 DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT chk_payments_method CHECK (payment_method IN ('Cash', 'Credit Card', 'Debit Card', 'Financing', 'Check')),
    CONSTRAINT chk_payments_status CHECK (status IN ('Pending', 'Completed', 'Failed', 'Refunded'))
) ENGINE = InnoDB;

CREATE INDEX idx_payments_order ON payments (order_id);
