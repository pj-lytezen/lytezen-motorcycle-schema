-- LyteZen Motorcycles - Sample Seed Data
-- Engine: SQLite 3.31.0+
-- Run 01_schema.sql first, e.g.:
--   sqlite3 lytezen_motorcycles.db < 02_seed_data.sql
PRAGMA foreign_keys = ON;

-- ============================================================
-- manufacturers
-- ============================================================
INSERT INTO manufacturers (manufacturer_name, country, founded_year, website) VALUES
('Honda', 'Japan', 1948, 'https://www.honda.com'),
('Yamaha', 'Japan', 1955, 'https://www.yamaha-motor.com'),
('Ducati', 'Italy', 1926, 'https://www.ducati.com'),
('Harley-Davidson', 'United States', 1903, 'https://www.harley-davidson.com'),
('Kawasaki', 'Japan', 1896, 'https://www.kawasaki.com'),
('Suzuki', 'Japan', 1909, 'https://www.suzukicycles.com'),
('BMW Motorrad', 'Germany', 1923, 'https://www.bmw-motorrad.com'),
('Triumph', 'United Kingdom', 1902, 'https://www.triumphmotorcycles.com'),
('KTM', 'Austria', 1934, 'https://www.ktm.com'),
('Indian Motorcycle', 'United States', 1901, 'https://www.indianmotorcycle.com');

