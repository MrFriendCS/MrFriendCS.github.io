# Title: Create Toy Table
# Author: Mr Friend
# Date: 17 Dec 2026

# Initialise variable
tableName = "Inspection"

# Files
fileIn = open(f"../CSV/{tableName}.csv", "r", encoding="utf-8")
fileOut = open(f"../SQL/{tableName}.sql", "w", encoding="utf-8")


# Create Table

table = f"""CREATE TABLE {tableName} (
    checkID INTEGER NOT NULL,
    giftID INTEGER NOT NULL,
    checkDate DATE NOT NULL,
    checkTime TIME NOT NULL,
    result VARCHAR(4) NOT NULL
        CHECK (result IN ("Pass", "Fail")),
    PRIMARY KEY(checkID AUTOINCREMENT),
    FOREIGN KEY (giftID)
        REFERENCES gift (giftID)
);"""

fileOut.write(table + "\n\n")


# Insert data

line = fileIn.readline()  # Ignore heading row
line = fileIn.readline()

while line != "":
    
    data = line.split(",")
    
    fileOut.write(f"INSERT INTO {tableName} "
                 + "(giftID, checkDate, checkTime, result) VALUES (")
    
    # checkID auto increments, so not included
    fileOut.write(       data[0].strip() + ",")    # giftID
    fileOut.write("\"" + data[1].strip() + "\",")  # checkDate
    fileOut.write("\"" + data[2].strip() + "\",")  # checkTime
    fileOut.write("\"" + data[3].strip() + "\")")  # result
    fileOut.write(";\n")

    # Read next record
    line = fileIn.readline()

# Close connections to files.
fileIn.close()
fileOut.close()
