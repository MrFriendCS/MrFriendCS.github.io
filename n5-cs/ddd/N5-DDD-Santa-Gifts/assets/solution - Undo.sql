/*
Title: N5 DDD Santa Gifts - Revert
Author: Mr Friend
Date: 9 Dec 2026
*/


-- Undo Task 3 - Extra Gift
DELETE FROM Gift
    WHERE giftID = 401;

-- Undo Task 4 - Naughty Child
UPDATE Child
    SET nice = True
    WHERE childID = 172;

-- Undo Task 5 - Naughty Gift
UPDATE Gift
    SET item = "Gabby's Dollhouse Cat Friendship Cruise Ship Playset"
    WHERE childID = 172;

-- Undo Task 8 - My gifts
DELETE FROM Gift
    WHERE childID = 19;

-- Undo Task 11 - Off the Delivery List
UPDATE Child
    SET nice = FALSE
    WHERE childID = 19;
