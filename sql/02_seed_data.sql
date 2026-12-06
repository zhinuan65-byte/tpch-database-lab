USE TPCH;

INSERT INTO Region (regionkey, name, comment) VALUES
(0, 'AFRICA', 'Africa region'),
(1, 'AMERICA', 'America region'),
(2, 'ASIA', 'Asia region'),
(3, 'EUROPE', 'Europe region'),
(4, 'MIDDLE EAST', 'Middle East region');

INSERT INTO Nation (nationkey, name, regionkey, comment) VALUES
(1, 'ALGERIA', 0, 'Located in Africa'),
(2, 'BRAZIL', 1, 'Located in America'),
(3, 'CHINA', 2, 'Located in Asia'),
(4, 'JAPAN', 2, 'Located in Asia'),
(5, 'GERMANY', 3, 'Located in Europe');

INSERT INTO Part (partkey, name, mfgr, brand, type, size, container, retailprice, comment) VALUES
(1, 'Screw A', 'MFGR#1', 'BRAND#11', 'SMALL', 1, 'SM BOX', 0.50, 'Standard screw'),
(2, 'Chip B', 'MFGR#2', 'BRAND#22', 'MEDIUM', 5, 'MD PKG', 150.00, 'High performance chip'),
(3, 'Case C', 'MFGR#1', 'BRAND#11', 'LARGE', 50, 'LG CASE', 80.00, 'Plastic case'),
(4, 'Drive Cabin D', 'MFGR#3', 'BRAND#33', 'LARGE', 200, 'LG CRATE', 50000.00, 'Simulation device');

INSERT INTO Supplier (suppkey, name, address, nationkey, phone, acctbal, comment) VALUES
(101, 'Jincang Group', 'Beijing', 3, '138-0011-0011', 50000.00, 'Database supplier'),
(102, 'Huawei', 'Shenzhen', 3, '139-0012-0012', 80000.00, 'Equipment supplier'),
(103, 'SONY', 'Tokyo', 4, '135-0013-0013', 65000.00, 'Electronics supplier'),
(104, 'Haidai', 'Dalian', 3, '133-7777-8888', 95000.00, 'Ship equipment supplier');

INSERT INTO PartSupp (partkey, suppkey, availqty, supplycost, comment) VALUES
(1, 101, 50, 0.20, 'Screw supply'),
(1, 103, 5000, 0.25, 'Screw supply'),
(2, 101, 15, 180.50, 'Chip supply'),
(3, 102, 2000, 60.00, 'Case supply'),
(4, 104, 10, 42000.00, 'Drive cabin supply');

INSERT INTO Customer (custkey, name, address, nationkey, phone, acctbal, mktsegment, comment) VALUES
(201, 'Sujuku', 'Shanghai', 3, '186-1111-2222', 12000.00, 'BUILDING', 'Customer A'),
(202, 'Zhang San', 'Guangzhou', 3, '186-3333-4444', 8500.00, 'AUTOMOBILE', 'Customer B'),
(203, 'John Smith', 'New York', 2, '188-5555-6666', 25000.00, 'HOUSEHOLD', 'Customer C'),
(204, 'Li Si', 'Beijing', 3, '138-5555-6666', 22000.00, 'FURNITURE', 'Customer D'),
(205, 'Anna Muller', 'Berlin', 5, '189-7777-8888', 18000.00, 'BUILDING', 'Customer E');

INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment) VALUES
(1001, 201, 'F', 1680.50, CURDATE() - INTERVAL 3 DAY, '1-URGENT', 'Clerk#0001', 0, 'Order 1'),
(1002, 202, 'O', 800.00, CURDATE() - INTERVAL 10 DAY, '3-MEDIUM', 'Clerk#0002', 1, 'Order 2'),
(1003, 201, 'F', 500.00, CURDATE() - INTERVAL 20 DAY, '5-LOW', 'Clerk#0001', 1, 'Order 3'),
(1004, 204, 'O', 52000.00, CURDATE() - INTERVAL 2 DAY, '2-HIGH', 'Clerk#0003', 0, 'Order 4');

INSERT INTO Lineitem (orderkey, partkey, suppkey, linenumber, quantity, extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, comment) VALUES
(1001, 2, 101, 1, 10, 1500.00, 0.05, 0.08, 'N', 'F', CURDATE(), CURDATE(), CURDATE(), 'TAKE BACK RETURN', 'AIR', 'Line 1'),
(1001, 1, 101, 2, 500, 250.00, 0.05, 0.08, 'N', 'F', CURDATE(), CURDATE(), CURDATE(), 'TAKE BACK RETURN', 'AIR', 'Line 2'),
(1002, 3, 102, 1, 10, 800.00, 0.00, 0.08, 'A', 'F', CURDATE(), CURDATE(), CURDATE(), 'DELIVER IN PERSON', 'TRUCK', 'Line 3'),
(1003, 1, 103, 1, 1000, 250.00, 0.00, 0.00, 'R', 'F', CURDATE(), CURDATE(), CURDATE(), 'NONE', 'MAIL', 'Line 4'),
(1004, 4, 104, 1, 1, 50000.00, 0.00, 0.13, 'N', 'O', CURDATE(), CURDATE(), CURDATE(), 'DELIVER IN PERSON', 'SHIP', 'Line 5');

