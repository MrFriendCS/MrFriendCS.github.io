-- Santa Gifts | Advanced Higher | SQLite
-- Start with a fresh copy of Santa.db. Run in order, in one connection.
-- Tasks 1–4 and 21 are in Teacher.md. Task 5 is in schema.sql.
PRAGMA foreign_keys = ON;

-- Task 6
SELECT COUNT(*) AS Children
    FROM Child;

SELECT COUNT(*) AS Toys
    FROM Toy;

SELECT COUNT(*) AS Gifts
    FROM Gift;

SELECT COUNT(*) AS Inspections
    FROM Inspection;

PRAGMA foreign_key_check;


-- Task 7
SELECT toyID,
       name,
       cost
    FROM Toy
    WHERE cost BETWEEN 15.20 AND 30
      AND toyID NOT IN (4, 9)
    ORDER BY cost DESC,
             toyID ASC;


-- Task 8
SELECT childID,
       firstName,
       lastName
    FROM Child
    WHERE nice = 1
      AND NOT EXISTS
          (SELECT 1
               FROM Gift
               WHERE Gift.childID = Child.childID)
    ORDER BY childID ASC;


-- Task 9
SELECT toyID,
       name
    FROM Toy
    WHERE toyID NOT IN
          (SELECT toyID
               FROM Gift
               WHERE giftID BETWEEN 1 AND 10)
    ORDER BY toyID ASC;


-- Task 10
SELECT Child.childID,
       firstName,
       lastName,
       COUNT(*) AS giftCount,
       ROUND(SUM(cost), 2) AS totalCost
    FROM Child,
         Gift,
         Toy
    WHERE Child.childID = Gift.childID
      AND Gift.toyID = Toy.toyID
      AND nice = 1
    GROUP BY Child.childID,
             firstName,
             lastName
    HAVING COUNT(*) >= 5
       AND SUM(cost) >= 150
    ORDER BY totalCost DESC,
             Child.childID ASC;


-- Task 11
SELECT toyID,
       name,
       cost
    FROM Toy
    WHERE cost =
          (SELECT MAX(cost)
               FROM Toy)
    ORDER BY toyID ASC;


-- Task 12
SELECT giftID,
       name,
       cost
    FROM Gift,
         Toy
    WHERE Gift.toyID = Toy.toyID
      AND cost >
          (SELECT AVG(cost)
               FROM Gift,
                    Toy
               WHERE Gift.toyID = Toy.toyID)
    ORDER BY cost DESC,
             giftID ASC;


-- Task 13. See server.sql for the ANY version.
CREATE TEMP VIEW LegoPrices AS
    SELECT cost
        FROM Toy
        WHERE name LIKE 'LEGO%';

SELECT toyID,
       name,
       cost
    FROM Toy
    WHERE EXISTS
          (SELECT 1
               FROM LegoPrices
               WHERE Toy.cost > LegoPrices.cost)
    ORDER BY toyID ASC;


-- Task 14
SELECT giftID
    FROM Gift
    WHERE NOT EXISTS
          (SELECT 1
               FROM Inspection
               WHERE Inspection.giftID = Gift.giftID)
    ORDER BY giftID ASC;


-- Task 15. Find the highest check ID for each gift before filtering.
CREATE TEMP VIEW LatestCheck AS
    SELECT giftID,
           checkID,
           checkDate,
           checkTime,
           result
        FROM Inspection
        WHERE checkID IN
              (SELECT MAX(checkID)
                   FROM Inspection
                   GROUP BY giftID);

SELECT giftID,
       checkID,
       result
    FROM LatestCheck
    WHERE result = 'Fail'
    ORDER BY giftID ASC;


-- Task 16
UPDATE Inspection
    SET result = 'Pass'
    WHERE giftID = 11
      AND checkDate = '2026-12-23'
      AND result = 'Fail';

SELECT checkID,
       giftID,
       checkDate,
       checkTime,
       result
    FROM Inspection
    WHERE giftID = 11;


-- Task 17
DELETE FROM Inspection
    WHERE giftID = 19
      AND checkDate = '2026-12-24'
      AND checkTime = '08:30';

SELECT checkID,
       giftID,
       checkDate,
       checkTime,
       result
    FROM Inspection
    WHERE giftID = 19;


-- Task 18
INSERT INTO Inspection (giftID, checkDate, checkTime, result)
    VALUES (5, '2026-12-24', '08:40', 'Pass'),
           (15, '2026-12-24', '08:50', 'Pass');

SELECT giftID,
       checkID,
       checkTime,
       result
    FROM LatestCheck
    WHERE checkDate = '2026-12-24'
      AND checkTime BETWEEN '08:00' AND '08:50'
    ORDER BY checkTime ASC;


-- Task 19
SELECT childID,
       firstName,
       lastName
    FROM Child
    WHERE nice = 1
      AND EXISTS
          (SELECT 1
               FROM Gift,
                    Inspection
               WHERE Gift.giftID = Inspection.giftID
                 AND Gift.childID = Child.childID
                 AND result = 'Fail')
    ORDER BY childID ASC;


-- Task 20
CREATE TEMP VIEW Sleigh AS
    SELECT Gift.giftID,
           Child.childID,
           firstName,
           lastName,
           name,
           cost
        FROM Child,
             Gift,
             Toy,
             LatestCheck
        WHERE Child.childID = Gift.childID
          AND Gift.toyID = Toy.toyID
          AND Gift.giftID = LatestCheck.giftID
          AND nice = 1
          AND Gift.toyID <> 0
          AND result = 'Pass';

SELECT giftID,
       childID,
       firstName,
       lastName,
       name,
       cost
    FROM Sleigh
    ORDER BY lastName ASC,
             firstName ASC,
             childID ASC,
             giftID ASC;

SELECT COUNT(*) AS parcels,
       ROUND(SUM(cost), 2) AS pounds,
       ROUND(SUM(cost) * 12.92, 0) AS kroner
    FROM Sleigh;

SELECT Gift.giftID
    FROM Gift,
         Child
    WHERE Gift.childID = Child.childID
      AND nice = 1
      AND NOT EXISTS
          (SELECT 1
               FROM Sleigh
               WHERE Sleigh.giftID = Gift.giftID)
    ORDER BY Gift.giftID ASC;


-- Task 22 - Repeated inspections
SELECT giftID,
       COUNT(*) AS inspections
    FROM Inspection
    GROUP BY giftID
    HAVING COUNT(*) > 1
    ORDER BY inspections DESC,
             giftID ASC;


-- Task 23 - Busy inspection times
SELECT checkTime,
       COUNT(*) AS checksPassed
    FROM Inspection
    WHERE checkDate = '2026-12-23'
      AND result = 'Pass'
      AND checkTime BETWEEN '16:00' AND '16:05'
    GROUP BY checkTime
    HAVING COUNT(*) = 4
    ORDER BY checkTime ASC;


-- Task 24 - High-value loads
SELECT name,
       COUNT(*) AS parcels,
       ROUND(SUM(cost), 2) AS totalCost
    FROM Sleigh
    GROUP BY name
    HAVING COUNT(*) >= 20
       AND SUM(cost) >= 600
    ORDER BY totalCost DESC,
             name ASC;


-- Task 25 - Above-average presents
SELECT childID,
       firstName,
       lastName,
       COUNT(*) AS parcels,
       ROUND(AVG(cost), 2) AS meanCost
    FROM Sleigh
    GROUP BY childID,
             firstName,
             lastName
    HAVING COUNT(*) >= 3
       AND AVG(cost) >
           (SELECT AVG(cost)
                FROM Sleigh)
    ORDER BY meanCost DESC,
             childID ASC;
