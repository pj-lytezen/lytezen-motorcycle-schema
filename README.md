# lytezen-motorcycle-schema

Test database schema for **LyteZen Motorcycles**, a fictitious motorcycle dealership. Scripts are provided for four database engines, each in its own folder with identical structure and sample data.

```
postgres/    PostgreSQL 13+
sqlserver/   SQL Server 2017+ (T-SQL)
mysql/       MySQL 8.0.16+
sqlite/      SQLite 3.31.0+
```

Each folder contains:

- `01_schema.sql` - DDL: database/tables, constraints, indexes
- `02_seed_data.sql` - sample data (10 manufacturers, 25 motorcycles, 25 parts, 8 employees, 23 customers, 21 orders with line items and payments)

## Usage

This is a practice/test database - use it for exercising SQL against a small but realistic relational schema (joins across serialized vs. quantity-tracked inventory, historical price tracking, order/payment reconciliation, etc.).

Some example queries to try once loaded (portable across all four engines with only minor syntax tweaks):

```sql
-- Motorcycles currently in stock, newest model year first
SELECT model_name, model_year, category, base_price
FROM motorcycles
WHERE status = 'In Stock'
ORDER BY model_year DESC;

-- Revenue by manufacturer (completed orders only)
SELECT mf.manufacturer_name, SUM(pu.line_total) AS revenue
FROM purchases pu
JOIN orders o        ON o.order_id = pu.order_id
LEFT JOIN motorcycles mc ON mc.motorcycle_id = pu.motorcycle_id
LEFT JOIN parts p        ON p.part_id = pu.part_id
JOIN manufacturers mf ON mf.manufacturer_id = COALESCE(mc.manufacturer_id, p.manufacturer_id)
WHERE o.status = 'Completed'
GROUP BY mf.manufacturer_name
ORDER BY revenue DESC;

-- A customer's full order history
SELECT o.order_id, o.order_date, o.status, SUM(pu.line_total) AS order_total
FROM orders o
JOIN purchases pu ON pu.order_id = o.order_id
JOIN customers c   ON c.customer_id = o.customer_id
WHERE c.email = 'michael.turner@example.com'
GROUP BY o.order_id, o.order_date, o.status
ORDER BY o.order_date;

-- Parts running low on stock
SELECT part_number, part_name, stock_quantity
FROM parts
WHERE stock_quantity < 20
ORDER BY stock_quantity;

-- Full price history for a given item
SELECT price, effective_date, end_date
FROM prices
WHERE part_id = 2
ORDER BY effective_date;
```

## How to Load

Prerequisites: a running instance of the target engine and its CLI client (`psql`, `sqlcmd`, `mysql`, or `sqlite3`) on your PATH. Each engine's scripts are self-contained - `01_schema.sql` creates the database and all tables/constraints/indexes, `02_seed_data.sql` populates them. Always run schema before seed data.

**PostgreSQL**
```
psql -U <user> -f postgres/01_schema.sql
psql -U <user> -d lytezen_motorcycles -f postgres/02_seed_data.sql
```

**SQL Server**
```
sqlcmd -S <server> -i sqlserver\01_schema.sql
sqlcmd -S <server> -i sqlserver\02_seed_data.sql
```

**MySQL**
```
mysql -u <user> -p < mysql/01_schema.sql
mysql -u <user> -p < mysql/02_seed_data.sql
```

**SQLite**
```
sqlite3 lytezen_motorcycles.db < sqlite/01_schema.sql
sqlite3 lytezen_motorcycles.db < sqlite/02_seed_data.sql
```

**Verify the load** - row counts should match the table below (adjust the connection command per engine):
```sql
SELECT 'manufacturers', COUNT(*) FROM manufacturers UNION ALL
SELECT 'motorcycles',   COUNT(*) FROM motorcycles   UNION ALL
SELECT 'parts',         COUNT(*) FROM parts         UNION ALL
SELECT 'prices',        COUNT(*) FROM prices        UNION ALL
SELECT 'employees',     COUNT(*) FROM employees     UNION ALL
SELECT 'customers',     COUNT(*) FROM customers     UNION ALL
SELECT 'orders',        COUNT(*) FROM orders        UNION ALL
SELECT 'purchases',     COUNT(*) FROM purchases     UNION ALL
SELECT 'payments',      COUNT(*) FROM payments;
```

Expected: 10 manufacturers, 25 motorcycles, 25 parts, 8 prices, 8 employees, 23 customers, 21 orders, 36 purchases, 21 payments.

## Schema overview

| Table | Purpose |
|---|---|
| `manufacturers` | Motorcycle/part brands (Honda, Yamaha, Ducati, Harley-Davidson, Kawasaki, ...) |
| `motorcycles` | Sellable inventory. One row per physical unit, tracked by unique VIN (new or used, in-stock/sold/on-order/in-service) |
| `parts` | Sellable inventory. Stocked by quantity, not individually serialized |
| `prices` | Historical price changes for motorcycles and parts (current price lives on the item itself) |
| `employees` | Sales/management/technician staff |
| `customers` | Buyers |
| `orders` | One per customer transaction; references the customer and the employee who handled it |
| `purchases` | Order line items - each row is either one motorcycle or a quantity of one part |
| `payments` | Payment transactions against an order |

`purchases` links an order to either a `motorcycle` or a `part` (never both, enforced by a check constraint) since the two are priced and sold differently - motorcycles as single serialized units, parts by quantity.
