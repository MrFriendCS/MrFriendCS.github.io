-- Task 5. Run once on a fresh three-table copy of Santa.db.
PRAGMA foreign_keys = ON;

CREATE TABLE Inspection (
    checkID INTEGER PRIMARY KEY AUTOINCREMENT,
    giftID INTEGER NOT NULL,
    checkDate DATE NOT NULL,
    checkTime TIME NOT NULL,
    result VARCHAR(4) NOT NULL CHECK (result IN ('Pass','Fail')),
    FOREIGN KEY (giftID) REFERENCES Gift(giftID)
);
