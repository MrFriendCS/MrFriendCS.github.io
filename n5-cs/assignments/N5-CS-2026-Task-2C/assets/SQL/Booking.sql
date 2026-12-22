CREATE TABLE Booking (
    bookingID INT NOT NULL,
    bookingDate DATE NOT NULL,
    children INT NOT NULL 
        CHECK(children >= 1),
    adults INT NOT NULL 
        CHECK(adults >= 1),
    sessionType VARCHAR(14) NOT NULL 
        CHECK (sessionType IN ("45 min", "90 min", "birthday party")),
    area VARCHAR(10) NOT NULL 
        CHECK (area IN ("adventure", "toddler", "soft")),
    customerID VARCHAR(10) NOT NULL,
    PRIMARY KEY (bookingID),
    FOREIGN KEY (customerID) 
        REFERENCES Customer (customerID)
);


INSERT INTO Booking VALUES(1,"2026-01-03",10,2,"birthday party","toddler","CUST003");
INSERT INTO Booking VALUES(2,"2026-01-08",2,1,"45 min","toddler","CUST007");
INSERT INTO Booking VALUES(3,"2026-01-14",2,1,"45 min","toddler","CUST011");
INSERT INTO Booking VALUES(4,"2026-01-20",3,2,"45 min","toddler","CUST015");
INSERT INTO Booking VALUES(5,"2026-01-25",2,1,"45 min","toddler","CUST019");
INSERT INTO Booking VALUES(6,"2026-01-30",20,2,"90 min","toddler","CUST004");
INSERT INTO Booking VALUES(7,"2026-02-02",3,1,"90 min","toddler","CUST007");
INSERT INTO Booking VALUES(8,"2026-02-08",12,4,"birthday party","toddler","CUST012");
INSERT INTO Booking VALUES(9,"2026-02-12",17,2,"birthday party","toddler","CUST015");
INSERT INTO Booking VALUES(10,"2026-02-18",20,2,"90 min","toddler","CUST019");
INSERT INTO Booking VALUES(11,"2026-02-23",10,2,"birthday party","toddler","CUST004");
INSERT INTO Booking VALUES(12,"2026-02-27",2,1,"45 min","toddler","CUST008");
INSERT INTO Booking VALUES(13,"2026-01-16",10,3,"birthday party","soft","CUST013");
INSERT INTO Booking VALUES(14,"2026-01-18",2,2,"90 min","adventure","CUST014");
INSERT INTO Booking VALUES(15,"2026-01-20",3,2,"45 min","toddler","CUST015");
INSERT INTO Booking VALUES(16,"2026-01-21",2,1,"90 min","adventure","CUST016");
INSERT INTO Booking VALUES(17,"2026-01-22",1,1,"90 min","soft","CUST017");
INSERT INTO Booking VALUES(18,"2026-01-23",25,3,"birthday party","adventure","CUST018");
INSERT INTO Booking VALUES(19,"2026-01-25",2,1,"45 min","toddler","CUST019");
INSERT INTO Booking VALUES(20,"2026-01-26",3,2,"90 min","adventure","CUST020");
INSERT INTO Booking VALUES(21,"2026-01-27",1,1,"45 min","soft","CUST001");
INSERT INTO Booking VALUES(22,"2026-01-28",31,1,"birthday party","adventure","CUST002");
INSERT INTO Booking VALUES(23,"2026-01-29",2,1,"90 min","adventure","CUST003");
INSERT INTO Booking VALUES(24,"2026-01-30",3,2,"90 min","toddler","CUST004");
INSERT INTO Booking VALUES(25,"2026-01-31",2,1,"45 min","adventure","CUST005");
INSERT INTO Booking VALUES(26,"2026-02-01",23,2,"90 min","soft","CUST006");
INSERT INTO Booking VALUES(27,"2026-02-02",3,1,"90 min","toddler","CUST007");
INSERT INTO Booking VALUES(28,"2026-02-03",10,2,"birthday party","adventure","CUST008");
INSERT INTO Booking VALUES(29,"2026-02-05",5,3,"90 min","adventure","CUST009");
INSERT INTO Booking VALUES(30,"2026-02-06",2,1,"90 min","soft","CUST010");
INSERT INTO Booking VALUES(31,"2026-02-07",3,2,"45 min","adventure","CUST011");
INSERT INTO Booking VALUES(32,"2026-02-08",12,4,"birthday party","toddler","CUST012");
INSERT INTO Booking VALUES(33,"2026-02-10",2,1,"90 min","soft","CUST013");
INSERT INTO Booking VALUES(34,"2026-02-11",3,1,"90 min","adventure","CUST014");
INSERT INTO Booking VALUES(35,"2026-02-12",10,2,"birthday party","toddler","CUST015");
INSERT INTO Booking VALUES(36,"2026-02-13",1,1,"45 min","adventure","CUST016");
INSERT INTO Booking VALUES(37,"2026-02-15",3,1,"90 min","soft","CUST017");
INSERT INTO Booking VALUES(38,"2026-02-16",2,1,"45 min","adventure","CUST018");
INSERT INTO Booking VALUES(39,"2026-02-18",4,2,"90 min","toddler","CUST019");
INSERT INTO Booking VALUES(40,"2026-02-19",19,3,"birthday party","soft","CUST020");
INSERT INTO Booking VALUES(41,"2026-02-20",2,1,"45 min","adventure","CUST001");
INSERT INTO Booking VALUES(42,"2026-02-21",1,1,"90 min","adventure","CUST002");
INSERT INTO Booking VALUES(43,"2026-02-22",3,1,"90 min","soft","CUST003");
INSERT INTO Booking VALUES(44,"2026-02-23",20,2,"birthday party","toddler","CUST004");
INSERT INTO Booking VALUES(45,"2026-02-24",5,3,"90 min","adventure","CUST005");
INSERT INTO Booking VALUES(46,"2026-02-25",4,2,"90 min","adventure","CUST006");
INSERT INTO Booking VALUES(47,"2026-02-26",10,3,"birthday party","soft","CUST007");
INSERT INTO Booking VALUES(48,"2026-02-27",2,1,"45 min","toddler","CUST008");
INSERT INTO Booking VALUES(49,"2026-02-28",3,2,"90 min","adventure","CUST009");
INSERT INTO Booking VALUES(50,"2026-03-01",2,1,"45 min","adventure","CUST010");
