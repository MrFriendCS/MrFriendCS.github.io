# Title: Create Toy Table
# Author: Mr Friend
# Date: 15 Dec 2025

# Initialise variable
tableName = "Toy"

# Files
fileIn = open(f"../CSV/{tableName}.csv", "r", encoding="utf-8")
fileOut = open(f"../SQL/{tableName}.sql", "w", encoding="utf-8")


# Create Table

table = f"""CREATE TABLE {tableName} (
    toyID INT NOT NULL,
    name VARCHAR(60) NOT NULL,
    cost FLOAT NOT NULL
        CHECK (cost >= 0.0),
    PRIMARY KEY (toyID)
);"""

fileOut.write(table + "\n\n")


# Insert data

line = fileIn.readline()  # Ignore heading row
line = fileIn.readline()

toyID = 0

while line != "":
    
    data = line.split(",")
    
    fileOut.write(f"INSERT INTO {tableName} VALUES (")
    
    fileOut.write(       str(toyID)      + ",")  # toyID
    fileOut.write("\"" + data[0].strip() + "\",")  # name
    fileOut.write(       data[1].strip() + ")")  # cost
    fileOut.write(";\n")

    line = fileIn.readline()
    toyID = toyID + 1
    
fileIn.close()
fileOut.close()