-- ============================================================
-- motorcycles
-- ============================================================
INSERT INTO motorcycles (manufacturer_id, model_name, model_year, category, engine_cc, engine_type, transmission_type, color, vin, condition, mileage, status, base_price) VALUES
(1, 'CBR600RR',    2024, 'Sport',     599,  'Inline-4',    '6-Speed Manual', 'Red',                 '1HGCM82633A004352', 'New',  0,    'In Stock', 12499.00),
(1, 'Gold Wing',   2023, 'Touring',   1833, 'Flat-6',      '6-Speed DCT',    'Pearl White',         '1HGCM82633A004353', 'New',  0,    'In Stock', 27500.00),
(2, 'MT-07',       2024, 'Standard',  689,  'Parallel Twin','6-Speed Manual','Team Yamaha Blue',    'JYARN23E8PA004354', 'New',  0,    'In Stock', 8199.00),
(2, 'Tenere 700',  2023, 'Adventure', 689,  'Parallel Twin','6-Speed Manual','Ceramic Ice',         'JYARN23E8PA004355', 'New',  15,   'In Stock', 10999.00),
(3, 'Panigale V4', 2024, 'Sport',     1103, 'V4',          '6-Speed DQS',    'Ducati Red',          'ZDMH750AAPB004356', 'New',  0,    'In Stock', 24995.00),
(3, 'Monster',     2022, 'Standard',  937,  'V-Twin',      '6-Speed Manual', 'Dark Stealth',        'ZDMH750AAPB004357', 'Used', 3200, 'Sold',     10999.00),
(4, 'Street Glide',2023, 'Touring',   1868, 'V-Twin',      '6-Speed Manual', 'Vivid Black',         '1HD1KB4187Y004358', 'New',  0,    'In Stock', 22999.00),
(4, 'Sportster S', 2024, 'Cruiser',   1252, 'V-Twin',      '6-Speed Manual', 'Billiard Gray',       '1HD1KB4187Y004359', 'New',  0,    'Sold',     16999.00),
(5, 'Ninja ZX-6R', 2024, 'Sport',     636,  'Inline-4',    '6-Speed Manual', 'Lime Green',          'JKAZXFR15PA004360', 'New',  0,    'In Stock', 11399.00),
(5, 'KLR650',      2023, 'Off-Road',  652,  'Single',      '5-Speed Manual', 'Cypher Camo Gray',    'JKAZXFR15PA004361', 'Used', 4500, 'In Stock', 6699.00),
(6, 'GSX-R750',               2024, 'Sport',     750,  'Inline-4',     '6-Speed Manual', 'Metallic Triton Blue',    'JS1GT79A5R2100011', 'New',  0,    'In Stock', 13149.00),
(6, 'V-Strom 800DE',          2023, 'Adventure', 776,  'Parallel Twin','6-Speed Manual', 'Champion Yellow',         'JS1GT79A5R2100012', 'New',  220,  'In Stock', 12149.00),
(7, 'R 1250 GS',              2024, 'Adventure', 1254, 'Boxer Twin',   '6-Speed Manual', 'Ice Grey',                'WB10A1309RZ100013', 'New',  0,    'In Stock', 18895.00),
(7, 'S 1000 RR',              2023, 'Sport',     999,  'Inline-4',     '6-Speed Manual', 'Racing Red',              'WB10A1309RZ100014', 'New',  850,  'Sold',     17895.00),
(8, 'Street Triple 765 RS',   2024, 'Standard',  765,  'Inline-3',     '6-Speed Manual', 'Silver Ice',              'SMTP11JA5RT100015', 'New',  0,    'In Stock', 12595.00),
(8, 'Bonneville T120',        2022, 'Standard',  1200, 'Parallel Twin','6-Speed Manual', 'Jet Black',               'SMTP11JA5RT100016', 'Used', 5400, 'In Stock', 11200.00),
(9, '390 Duke',                2024, 'Standard',  373,  'Single',      '6-Speed Manual', 'KTM Orange',              'VBKJMK40XRM100017', 'New',  0,    'In Stock', 5999.00),
(9, '1290 Super Adventure S',  2023, 'Adventure', 1301, 'V-Twin',      '6-Speed Manual', 'Factory Orange',          'VBKJMK40XRM100018', 'New',  1100, 'Sold',     19999.00),
(10, 'Scout',                   2024, 'Cruiser',   1133, 'V-Twin',      '6-Speed Manual', 'Thunder Black',           '5VPSC36N8R3100019', 'New',  0,    'In Stock', 12999.00),
(10, 'Chieftain',                2023, 'Touring',   1890, 'V-Twin',      '6-Speed Manual', 'Deepwater Metallic',      '5VPSC36N8R3100020', 'New',  0,    'In Stock', 24999.00),
(1, 'Africa Twin',                2024, 'Adventure', 1084, 'Parallel Twin','6-Speed Manual', 'Pearl White',           '1HGCM82633A004362', 'New',  0,    'In Stock', 15199.00),
(2, 'YZF-R7',                      2023, 'Sport',     689,  'Parallel Twin','6-Speed Manual', 'Team Yamaha Blue',      'JYARN23E8PA004363', 'Used', 2100, 'Sold',     8999.00),
(3, 'Multistrada V4',               2024, 'Adventure', 1158, 'V4',           '6-Speed DQS',    'Aviator Grey',          'ZDMH750AAPB004364', 'New',  0,    'In Stock', 24695.00),
(4, 'Fat Boy',                       2023, 'Cruiser',   1868, 'V-Twin',       '6-Speed Manual', 'Vivid Black',           '1HD1KB4187Y004365', 'New',  0,    'In Stock', 21999.00),
(5, 'Vulcan S',                       2022, 'Cruiser',   649,  'Parallel Twin','6-Speed Manual', 'Metallic Matte Graphene','JKAZXFR15PA004366', 'Used', 6800, 'In Stock', 6299.00);

