# Title: Create Child Table
# Author: Mr Friend
# Date: 11 Dec 2024

# Initialise variable
tableName = "Child"

# Files
fileIn = open(f"../CSV/{tableName}.csv", "r", encoding="utf-8")
fileOut = open(f"../SQL/{tableName}.sql", "w", encoding="utf-8")


# Create Table

table = f"""CREATE TABLE {tableName} (
    childID INT NOT NULL,
    firstName VARCHAR(20) NOT NULL,
    lastName VARCHAR(30) NOT NULL,
    nice BOOLEAN NOT NULL,
    PRIMARY KEY (childID)
);"""

fileOut.write(table + "\n\n")


# Insert data

line = fileIn.readline()  # Ignore heading row
line = fileIn.readline()

while line != "":
    
    data = line.split(",")
    
    fileOut.write(f"INSERT INTO {tableName} VALUES (")
    
    fileOut.write(       data[0].strip() + ",")    # childID
    fileOut.write("\"" + data[1].strip() + "\",")  # firstName
    fileOut.write("\"" + data[2].strip() + "\",")  # lastName
    fileOut.write(       data[3].strip() + ")")    # nice
    fileOut.write(";\n")

    line = fileIn.readline()
    
fileIn.close()
fileOut.close()
