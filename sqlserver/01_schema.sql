-- LyteZen Motorcycles - Test Database Schema
-- Engine: SQL Server 2017+ (requires PERSISTED computed column support)

CREATE DATABASE LyteZenMotorcycles;
GO

USE LyteZenMotorcycles;
GO

-- ============================================================
-- manufacturers
-- ============================================================
CREATE TABLE manufacturers (
    manufacturer_id     INT IDENTITY(1,1) PRIMARY KEY,
    manufacturer_name   NVARCHAR(100) NOT NULL UNIQUE,
    country               NVARCHAR(100),
    founded_year          SMALLINT,
    website                NVARCHAR(255),
    created_at             DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

-- ============================================================
-- motorcycles (each row is a single, serialized physical unit)
-- ============================================================
CREATE TABLE motorcycles (
    motorcycle_id      INT IDENTITY(1,1) PRIMARY KEY,
    manufacturer_id      INT NOT NULL
        CONSTRAINT fk_motorcycles_manufacturer REFERENCES manufacturers (manufacturer_id),
    model_name            NVARCHAR(100) NOT NULL,
    model_year             SMALLINT NOT NULL,
    category                NVARCHAR(20) NOT NULL
        CONSTRAINT chk_motorcycles_category CHECK (category IN ('Cruiser', 'Sport', 'Touring', 'Standard', 'Off-Road', 'Adventure', 'Scooter')),
    engine_cc               SMALLINT,
    engine_type             NVARCHAR(50),
    transmission_type      NVARCHAR(30),
    color                    NVARCHAR(50),
    vin                      CHAR(17) NOT NULL UNIQUE,
    condition                NVARCHAR(10) NOT NULL DEFAULT 'New'
        CONSTRAINT chk_motorcycles_condition CHECK (condition IN ('New', 'Used')),
    mileage                  INT NOT NULL DEFAULT 0,
    status                   NVARCHAR(20) NOT NULL DEFAULT 'In Stock'
        CONSTRAINT chk_motorcycles_status CHECK (status IN ('In Stock', 'Sold', 'On Order', 'In Service')),
    base_price                DECIMAL(10, 2) NOT NULL,
    created_at               DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

CREATE INDEX idx_motorcycles_manufacturer ON motorcycles (manufacturer_id);
CREATE INDEX idx_motorcycles_status ON motorcycles (status);
GO

-- ============================================================
-- parts (stocked in quantity, not individually serialized)
-- ============================================================
CREATE TABLE parts (
    part_id              INT IDENTITY(1,1) PRIMARY KEY,
    manufacturer_id       INT NOT NULL
        CONSTRAINT fk_parts_manufacturer REFERENCES manufacturers (manufacturer_id),
    part_number             NVARCHAR(50) NOT NULL UNIQUE,
    part_name                NVARCHAR(150) NOT NULL,
    category                  NVARCHAR(30) NOT NULL
        CONSTRAINT chk_parts_category CHECK (category IN ('Engine', 'Brakes', 'Exhaust', 'Electrical', 'Body', 'Suspension', 'Tires', 'Drivetrain', 'Accessories')),
    description                NVARCHAR(MAX),
    unit_price                  DECIMAL(10, 2) NOT NULL,
    stock_quantity               INT NOT NULL DEFAULT 0
        CONSTRAINT chk_parts_stock_nonneg CHECK (stock_quantity >= 0),
    created_at                  DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

CREATE INDEX idx_parts_manufacturer ON parts (manufacturer_id);
CREATE INDEX idx_parts_category ON parts (category);
GO

-- ============================================================
-- prices (historical price log for motorcycles and parts)
-- ============================================================
CREATE TABLE prices (
    price_id            INT IDENTITY(1,1) PRIMARY KEY,
    motorcycle_id          INT NULL
        CONSTRAINT fk_prices_motorcycle REFERENCES motorcycles (motorcycle_id),
    part_id                 INT NULL
        CONSTRAINT fk_prices_part REFERENCES parts (part_id),
    price                     DECIMAL(10, 2) NOT NULL,
    effective_date            DATE NOT NULL,
    end_date                   DATE NULL,
    created_at                 DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    CONSTRAINT chk_prices_one_item CHECK (
        (motorcycle_id IS NOT NULL AND part_id IS NULL) OR
        (motorcycle_id IS NULL AND part_id IS NOT NULL)
    )
);
GO

CREATE INDEX idx_prices_motorcycle ON prices (motorcycle_id);
CREATE INDEX idx_prices_part ON prices (part_id);
GO

-- ============================================================
-- employees
-- ============================================================
CREATE TABLE employees (
    employee_id        INT IDENTITY(1,1) PRIMARY KEY,
    first_name            NVARCHAR(50) NOT NULL,
    last_name              NVARCHAR(50) NOT NULL,
    email                    NVARCHAR(150) NOT NULL UNIQUE,
    phone                     NVARCHAR(20),
    role                       NVARCHAR(20) NOT NULL
        CONSTRAINT chk_employees_role CHECK (role IN ('Sales', 'Manager', 'Technician')),
    hire_date                   DATE NOT NULL,
    created_at                   DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

-- ============================================================
-- customers
-- ============================================================
CREATE TABLE customers (
    customer_id        INT IDENTITY(1,1) PRIMARY KEY,
    first_name            NVARCHAR(50) NOT NULL,
    last_name              NVARCHAR(50) NOT NULL,
    email                    NVARCHAR(150) NOT NULL UNIQUE,
    phone                     NVARCHAR(20),
    address_line1              NVARCHAR(150),
    address_line2               NVARCHAR(150),
    city                          NVARCHAR(100),
    state_province                 NVARCHAR(100),
    postal_code                     NVARCHAR(20),
    country                          NVARCHAR(100),
    created_at                        DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

-- ============================================================
-- orders
-- ============================================================
CREATE TABLE orders (
    order_id            INT IDENTITY(1,1) PRIMARY KEY,
    customer_id            INT NOT NULL
        CONSTRAINT fk_orders_customer REFERENCES customers (customer_id),
    employee_id              INT NULL
        CONSTRAINT fk_orders_employee REFERENCES employees (employee_id),
    order_date                 DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    status                       NVARCHAR(20) NOT NULL DEFAULT 'Pending'
        CONSTRAINT chk_orders_status CHECK (status IN ('Pending', 'Processing', 'Completed', 'Cancelled')),
    shipping_address              NVARCHAR(255),
    notes                           NVARCHAR(MAX),
    created_at                       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_orders_employee ON orders (employee_id);
CREATE INDEX idx_orders_date ON orders (order_date);
GO

-- ============================================================
-- purchases (order line items - one row per motorcycle or part sold)
-- ============================================================
CREATE TABLE purchases (
    purchase_id         INT IDENTITY(1,1) PRIMARY KEY,
    order_id                INT NOT NULL
        CONSTRAINT fk_purchases_order REFERENCES orders (order_id),
    motorcycle_id             INT NULL
        CONSTRAINT fk_purchases_motorcycle REFERENCES motorcycles (motorcycle_id),
    part_id                     INT NULL
        CONSTRAINT fk_purchases_part REFERENCES parts (part_id),
    quantity                      INT NOT NULL DEFAULT 1
        CONSTRAINT chk_purchases_qty_positive CHECK (quantity > 0),
    unit_price                     DECIMAL(10, 2) NOT NULL,
    line_total                       AS (CAST(quantity * unit_price AS DECIMAL(12, 2))) PERSISTED,
    CONSTRAINT chk_purchases_one_item CHECK (
        (motorcycle_id IS NOT NULL AND part_id IS NULL) OR
        (motorcycle_id IS NULL AND part_id IS NOT NULL)
    ),
    CONSTRAINT chk_purchases_motorcycle_qty CHECK (
        motorcycle_id IS NULL OR quantity = 1
    )
);
GO

CREATE INDEX idx_purchases_order ON purchases (order_id);
CREATE INDEX idx_purchases_motorcycle ON purchases (motorcycle_id);
CREATE INDEX idx_purchases_part ON purchases (part_id);
GO

-- ============================================================
-- payments
-- ============================================================
CREATE TABLE payments (
    payment_id          INT IDENTITY(1,1) PRIMARY KEY,
    order_id                INT NOT NULL
        CONSTRAINT fk_payments_order REFERENCES orders (order_id),
    payment_date               DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    amount                       DECIMAL(10, 2) NOT NULL,
    payment_method                 NVARCHAR(20) NOT NULL
        CONSTRAINT chk_payments_method CHECK (payment_method IN ('Cash', 'Credit Card', 'Debit Card', 'Financing', 'Check')),
    status                           NVARCHAR(20) NOT NULL DEFAULT 'Pending'
        CONSTRAINT chk_payments_status CHECK (status IN ('Pending', 'Completed', 'Failed', 'Refunded')),
    created_at                         DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

CREATE INDEX idx_payments_order ON payments (order_id);
GO
