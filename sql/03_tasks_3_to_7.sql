USE TPCH;

-- 任务 3：每条语句单独执行并保留报错结果
INSERT INTO Region (regionkey, name, comment) VALUES (0, 'DUPLICATE', 'Primary key test');
INSERT INTO Nation (nationkey, name, regionkey, comment) VALUES (99, 'INVALID', 99, 'Foreign key insert test');
DELETE FROM Region WHERE regionkey = 2;
INSERT INTO Part (partkey, name, mfgr, brand, type, size, container, retailprice, comment)
VALUES (99, 'Invalid Part', 'MFGR#9', 'BRAND#99', 'TEST', 1, 'BOX', 0.00, 'Check test');
INSERT INTO PartSupp (partkey, suppkey, availqty, supplycost, comment)
VALUES (1, 101, -1, 0.10, 'Check test');

-- 任务 4
ALTER TABLE Nation DROP FOREIGN KEY FK_Nation_Region;
ALTER TABLE Nation ADD CONSTRAINT FK_Nation_Region
    FOREIGN KEY (regionkey) REFERENCES Region(regionkey) ON DELETE CASCADE;
INSERT INTO Region (regionkey, name, comment) VALUES (90, 'CASCADE TEST', 'Delete cascade test');
INSERT INTO Nation (nationkey, name, regionkey, comment) VALUES (90, 'CASCADE NATION', 90, 'Delete cascade test');
DELETE FROM Region WHERE regionkey = 90;
SELECT * FROM Nation WHERE nationkey = 90;

-- 任务 5
SELECT n.name AS nation_name,
       COUNT(DISTINCT s.suppkey) AS supplier_count,
       COUNT(DISTINCT ps.partkey) AS supplied_part_count,
       SUM(ps.availqty) AS total_availqty,
       ROUND(AVG(ps.supplycost), 2) AS avg_supplycost
FROM Nation n
JOIN Supplier s ON s.nationkey = n.nationkey
JOIN PartSupp ps ON ps.suppkey = s.suppkey
GROUP BY n.nationkey, n.name
HAVING SUM(ps.availqty) > 500;

-- 任务 6
SELECT c.name AS customer_name, n.name AS nation_name, c.acctbal
FROM Customer c
JOIN Nation n ON n.nationkey = c.nationkey
WHERE c.acctbal > (
    SELECT AVG(c2.acctbal)
    FROM Customer c2
    WHERE c2.nationkey = c.nationkey
);

SELECT c.custkey, c.name, c.acctbal
FROM Customer c
WHERE NOT EXISTS (
    SELECT 1 FROM Orders o WHERE o.custkey = c.custkey
);

-- 任务 7
DROP TRIGGER IF EXISTS trg_partsupp_lowstock;
DROP TABLE IF EXISTS StockAlert_Log;
CREATE TABLE StockAlert_Log (
    alert_id INT NOT NULL AUTO_INCREMENT,
    partkey INT NOT NULL,
    suppkey INT NOT NULL,
    alert_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_StockAlert_Log PRIMARY KEY (alert_id)
) ENGINE=InnoDB;

DELIMITER $$
CREATE TRIGGER trg_partsupp_lowstock
AFTER UPDATE ON PartSupp
FOR EACH ROW
BEGIN
    IF NEW.availqty < 10 AND OLD.availqty >= 10 THEN
        INSERT INTO StockAlert_Log (partkey, suppkey)
        VALUES (NEW.partkey, NEW.suppkey);
    END IF;
END$$
DELIMITER ;

UPDATE PartSupp SET availqty = 50 WHERE partkey = 1 AND suppkey = 101;
UPDATE PartSupp SET availqty = 5 WHERE partkey = 1 AND suppkey = 101;
UPDATE PartSupp SET availqty = 15 WHERE partkey = 2 AND suppkey = 101;
UPDATE PartSupp SET availqty = 12 WHERE partkey = 2 AND suppkey = 101;
SELECT * FROM StockAlert_Log;

