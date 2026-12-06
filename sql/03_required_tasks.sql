-- Tasks 3 through 7. Run this after 01_schema.sql and 02_seed_data.sql.
USE TPCH;

-- Task 3: execute each commented statement separately and capture its error.
-- A. Primary-key conflict
-- INSERT INTO Region (regionkey, name, comment) VALUES (1, 'DUPLICATE', 'Expected primary-key error');

-- B. Foreign-key conflict on insert
-- INSERT INTO Nation (nationkey, name, regionkey, comment) VALUES (99, 'INVALID_NATION', 999, 'Expected FK error');

-- C. Foreign-key conflict on delete
-- DELETE FROM Region WHERE regionkey = 2;

-- D1. Check-constraint conflict on Part
-- INSERT INTO Part (partkey, name, mfgr, brand, type, size, container, retailprice, comment)
-- VALUES (999, 'INVALID_PART', 'MFGR#X', 'BRAND#X', 'TEST', 1, 'BOX', 0.00, 'Expected CHECK error');

-- D2. Check-constraint conflict on PartSupp
-- INSERT INTO PartSupp (partkey, suppkey, availqty, supplycost, comment)
-- VALUES (100, 1002, -1, 1.00, 'Expected CHECK error');

-- Task 4: use this foreign-key definition when creating Nation to enable cascading deletes.
-- CONSTRAINT FK_Nation_Region FOREIGN KEY (regionkey)
--   REFERENCES Region (regionkey) ON DELETE CASCADE
--
-- For an existing table, replace the old constraint as follows:
-- ALTER TABLE Nation DROP FOREIGN KEY FK_Nation_Region;
-- ALTER TABLE Nation ADD CONSTRAINT FK_Nation_Region FOREIGN KEY (regionkey)
--   REFERENCES Region (regionkey) ON DELETE CASCADE;

-- Task 5: aggregation and grouping by supplier nation.
SELECT
  n.name AS nation_name,
  COUNT(DISTINCT s.suppkey) AS supplier_count,
  COUNT(DISTINCT ps.partkey) AS supplied_part_count,
  SUM(ps.availqty) AS total_available_quantity,
  ROUND(AVG(ps.supplycost), 2) AS average_supply_cost
FROM Nation AS n
JOIN Supplier AS s ON s.nationkey = n.nationkey
JOIN PartSupp AS ps ON ps.suppkey = s.suppkey
GROUP BY n.nationkey, n.name
HAVING SUM(ps.availqty) > 500
ORDER BY total_available_quantity DESC;

-- Task 6: customers whose balance exceeds the average balance in their nation.
SELECT
  c.name AS customer_name,
  n.name AS nation_name,
  c.acctbal AS customer_balance
FROM Customer AS c
JOIN Nation AS n ON n.nationkey = c.nationkey
WHERE c.acctbal > (
  SELECT AVG(c2.acctbal)
  FROM Customer AS c2
  WHERE c2.nationkey = c.nationkey
)
ORDER BY n.name, c.acctbal DESC;

-- Bonus: customers with no orders.
SELECT c.custkey, c.name, c.nationkey
FROM Customer AS c
WHERE NOT EXISTS (
  SELECT 1
  FROM Orders AS o
  WHERE o.custkey = c.custkey
);

-- Task 7.1: alert log table.
CREATE TABLE StockAlert_Log (
  alert_id INT NOT NULL AUTO_INCREMENT,
  partkey INT NOT NULL,
  suppkey INT NOT NULL,
  alert_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT PK_StockAlert_Log PRIMARY KEY (alert_id)
) ENGINE=InnoDB;

-- Task 7.2: create the low-stock trigger.
DROP TRIGGER IF EXISTS trg_partsupp_lowstock;
DELIMITER //
CREATE TRIGGER trg_partsupp_lowstock
AFTER UPDATE ON PartSupp
FOR EACH ROW
BEGIN
  IF NEW.availqty < 10 AND OLD.availqty >= 10 THEN
    INSERT INTO StockAlert_Log (partkey, suppkey)
    VALUES (NEW.partkey, NEW.suppkey);
  END IF;
END//
DELIMITER ;

-- Task 7.3: trigger tests.
UPDATE PartSupp
SET availqty = 5
WHERE partkey = 100 AND suppkey = 1000;

UPDATE PartSupp
SET availqty = 12
WHERE partkey = 100 AND suppkey = 1001;

SELECT * FROM StockAlert_Log ORDER BY alert_id;
