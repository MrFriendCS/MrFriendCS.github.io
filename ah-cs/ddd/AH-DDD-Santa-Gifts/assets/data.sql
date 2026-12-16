-- Task 6. Run ONCE with an empty Inspection table.
-- Four inspection benches worked in parallel on 23 December.
PRAGMA foreign_keys = ON;
BEGIN;
INSERT INTO Inspection (giftID, checkDate, checkTime, result)
SELECT giftID, '2026-12-23', strftime('%H:%M','16:00','+' || ((giftID-1)/4) || ' minutes'),
       CASE WHEN giftID IN (1, 11, 16) THEN 'Fail' ELSE 'Pass' END
FROM Gift
WHERE giftID NOT IN (15,20)
ORDER BY giftID;

INSERT INTO Inspection (giftID, checkDate, checkTime, result) VALUES
(1,'2026-12-24','08:00','Pass'),
(5,'2026-12-24','08:10','Fail'),
(16,'2026-12-24','08:20','Pass'),
(19,'2026-12-24','08:30','Fail');
COMMIT;
