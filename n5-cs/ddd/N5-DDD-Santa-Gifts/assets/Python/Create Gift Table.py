# Title: Create Gift Table
# Author: Mr Friend
# Date: 15 Dec 2025

# Initialise variable
tableName = "Gift"

# Files
fileIn = open(f"../CSV/{tableName}.csv", "r", encoding="utf-8")
fileOut = open(f"../SQL/{tableName}.sql", "w", encoding="utf-8")


# Create Table

table = f"""CREATE TABLE {tableName} (
    giftID INT NOT NULL,
    childID INT NOT NULL,
    toyID INT NOT NULL,
    PRIMARY KEY (giftID),
    FOREIGN KEY (childID)
        REFERENCES Child(childID),
    FOREIGN KEY (toyID)
        REFERENCES Toy(toyID)
);"""

fileOut.write(table + "\n\n")


# Insert data

line = fileIn.readline()  # Ignore heading row
line = fileIn.readline()

while line != "":
    
    data = line.split(",")
    
    fileOut.write(f"INSERT INTO {tableName} VALUES (")
    
    fileOut.write(       data[0].strip() + ",")  # giftID
    fileOut.write(       data[1].strip() + ",")  # childID
    fileOut.write(       data[2].strip() + ")")  # toyID
    fileOut.write(";\n")

    line = fileIn.readline()
    
fileIn.close()
fileOut.close()
