/*
Title: H DDD Santa Gifts
Author: Mr Friend
Date: 15 Dec 2026
*/

-- Task 1 - Number of children
SELECT COUNT(*) AS Children
    FROM Child;


-- Task 2 - Number of Gifts
SELECT COUNT(*) AS Gifts
    FROM Gift;


-- Task 3 - Mac or Mc
SELECT firstName,
       lastName
    FROM Child
    WHERE lastName LIKE "Mac%" 
       OR lastName LIKE "Mc%"
    ORDER BY firstName ASC;


-- Task 4 - Lego gifts
SELECT name
    FROM Toy
    WHERE name LIKE "%LEGO%";


-- Task 5 - Cost of all goods
SELECT SUM(cost) AS [Cost (£)]
    FROM Gift,
         Toy
    WHERE Gift.toyID = Toy.toyID;


-- Task 6 - Cost in Kroner
SELECT ROUND(SUM(cost) * 12.92, 0) AS [Cost (NOK)]
    FROM Toy;


-- Task 7 - Check estimated cost
SELECT ROUND(AVG(cost), 2) As Average
    FROM Toy;


-- Task 8 - Surnames with count
SELECT lastName,
       COUNT(*) AS Children
    FROM Child
    GROUP BY lastName;


-- Task 9 - Naughty / Nice with count
SELECT nice AS [Naughty / Nice],
       COUNT(*) AS [Number of Children]
    FROM Child
    GROUP BY nice;


-- Task 10 - Suranems and naughty / nice with count
SELECT lastName AS Surname,
       nice AS [Naughty / Nice],
       COUNT(*) AS [Number of Children]
    FROM Child
    GROUP BY lastName, nice;


-- Task 11 - 5% decrease in gift Cost
UPDATE Toy
    SET cost = ROUND((cost * 0.95),2);


-- Task 12 - Evidence of 5% decrease
SELECT *
    FROM Toy;


-- Task 13 - 5% decrease in gift Cost
UPDATE Toy
    SET cost = ROUND((cost * 0.95),2)
    WHERE toyID = 0;


-- Task 14 - Most gifts

CREATE TEMP VIEW NiceKids AS
    SELECT Child.childID AS childID,
           COUNT(*) AS giftCount
    FROM Child,
         Gift
    WHERE Child.childID = Gift.childID
      AND nice = TRUE
    GROUP BY Child.childID;

CREATE TEMP VIEW MaxGift AS
SELECT MAX(giftCount) AS maxGift
    FROM NiceKids;

SELECT childID, firstName AS Forename,
       lastName AS Surname,
       maxGift AS [No of Gifts]
    FROM Child, NiceKids, MaxGift
    WHERE Child.childID = NiceKids.childID
      AND NiceKids.giftCount = maxGift
    ORDER BY firstName ASC, 
             lastName ASC;


-- Task 15 - Everyone gets a gift?

CREATE TEMP VIEW Present (childID) AS
    SELECT childID
    FROM Gift
    GROUP BY childID;

SELECT COUNT(*) AS Recipients
    FROM Present;


-- Task 16 - Naughty children!
UPDATE Child
    SET nice = FALSE
    WHERE lastName = "MacNeil";


-- Task 17 - Coal for naughty children
UPDATE Gift
    SET item = "Lump of coal",
        cost = 0.50
    WHERE childID IN 
        (SELECT childID
             FROM Child
             WHERE lastName = "MacNeil");


-- Task 18 - Show changes
SELECT *
    FROM Child,
         Gift
    WHERE Child.childID = Gift.childID
      AND lastName = "MacNeil"
    ORDER BY firstName ASC, 
             childID ASC;

-- Task 19 - Most coal

CREATE TEMP VIEW CoalKids (childID, coalCount) AS
    SELECT Child.childID,
           COUNT(*)
    FROM Child,
         Gift
    WHERE Child.childID = Gift.childID
      AND item LIKE "%coal%"
    GROUP BY Child.childID;

CREATE TEMP VIEW MaxCoal AS
    SELECT MAX(coalCount) AS maxCoal
    FROM CoalKids;

SELECT firstName,
       lastName,
       maxCoal AS Lumps
    FROM Child,
         CoalKids,
         MaxCoal
    WHERE Child.childID = CoalKids.childID
      AND CoalKids.coalCount = maxCoal
    ORDER BY firstName ASC, 
             lastName ASC;


-- Task 20 - Swap for most expensive for cheaper gifts

CREATE TEMP VIEW Cost AS
    SELECT MAX(cost) AS maxCost
    FROM Toy;

UPDATE Toy
    SET name = "Squishmallows Squish-a-Longs - 14 Pack", 
        cost = 18.00
    WHERE cost IN
        (SELECT maxCost
             FROM Cost);


-- Task 21 - Show changes
SELECT *
    FROM Toy
    WHERE name = "Squishmallows Squish-a-Longs - 14 Pack";