-- ============================================================
-- parts
-- ============================================================
INSERT INTO parts (manufacturer_id, part_number, part_name, category, description, unit_price, stock_quantity) VALUES
(1, 'HON-BRK-001', 'Front Brake Pad Set',   'Brakes',      'OEM front brake pads for Honda sport models', 45.99,  120),
(1, 'HON-EXH-014', 'Slip-On Exhaust',        'Exhaust',     'Carbon fiber slip-on exhaust',                599.99, 15),
(2, 'YAM-ELE-022', 'Battery 12V',            'Electrical',  'Sealed AGM replacement battery',              89.99,  60),
(2, 'YAM-SUS-009', 'Rear Shock Absorber',    'Suspension',  'Adjustable rear shock',                       349.99, 25),
(3, 'DUC-BOD-031', 'Tail Fairing',           'Body',        'Painted OEM tail fairing',                    289.00, 10),
(3, 'DUC-DRV-005', 'Drive Chain 525',        'Drivetrain',  'X-ring drive chain, 120 links',                129.99, 40),
(4, 'HD-TIR-002',  'Rear Tire 180/65B16',    'Tires',       'OEM touring rear tire',                        219.99, 30),
(4, 'HD-ACC-018',  'Saddlebag Set',          'Accessories', 'Hard-shell leather saddlebags',                799.00, 8),
(5, 'KAW-ENG-041', 'Air Filter',             'Engine',      'High-flow replacement air filter',             34.99,  150),
(5, 'KAW-BRK-012', 'Rear Brake Rotor',       'Brakes',      'OEM rear brake rotor',                          119.99, 20),
(6, 'SUZ-ENG-051', 'Oil Filter',              'Engine',      'OEM oil filter',                                12.99,  300),
(6, 'SUZ-BRK-019', 'Front Brake Rotor',       'Brakes',      'OEM front brake rotor',                        149.99, 18),
(7, 'BMW-SUS-007', 'Front Fork Seal Kit',     'Suspension',  'Fork seal and wiper kit',                        59.99, 45),
(7, 'BMW-ELE-033', 'LED Headlight Assembly',  'Electrical',  'Adaptive LED headlight unit',                  899.00, 6),
(8, 'TRI-EXH-021', 'Twin Exhaust System',     'Exhaust',     'Stainless steel twin exhaust',                 749.99, 10),
(8, 'TRI-BOD-014', 'Tank Pad Set',            'Body',        'Carbon-look tank protection pad',               39.99, 80),
(9, 'KTM-DRV-008', 'Chain and Sprocket Kit',  'Drivetrain',  'Complete chain and sprocket kit',              189.99, 35),
(9, 'KTM-TIR-003', 'Front Tire 110/70R17',    'Tires',       'OEM front sport tire',                         159.99, 40),
(10, 'IND-ACC-006', 'Windshield',              'Accessories', 'Quick-release touring windshield',            349.00, 12),
(10, 'IND-ENG-012', 'Spark Plug Set',          'Engine',      'Iridium spark plug set',                       44.99, 100),
(1, 'HON-TIR-027', 'Rear Tire 180/55ZR17',    'Tires',       'OEM sport rear tire',                          189.99, 50),
(2, 'YAM-BOD-018', 'Windscreen',              'Body',        'Smoked sport windscreen',                       79.99, 25),
(3, 'DUC-ELE-009', 'Battery 12V Lithium',     'Electrical',  'Lightweight lithium-ion battery',              249.99, 20),
(4, 'HD-DRV-011',  'Primary Belt',            'Drivetrain',  'OEM primary drive belt',                       179.99, 15),
(5, 'KAW-SUS-016', 'Rear Shock Linkage Kit',  'Suspension',  'Rear suspension linkage bearing kit',           89.99, 22);

-- ============================================================
-- prices (historical changes; current price lives on motorcycles/parts)
-- ============================================================
INSERT INTO prices (motorcycle_id, part_id, price, effective_date, end_date) VALUES
(8, NULL, 15999.00, '2023-01-01', '2023-12-31'),
(8, NULL, 16999.00, '2024-01-01', NULL),
(NULL, 2, 549.99, '2023-06-01', '2024-01-14'),
(NULL, 2, 599.99, '2024-01-15', NULL),
(14, NULL, 18495.00, '2023-06-01', '2024-05-31'),
(14, NULL, 17895.00, '2024-06-01', NULL),
(NULL, 15, 699.99, '2023-09-01', '2024-03-14'),
(NULL, 15, 749.99, '2024-03-15', NULL);

