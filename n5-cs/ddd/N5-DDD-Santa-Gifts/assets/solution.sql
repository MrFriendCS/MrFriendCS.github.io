/*
Title: N5 DDD Santa Gifts
Author: Mr Friend
Date: 9 Dec 2026
*/

-- Task 1 - All Toy table data
SELECT *
    FROM Toy;


-- Task 2 - All Child table data
SELECT *
    FROM Child;


-- Task 3 - Nice children
SELECT firstName,
       lastName
    FROM Child
    WHERE nice = TRUE
    ORDER BY firstName ASC, 
             lastName ASC;


-- Task 4 - All Gift table data
SELECT *
    FROM Gift;


-- Task 5 - New toy
INSERT INTO Toy
    VALUES(20,"PS5 - 1 TB",569.99);


-- Task 6 - Show new record
SELECT *
    FROM Toy
    WHERE toyID = 20;


-- Task 7 - Gift table data
SELECT *
    FROM Gift,
         Toy
    WHERE Gift.toyID = Toy.toyID
      AND name = "LEGO Technic Lamborghini";


-- Task 8 - Extra gift
INSERT INTO Gift
    VALUES(401,98,20);


-- Task 9 - Show new record
SELECT *
    FROM Gift
    WHERE giftID = 401;


-- Task 10 - Naughty child
UPDATE Child
    SET nice = FALSE
    WHERE childID = 172;


-- Task 11 - Show updated record
SELECT *
    FROM Child
    WHERE childID = 172;


-- Task 12 - Naughty gift
UPDATE Gift
    SET toyID = 0
    WHERE childID = 172;


-- Task 13 - Show updated records
SELECT *
    FROM Gift
    WHERE childID = 172;


-- Task 14 - Specific gift
SELECT Child.childID,
       firstName,
       lastName
    FROM Child, Gift, Toy
    WHERE Child.childID = Gift.childID
      AND Gift.toyID = Toy.toyID
      AND name = "Chad Valley Wooden Pizza"
    ORDER BY Child.childID DESC;


-- Task 15 - Same surname gifts - Surname will be different
SELECT childID, firstName
    FROM Child
    WHERE lastName = "Friend"
    ORDER BY firstName ASC;


-- Task 16 - Surname and gifts - Surname will be different
SELECT Child.childID,
       firstName,
       name,
       giftID
    FROM Child,
         Gift,
         Toy
    WHERE Child.childID = Gift.childID
      AND Gift.toyID = Toy.toyID
      AND lastName = "Friend"
    ORDER BY firstName ASC;


-- Task 17 - Change own gifts (childID will be different)
UPDATE Gift
    SET toyID = 20
    WHERE childID = 171;


-- Task 18 - Add Own Gift (childID will be different)
INSERT INTO Gift
    VALUES (402,171,20);


-- Task 19 - Show modified and new records (childID will be different)
SELECT Child.childID,
       firstName,
       lastName,
       name,
       cost,
       nice
    FROM Child,
         Gift,
         Toy
    WHERE Child.childID = Gift.childID
      AND Gift.toyID = Toy.toyID
      AND Child.childID = 171
    ORDER BY cost DESC;


-- Task 20 - Delivery List - Nice children
SELECT Child.childID,
       firstName,
       lastName,
       name,
       nice
    FROM Child,
         Gift,
         Toy
    WHERE Child.childID = Gift.childID
      AND Gift.toyID = Toy.toyID
      AND nice = TRUE
    ORDER BY lastName ASC,
             firstName ASC;


-- Task 21 - On Santa's Delivery List
UPDATE Child
    SET nice = TRUE
    WHERE childID = 171;

SELECT Child.childID,
       firstName,
       lastName,
       name,
       nice
    FROM Child,
         Gift,
         Toy
    WHERE Child.childID = Gift.childID
      AND Gift.toyID = Toy.toyID
      AND nice = TRUE
      AND Child.childID = 171;
