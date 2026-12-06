USE TPCH;

-- 第二周：插入相互关联的数据
START TRANSACTION;
INSERT INTO Region (regionkey, name, comment) VALUES (80, 'WEEK2 REGION', 'Week 2 exploration');
INSERT INTO Nation (nationkey, name, regionkey, comment) VALUES (80, 'WEEK2 NATION', 80, 'Week 2 exploration');
SELECT n.nationkey, n.name, r.name AS region_name
FROM Nation n JOIN Region r ON r.regionkey = n.regionkey
WHERE n.nationkey = 80;
ROLLBACK;

-- 第三周：分组统计
SELECT n.name AS nation_name, COUNT(s.suppkey) AS supplier_count
FROM Nation n
LEFT JOIN Supplier s ON s.nationkey = n.nationkey
GROUP BY n.nationkey, n.name
ORDER BY supplier_count DESC, nation_name;

-- 第四周：未下订单的顾客
SELECT c.custkey, c.name, c.acctbal
FROM Customer c
WHERE NOT EXISTS (
    SELECT 1 FROM Orders o WHERE o.custkey = c.custkey
);

-- 第五周：视图查询
DROP VIEW IF EXISTS V_Asia_Customer;
CREATE VIEW V_Asia_Customer AS
SELECT c.custkey, c.name, c.acctbal, n.name AS nation_name
FROM Customer c
JOIN Nation n ON n.nationkey = c.nationkey
JOIN Region r ON r.regionkey = n.regionkey
WHERE r.name = 'ASIA';
SELECT * FROM V_Asia_Customer;

-- 第七周：审计角色
DROP USER IF EXISTS 'audit_user'@'localhost';
DROP ROLE IF EXISTS 'auditor';
CREATE ROLE 'auditor';
GRANT SELECT ON TPCH.* TO 'auditor';
CREATE USER 'audit_user'@'localhost' IDENTIFIED BY 'Audit_2026!';
GRANT 'auditor' TO 'audit_user'@'localhost';
SET DEFAULT ROLE 'auditor' TO 'audit_user'@'localhost';
SHOW GRANTS FOR 'audit_user'@'localhost';

-- 第八周：实体完整性
DROP DATABASE IF EXISTS TPCH_IntegrityTest;
CREATE DATABASE TPCH_IntegrityTest CHARACTER SET utf8mb4;
USE TPCH_IntegrityTest;
CREATE TABLE Supplier (
    suppkey INT NOT NULL,
    name CHAR(25) NOT NULL,
    address VARCHAR(40),
    nationkey INT,
    phone CHAR(15),
    acctbal DECIMAL(12,2),
    comment VARCHAR(101),
    CONSTRAINT PK_Supplier PRIMARY KEY (suppkey)
);
INSERT INTO Supplier VALUES (11, 'Test Supplier A', 'Address A', 101, '12345678', 0.00, 'First row');
INSERT INTO Supplier VALUES (11, 'Test Supplier B', 'Address B', 102, '23456789', 0.00, 'Duplicate key test');
USE TPCH;