-- ============================================================
-- employees
-- ============================================================
INSERT INTO employees (first_name, last_name, email, phone, role, hire_date) VALUES
('Sarah', 'Mitchell', 'sarah.mitchell@lytezenmotorcycles.com', '555-0101', 'Manager',   '2018-03-12'),
('David', 'Chen',     'david.chen@lytezenmotorcycles.com',     '555-0102', 'Sales',     '2020-06-01'),
('Maria', 'Gonzalez',  'maria.gonzalez@lytezenmotorcycles.com', '555-0103', 'Sales',     '2021-09-15'),
('James', 'O''Brien',  'james.obrien@lytezenmotorcycles.com',   '555-0104', 'Technician','2019-11-04'),
('Liam', 'Foster',    'liam.foster@lytezenmotorcycles.com',    '555-0105', 'Sales',     '2022-02-14'),
('Nina', 'Patel',     'nina.patel@lytezenmotorcycles.com',     '555-0106', 'Sales',     '2022-08-01'),
('Robert', 'Alvarez', 'robert.alvarez@lytezenmotorcycles.com', '555-0107', 'Technician','2020-01-20'),
('Chloe', 'Bennett',  'chloe.bennett@lytezenmotorcycles.com',  '555-0108', 'Manager',   '2017-05-09');

-- ============================================================
-- customers
-- ============================================================
INSERT INTO customers (first_name, last_name, email, phone, address_line1, address_line2, city, state_province, postal_code, country) VALUES
('Michael', 'Turner',    'michael.turner@example.com',    '555-1001', '482 Birchwood Ln',   NULL,     'Denver',    'CO', '80202', 'USA'),
('Emily',   'Ross',      'emily.ross@example.com',        '555-1002', '19 Harbor View Dr',  'Apt 3B', 'Seattle',   'WA', '98101', 'USA'),
('Carlos',  'Ibanez',    'carlos.ibanez@example.com',     '555-1003', '763 Sunset Blvd',    NULL,     'Austin',    'TX', '78701', 'USA'),
('Priya',   'Nair',      'priya.nair@example.com',        '555-1004', '12 Maple Grove Ct',  NULL,     'Columbus',  'OH', '43215', 'USA'),
('Jordan',  'Fields',    'jordan.fields@example.com',     '555-1005', '305 Riverside Ave',  NULL,     'Portland',  'OR', '97201', 'USA'),
('Anna',    'Kowalski',  'anna.kowalski@example.com',     '555-1006', '88 Lakeshore Rd',    NULL,     'Chicago',   'IL', '60601', 'USA'),
('Tomas',   'Reyes',     'tomas.reyes@example.com',       '555-1007', '44 Desert Palm Way', NULL,     'Phoenix',   'AZ', '85001', 'USA'),
('Grace',   'Whitfield', 'grace.whitfield@example.com',   '555-1008', '27 Elm St',          NULL,     'Boston',    'MA', '02108', 'USA'),
('Daniel',   'Kim',       'daniel.kim@example.com',        '555-1009', '501 Cedar Ave',       NULL,     'San Diego',      'CA', '92101', 'USA'),
('Olivia',   'Martinez',  'olivia.martinez@example.com',   '555-1010', '76 Willow St',        NULL,     'Miami',          'FL', '33101', 'USA'),
('Ethan',    'Brooks',    'ethan.brooks@example.com',      '555-1011', '233 Aspen Rd',        'Unit 5', 'Salt Lake City', 'UT', '84101', 'USA'),
('Sophia',   'Nguyen',    'sophia.nguyen@example.com',     '555-1012', '18 Magnolia Dr',      NULL,     'Nashville',      'TN', '37201', 'USA'),
('Mason',    'Clark',     'mason.clark@example.com',       '555-1013', '902 Prairie Ln',      NULL,     'Kansas City',    'MO', '64105', 'USA'),
('Ava',      'Robinson',  'ava.robinson@example.com',      '555-1014', '65 Highland Ave',     NULL,     'Minneapolis',    'MN', '55401', 'USA'),
('Noah',     'Diaz',      'noah.diaz@example.com',         '555-1015', '340 Sunrise Blvd',    NULL,     'Sacramento',     'CA', '95814', 'USA'),
('Isabella', 'Hughes',    'isabella.hughes@example.com',   '555-1016', '27 Copper Ridge Dr',  NULL,     'Albuquerque',    'NM', '87101', 'USA'),
('Lucas',    'Bailey',    'lucas.bailey@example.com',      '555-1017', '154 Timber Trail',    NULL,     'Boise',          'ID', '83701', 'USA'),
('Mia',      'Foster',    'mia.foster@example.com',        '555-1018', '88 Ocean View Ter',   'Apt 2',  'Tampa',          'FL', '33601', 'USA'),
('Benjamin', 'Ward',      'benjamin.ward@example.com',     '555-1019', '410 Stonebridge Way', NULL,     'Raleigh',        'NC', '27601', 'USA'),
('Charlotte','Coleman',   'charlotte.coleman@example.com', '555-1020', '72 Ridgeview Ct',     NULL,     'Omaha',          'NE', '68101', 'USA'),
('Elijah',   'Sanders',   'elijah.sanders@example.com',    '555-1021', '19 Meadowbrook Ln',   NULL,     'Louisville',     'KY', '40201', 'USA'),
('Amelia',   'Price',     'amelia.price@example.com',      '555-1022', '306 Foxglove St',     NULL,     'Richmond',       'VA', '23219', 'USA'),
('Henry',    'Torres',    'henry.torres@example.com',      '555-1023', '58 Birchcrest Ave',   NULL,     'Tucson',         'AZ', '85701', 'USA');

