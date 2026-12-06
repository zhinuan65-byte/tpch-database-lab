USE TPCH;

-- Week 2
INSERT INTO Region (regionkey, name, comment)
VALUES (9, 'LAB_REGION', 'Weekly exploration');

INSERT INTO Nation (nationkey, name, regionkey, comment)
VALUES (90, 'LAB_NATION', 9, 'Weekly exploration');

INSERT INTO Customer (custkey, name, address, nationkey, phone, acctbal, mktsegment, comment)
VALUES (2090, 'LAB_CUSTOMER', 'Lab address', 90, '18600000900', 6000.00, 'BUILDING', 'Weekly exploration');

INSERT INTO Orders (orderkey, custkey, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, comment)
VALUES (3090, 2090, 'O', 500.00, '2026-12-01', '3-MEDIUM', 'Clerk#090', 0, 'Weekly exploration');

INSERT INTO Lineitem (
  orderkey, partkey, suppkey, linenumber, quantity, extendedprice, discount, tax,
  returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, comment
) VALUES (
  3090, 100, 1000, 1, 10.00, 50.00, 0.00, 0.08,
  'N', 'O', '2026-12-02', '2026-12-01', '2026-12-04', 'NONE', 'MAIL', 'Weekly exploration'
);

-- Week 3
SELECT n.name AS nation_name, COUNT(s.suppkey) AS supplier_count
FROM Nation AS n
LEFT JOIN Supplier AS s ON s.nationkey = n.nationkey
GROUP BY n.nationkey, n.name
ORDER BY supplier_count DESC, nation_name;

-- Week 4
SELECT c.name AS customer_name, COUNT(o.orderkey) AS order_count
FROM Customer AS c
JOIN Orders AS o ON o.custkey = c.custkey
GROUP BY c.custkey, c.name
HAVING COUNT(o.orderkey) > 1;

-- Week 5
UPDATE PartSupp AS ps
JOIN Supplier AS s ON s.suppkey = ps.suppkey
SET ps.availqty = ps.availqty - 50
WHERE s.name = 'HUAWEI' AND ps.availqty >= 50;

SELECT ps.partkey, ps.suppkey, ps.availqty
FROM PartSupp AS ps
JOIN Supplier AS s ON s.suppkey = ps.suppkey
WHERE s.name = 'HUAWEI';

-- Week 7 (run as root)
CREATE ROLE IF NOT EXISTS 'auditor';
GRANT SELECT ON TPCH.* TO 'auditor';
CREATE USER IF NOT EXISTS 'audit_user'@'localhost' IDENTIFIED BY 'ChangeMe_2026!';
GRANT 'auditor' TO 'audit_user'@'localhost';
SET DEFAULT ROLE 'auditor' TO 'audit_user'@'localhost';
SHOW GRANTS FOR 'audit_user'@'localhost';

-- Week 8
CREATE DATABASE IF NOT EXISTS TPCH_Test CHARACTER SET utf8mb4;
USE TPCH_Test;

CREATE TABLE IF NOT EXISTS Supplier_Test (
  suppkey INT NOT NULL,
  name CHAR(25) NOT NULL,
  address VARCHAR(40) NOT NULL,
  nationkey INT NOT NULL,
  phone CHAR(15) NOT NULL,
  acctbal DECIMAL(10, 2) NOT NULL,
  comment VARCHAR(101),
  CONSTRAINT PK_Supplier_Test PRIMARY KEY (suppkey)
) ENGINE=InnoDB;

INSERT INTO Supplier_Test (suppkey, name, address, nationkey, phone, acctbal, comment)
VALUES (11, 'TEST_ONE', 'Address one', 101, '12345678', 0.00, 'First row');

-- Run separately to capture the duplicate primary-key error.
-- INSERT INTO Supplier_Test (suppkey, name, address, nationkey, phone, acctbal, comment)
-- VALUES (11, 'TEST_TWO', 'Address two', 102, '23456789', 0.00, 'Duplicate key');

USE TPCH;
