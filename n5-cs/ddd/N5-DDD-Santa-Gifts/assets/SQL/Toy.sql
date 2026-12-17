CREATE TABLE Toy (
    toyID INT NOT NULL,
    name VARCHAR(60) NOT NULL,
    cost FLOAT NOT NULL
        CHECK (cost >= 0.0),
    PRIMARY KEY (toyID)
);

INSERT INTO Toy VALUES (0,"0",Lump of Coal);
INSERT INTO Toy VALUES (1,"1",Beast Lab Core Line Shark Playset);
INSERT INTO Toy VALUES (2,"2",Furby Purple Interactive Toy Plush);
INSERT INTO Toy VALUES (3,"3",Barbie Estate Dolls House and 3 Dolls);
INSERT INTO Toy VALUES (4,"4",Bitzee Interactive Digital Pet);
INSERT INTO Toy VALUES (5,"5",DesignaFriend Connie Fashion Designer Doll);
INSERT INTO Toy VALUES (6,"6",LEGO Star Wars Ahsoka Clone Trooper);
INSERT INTO Toy VALUES (7,"7",Nerf Elite 2.0 Double Punch Blaster);
INSERT INTO Toy VALUES (8,"8",Gabby's Dollhouse Cat Friendship Cruise Ship Playset);
INSERT INTO Toy VALUES (9,"9",MGA's Miniverse - Make it Mini Food: Dine);
INSERT INTO Toy VALUES (10,"10",Teenage Mutant Ninja Turtles Pizza Delivery Van);
INSERT INTO Toy VALUES (11,"11",Chad Valley Wooden 2 in 1 Cafe);
INSERT INTO Toy VALUES (12,"12",Chad Valley Trevor Talk Back Dino);
INSERT INTO Toy VALUES (13,"13",Little Live Pets - My Puppy's Home Dalmatian Edition);
INSERT INTO Toy VALUES (14,"14",Squishmallows Drew the Mint Dragon);
INSERT INTO Toy VALUES (15,"15",LEGO Technic Lamborghini);
INSERT INTO Toy VALUES (16,"16",LEGO Harry Potter Dobby the House-Elf Figure);
INSERT INTO Toy VALUES (17,"17",Chad Valley Wooden Pizza);
INSERT INTO Toy VALUES (18,"18",Fingerlings Monkey Pink - Harmony);
INSERT INTO Toy VALUES (19,"19",Hot Wheels Monster Trucks Ultimate Crush Yard Playset);