-- ============================================================
-- orders
-- ============================================================
INSERT INTO orders (customer_id, employee_id, order_date, status, shipping_address, notes) VALUES
(1, 2, '2024-02-10', 'Completed',  '482 Birchwood Ln, Denver, CO 80202',            NULL),
(3, 3, '2024-03-05', 'Completed',  '763 Sunset Blvd, Austin, TX 78701',             NULL),
(5, 2, '2024-04-18', 'Completed',  '305 Riverside Ave, Portland, OR 97201',         'Walk-in parts/service order'),
(2, 3, '2024-05-22', 'Processing', '19 Harbor View Dr Apt 3B, Seattle, WA 98101',   NULL),
(6, 2, '2024-06-30', 'Pending',    '88 Lakeshore Rd, Chicago, IL 60601',            'Awaiting backorder shock absorber'),
(8, 3, '2024-07-14', 'Completed',  '27 Elm St, Boston, MA 02108',                   NULL),
(9,  5, '2024-08-02', 'Completed',  '501 Cedar Ave, San Diego, CA 92101',                 NULL),
(10, 6, '2024-08-15', 'Completed',  '76 Willow St, Miami, FL 33101',                      NULL),
(11, 7, '2024-08-20', 'Completed',  '233 Aspen Rd Unit 5, Salt Lake City, UT 84101',      NULL),
(12, 5, '2024-09-05', 'Processing', '18 Magnolia Dr, Nashville, TN 37201',                NULL),
(13, 6, '2024-09-18', 'Completed',  '902 Prairie Ln, Kansas City, MO 64105',              NULL),
(14, 8, '2024-09-30', 'Pending',    '65 Highland Ave, Minneapolis, MN 55401',             NULL),
(15, 5, '2024-10-10', 'Completed',  '340 Sunrise Blvd, Sacramento, CA 95814',             NULL),
(16, 7, '2024-10-22', 'Completed',  '27 Copper Ridge Dr, Albuquerque, NM 87101',          NULL),
(17, 6, '2024-11-01', 'Cancelled',  '154 Timber Trail, Boise, ID 83701',                  'Customer opted for a different model'),
(18, 5, '2024-11-14', 'Completed',  '88 Ocean View Ter Apt 2, Tampa, FL 33601',           NULL),
(19, 8, '2024-11-27', 'Processing', '410 Stonebridge Way, Raleigh, NC 27601',             NULL),
(20, 7, '2024-12-05', 'Completed',  '72 Ridgeview Ct, Omaha, NE 68101',                   NULL),
(21, 6, '2024-12-19', 'Pending',    '19 Meadowbrook Ln, Louisville, KY 40201',            'Awaiting financing approval'),
(22, 5, '2025-01-08', 'Completed',  '306 Foxglove St, Richmond, VA 23219',                NULL),
(23, 8, '2025-01-20', 'Completed',  '58 Birchcrest Ave, Tucson, AZ 85701',                NULL);

