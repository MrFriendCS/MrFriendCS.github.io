CREATE TABLE Customer (
    customerID VARCHAR(10) NOT NULL,
    customerName VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    telephone VARCHAR(11) NOT NULL,
    member BOOL NOT NULL,
    expirationDate DATE,
    PRIMARY KEY (customerID)
);


INSERT INTO Customer VALUES("CUST001","Alice Smith","alicesmith@qmail.co.uk","07123456789",1,"2025-12-31");
INSERT INTO Customer VALUES("CUST002","Bob Brown","bobbyb@hmail.com","07987654321",0,"");
INSERT INTO Customer VALUES("CUST003","Charlie Price","charlieprice@org.uk","07000000001",1,"2026-06-15");
INSERT INTO Customer VALUES("CUST004","Diana Watson","watsondiana@qmail.com","07234567890",0,"");
INSERT INTO Customer VALUES("CUST005","Emma Wilson","emma.w@org.uk","07111222333",1,"2025-11-01");
INSERT INTO Customer VALUES("CUST006","Yasmin Castle","ycastle@org.uk","07888888888",1,"2025-05-10");
INSERT INTO Customer VALUES("CUST007","Grace Hopper","grace.hopper@org.uk","07077778888",0,"");
INSERT INTO Customer VALUES("CUST008","Harry Adams","ha@hmail.com","07100099999",1,"2025-08-25");
INSERT INTO Customer VALUES("CUST009","Ivy Daniels","ivy@kmail.com","07222211111",1,"2026-01-30");
INSERT INTO Customer VALUES("CUST010","Jack Potter","jackpotter@school.uk","07333344444",0,"");
INSERT INTO Customer VALUES("CUST011","Katie Gillespie","katie@scot.uk","07012345678",1,"2025-09-15");
INSERT INTO Customer VALUES("CUST012","Fred Gallagher","freddygall@hmail.com","07876543210",0,"");
INSERT INTO Customer VALUES("CUST013","Millie Wallace","mwallace@kmail.com","07054321789",1,"2025-10-05");
INSERT INTO Customer VALUES("CUST014","Noah Cole","noahcole@sq.co.uk","07198765432",1,"2025-12-20");
INSERT INTO Customer VALUES("CUST015","Olivia Parker","oliviap@coolmail.com","07234567890",0,"");
INSERT INTO Customer VALUES("CUST016","Petr Hansen","pethansen@jmail.com","07987654321",1,"2026-03-14");
INSERT INTO Customer VALUES("CUST017","Quinn Hunter","quinn.hunter@qa.com","07098765432",0,"");
INSERT INTO Customer VALUES("CUST018","Rachael Day","rachael.day@org.uk","07123409876",1,"2025-07-19");
INSERT INTO Customer VALUES("CUST019","Jack Jackson","jjjjackson@kmail.com","07999988877",0,"");
INSERT INTO Customer VALUES("CUST020","Tina Foley","tina.foley@kmail.com","07011122233",1,"2025-06-01");
