/*
Title: N5 DDD Santa Gifts - Reset
Author: Mr Friend
Date: 9 Dec 2026
*/


-- Undo Task 10 - Naughty Child
UPDATE Child
    SET nice = True
    WHERE childID = 172;


-- Undo Task 12 - Naughty Gift
UPDATE Gift
    SET toyID = 13
    WHERE childID = 172;


-- Undo Task 17 - My gifts
UPDATE Gift
    SET toyID = 0
    WHERE childID = 171;


-- Undo Task 21 - Off the Delivery List
UPDATE Child
    SET nice = FALSE
    WHERE childID = 171;


-- Undo Task 17 - My extra gifts
DELETE FROM Gift
    WHERE giftID = 402;


-- Undo Task 8 - Extra gift
DELETE FROM Gift
    WHERE giftID = 401;


-- Undo Task 5 - New toy
DELETE FROM Toy
    WHERE toyID = 20;