-- ============================================================
-- purchases (order line items)
-- ============================================================
INSERT INTO purchases (order_id, motorcycle_id, part_id, quantity, unit_price) VALUES
(1, 8,    NULL, 1, 16999.00),
(1, NULL, 9,    2, 34.99),
(2, 6,    NULL, 1, 10999.00),
(2, NULL, 6,    1, 129.99),
(3, NULL, 1,    2, 45.99),
(3, NULL, 3,    1, 89.99),
(4, NULL, 8,    1, 799.00),
(5, NULL, 4,    1, 349.99),
(5, NULL, 10,   1, 119.99),
(6, NULL, 2,    1, 599.99),
(6, NULL, 5,    1, 289.00),
(7,  14,   NULL, 1, 17895.00),
(7,  NULL, 21,   1, 189.99),
(8,  NULL, 15,   1, 749.99),
(8,  NULL, 16,   2, 39.99),
(9,  18,   NULL, 1, 19999.00),
(9,  NULL, 17,   1, 189.99),
(10, NULL, 13,   1, 59.99),
(11, 22,   NULL, 1, 8999.00),
(11, NULL, 22,   1, 79.99),
(12, NULL, 19,   1, 349.00),
(13, NULL, 11,   3, 12.99),
(13, NULL, 20,   1, 44.99),
(14, NULL, 12,   1, 149.99),
(14, NULL, 24,   1, 179.99),
(15, NULL, 18,   1, 159.99),
(16, NULL, 23,   1, 249.99),
(16, NULL, 25,   1, 89.99),
(17, NULL, 14,   1, 899.00),
(18, NULL, 9,    3, 34.99),
(18, NULL, 1,    2, 45.99),
(19, NULL, 4,    1, 349.99),
(20, NULL, 7,    1, 219.99),
(20, NULL, 2,    1, 599.99),
(21, NULL, 10,   1, 119.99),
(21, NULL, 6,    1, 129.99);

-- ============================================================
-- payments
-- ============================================================
INSERT INTO payments (order_id, payment_date, amount, payment_method, status) VALUES
(1, '2024-02-10', 17068.98, 'Credit Card', 'Completed'),
(2, '2024-03-05', 11128.99, 'Financing',   'Completed'),
(3, '2024-04-18', 181.97,   'Debit Card',  'Completed'),
(4, '2024-05-22', 799.00,   'Credit Card', 'Pending'),
(5, '2024-06-30', 469.98,   'Cash',        'Pending'),
(6, '2024-07-14', 888.99,   'Credit Card', 'Completed'),
(7,  '2024-08-02', 18084.99, 'Credit Card', 'Completed'),
(8,  '2024-08-15', 829.97,   'Debit Card',  'Completed'),
(9,  '2024-08-20', 20188.99, 'Financing',   'Completed'),
(10, '2024-09-05', 59.99,    'Credit Card', 'Pending'),
(11, '2024-09-18', 9078.99,  'Cash',        'Completed'),
(12, '2024-09-30', 349.00,   'Credit Card', 'Pending'),
(13, '2024-10-10', 83.96,    'Debit Card',  'Completed'),
(14, '2024-10-22', 329.98,   'Credit Card', 'Completed'),
(15, '2024-11-01', 159.99,   'Credit Card', 'Refunded'),
(16, '2024-11-14', 339.98,   'Debit Card',  'Completed'),
(17, '2024-11-27', 899.00,   'Financing',   'Pending'),
(18, '2024-12-05', 196.95,   'Cash',        'Completed'),
(19, '2024-12-19', 349.99,   'Credit Card', 'Pending'),
(20, '2025-01-08', 819.98,   'Credit Card', 'Completed'),
(21, '2025-01-20', 249.98,   'Debit Card',  'Completed');
