-- Task 5 on the four-table master. Run on a working copy.
PRAGMA foreign_keys = ON;

CREATE TABLE PracticeInspection (
    checkID INTEGER PRIMARY KEY AUTOINCREMENT,
    giftID INTEGER NOT NULL,
    checkDate DATE NOT NULL,
    checkTime TIME NOT NULL,
    result VARCHAR(4) NOT NULL CHECK (result IN ('Pass','Fail')),
    FOREIGN KEY (giftID) REFERENCES Gift(giftID)
);
DROP TABLE PracticeInspection;
