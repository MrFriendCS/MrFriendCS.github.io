-- Run each INSERT separately. All three should fail on the starter.
PRAGMA foreign_keys = ON;
INSERT INTO Inspection(giftID,checkDate,checkTime,result) VALUES (401,'2026-12-24','09:00','Pass');
INSERT INTO Inspection(giftID,checkDate,checkTime,result) VALUES (1,NULL,'09:00','Pass');
INSERT INTO Inspection(giftID,checkDate,checkTime,result) VALUES (1,'2026-12-24','09:00','Hold');
