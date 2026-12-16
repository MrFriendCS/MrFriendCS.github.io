-- Santa Gifts | Advanced Higher | SQLite
-- Start with a fresh copy of Santa.db. Run in order, in one connection.
-- Tasks 1–4 and 21 are in Teacher.md. Task 5 is in schema.sql.
PRAGMA foreign_keys = ON;

-- Task 6
SELECT COUNT(*) AS Children FROM Child;
SELECT COUNT(*) AS Toys FROM Toy;
SELECT COUNT(*) AS Gifts FROM Gift;
SELECT COUNT(*) AS Inspections FROM Inspection;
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
    WHERE nice = 1 AND NOT EXISTS
        (SELECT 1
            FROM Gift
            WHERE Gift.childID = Child.childID)
    ORDER BY childID;

-- Task 9
SELECT toyID,
       name
    FROM Toy
    WHERE toyID NOT IN
        (SELECT toyID
            FROM Gift
            WHERE giftID BETWEEN 1 AND 10)
    ORDER BY toyID;

-- Task 10
SELECT c.childID,
       c.firstName,
       c.lastName,
       COUNT(*) AS giftCount,
       ROUND(SUM(t.cost),2) AS totalCost
    FROM Child c JOIN Gift g ON c.childID = g.childID
                 JOIN Toy t ON g.toyID = t.toyID
    WHERE c.nice = 1
    GROUP BY c.childID,
             c.firstName,
             c.lastName
    HAVING COUNT(*) >= 5
       AND SUM(t.cost) >= 150
    ORDER BY totalCost DESC,
             c.childID ASC;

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
SELECT g.giftID, t.name, t.cost
FROM Gift g JOIN Toy t ON g.toyID = t.toyID
WHERE t.cost > (SELECT AVG(t2.cost) FROM Gift g2
                JOIN Toy t2 ON g2.toyID = t2.toyID)
ORDER BY t.cost DESC, g.giftID;

-- Task 13. See server.sql for the ANY version.
SELECT t.toyID, t.name, t.cost
FROM Toy t
WHERE EXISTS (SELECT 1 FROM Toy l
              WHERE l.name LIKE 'LEGO%' AND t.cost > l.cost)
ORDER BY t.toyID;

-- Task 14
SELECT giftID FROM Gift g
WHERE NOT EXISTS (SELECT 1 FROM Inspection i WHERE i.giftID = g.giftID)
ORDER BY giftID;

-- Task 15. Find the last check BEFORE filtering on its outcome.
CREATE TEMP VIEW LatestCheck AS
SELECT i.giftID, i.checkID, i.checkDate, i.checkTime, i.result
FROM Inspection i
WHERE i.checkID = (SELECT MAX(j.checkID) FROM Inspection j
                   WHERE j.giftID = i.giftID);

SELECT giftID, checkID, result FROM LatestCheck
WHERE result = 'Fail' ORDER BY giftID;

-- Task 16
UPDATE Inspection SET result = 'Pass'
WHERE giftID = 11 AND checkDate = '2026-12-23' AND result = 'Fail';
SELECT * FROM Inspection WHERE giftID = 11;

-- Task 17
DELETE FROM Inspection
WHERE giftID = 19 AND checkDate = '2026-12-24' AND checkTime = '08:30';
SELECT * FROM Inspection WHERE giftID = 19;

-- Task 18
INSERT INTO Inspection (giftID, checkDate, checkTime, result)
VALUES (5,'2026-12-24','08:40','Pass'),
       (15,'2026-12-24','08:50','Pass');

SELECT giftID, checkID, checkTime, result FROM LatestCheck
WHERE checkDate = '2026-12-24' AND checkTime BETWEEN '08:00' AND '08:50'
ORDER BY checkTime;

-- Task 19
SELECT c.childID, c.firstName, c.lastName
FROM Child c
WHERE c.nice = 1 AND EXISTS
    (SELECT 1 FROM Gift g JOIN Inspection i ON g.giftID = i.giftID
     WHERE g.childID = c.childID AND i.result = 'Fail')
ORDER BY c.childID;

-- Task 20
CREATE TEMP VIEW Sleigh AS
SELECT g.giftID, c.childID, c.firstName, c.lastName, t.name, t.cost
FROM Child c JOIN Gift g ON c.childID = g.childID
             JOIN Toy t ON g.toyID = t.toyID
             JOIN LatestCheck l ON g.giftID = l.giftID
WHERE c.nice = 1 AND g.toyID <> 0 AND l.result = 'Pass';

SELECT giftID, childID, firstName, lastName, name, cost
FROM Sleigh ORDER BY lastName, firstName, childID, giftID;

SELECT COUNT(*) AS parcels, ROUND(SUM(cost),2) AS pounds,
       ROUND(SUM(cost)*12.92,0) AS kroner FROM Sleigh;

SELECT g.giftID FROM Gift g JOIN Child c ON g.childID = c.childID
WHERE c.nice = 1 AND NOT EXISTS
    (SELECT 1 FROM Sleigh s WHERE s.giftID = g.giftID)
ORDER BY g.giftID;
