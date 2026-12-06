-- Task 2: linked test data for all eight tables.
USE TPCH;

INSERT INTO Region (regionkey, name, comment) VALUES
  (1, 'AMERICA', 'North and South America'),
  (2, 'ASIA', 'Asian region'),
  (3, 'EUROPE', 'European region');

INSERT INTO Nation (nationkey, name, regionkey, comment) VALUES
  (10, 'CHINA', 2, 'Asian country'),
  (11, 'JAPAN', 2, 'Asian country'),
  (12, 'GERMANY', 3, 'European country'),
  (13, 'BRAZIL', 1, 'American country');

INSERT INTO Part (partkey, name, mfgr, brand, type, size, container, retailprice, comment) VALUES
  (100, 'SCREW A', 'MFGR#1', 'BRAND#1', 'SMALL', 1, 'BOX', 5.00, 'Steel screw'),
  (101, 'CHIP B', 'MFGR#2', 'BRAND#2', 'MEDIUM', 5, 'PACK', 150.00, 'Control chip'),
  (102, 'CASE C', 'MFGR#1', 'BRAND#1', 'LARGE', 30, 'CRATE', 80.00, 'Plastic case');

INSERT INTO Supplier (suppkey, name, address, nationkey, phone, acctbal, comment) VALUES
  (1000, 'HUAWEI', 'Shenzhen, China', 10, '13800000001', 80000.00, 'Technology supplier'),
  (1001, 'KINGBASE', 'Beijing, China', 10, '13800000002', 50000.00, 'Database supplier'),
  (1002, 'SONY', 'Tokyo, Japan', 11, '13800000003', 65000.00, 'Electronics supplier'),
  (1003, 'BOSCH', 'Berlin, Germany', 12, '13800000004', 70000.00, 'Industrial supplier');

INSERT INTO PartSupp (partkey, suppkey, availqty, supplycost, comment) VALUES
  (100, 1000, 50, 2.00, 'HUAWEI screw supply'),
  (100, 1001, 60, 2.20, 'KINGBASE screw supply'),
  (101, 1000, 200, 120.00, 'HUAWEI chip supply'),
  (101, 1002, 8, 130.00, 'SONY low stock chip supply'),
  (102, 1001, 1000, 55.00, 'KINGBASE case supply'),
  (102, 1003, 300, 65.00, 'BOSCH case supply');

INSERT INTO Customer (custkey, name, address, nationkey, phone, acctbal, mktsegment, comment) VALUES
  (2000, 'ALICE', 'Guangzhou, China', 10, '18600000001', 10000.00, 'BUILDING', 'Regular customer'),
  (2001, 'BOB', 'Shanghai, China', 10, '18600000002', 5000.00, 'AUTOMOBILE', 'Regular customer'),
  (2002, 'CLARA', 'Beijing, China', 10, '18600000003', 18000.00, 'HOUSEHOLD', 'High balance customer'),
  (2003, 'DAVID', 'Tokyo, Japan', 11, '18600000004', 9000.00, 'FURNITURE', 'Japanese customer');

INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment) VALUES
  (3000, 2000, 'F', 520.00, '2026-11-01', '1-URGENT', 'Clerk#001', 0, 'Alice first order'),
  (3001, 2000, 'O', 900.00, '2026-11-05', '3-MEDIUM', 'Clerk#001', 0, 'Alice second order'),
  (3002, 2001, 'F', 1500.00, '2026-11-08', '2-HIGH', 'Clerk#002', 1, 'Bob order'),
  (3003, 2003, 'F', 300.00, '2026-11-10', '5-LOW', 'Clerk#003', 1, 'David order');

INSERT INTO Lineitem (
  orderkey, partkey, suppkey, linenumber, quantity, extendedprice, discount, tax,
  returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, comment
) VALUES
  (3000, 100, 1000, 1, 100.00, 500.00, 0.00, 0.08, 'N', 'F', '2026-11-02', '2026-11-01', '2026-11-04', 'DELIVER IN PERSON', 'TRUCK', 'Alice screws'),
  (3001, 101, 1000, 1, 5.00, 750.00, 0.00, 0.08, 'N', 'O', '2026-11-06', '2026-11-05', '2026-11-08', 'DELIVER IN PERSON', 'AIR', 'Alice chips'),
  (3002, 102, 1001, 1, 10.00, 800.00, 0.05, 0.08, 'A', 'F', '2026-11-09', '2026-11-08', '2026-11-12', 'TAKE BACK RETURN', 'MAIL', 'Bob cases'),
  (3003, 100, 1001, 1, 50.00, 250.00, 0.00, 0.00, 'R', 'F', '2026-11-11', '2026-11-10', '2026-11-14', 'NONE', 'MAIL', 'David screws');

-- Evidence query for Task 2.
SELECT * FROM PartSupp ORDER BY partkey, suppkey;
