# Title: N5 DDD Practise Create DB
# Author: Mr Friend
# Date: 24 Dec 2026

# Get extra code
import sqlite3


def petTable():
    
    def dropTable():
        
        # SQL query
        dropTable: str = '''
        DROP TABLE IF EXISTS Pet;
        '''

        # Drop the table
        cursor.execute(dropTable)


    def createTable():
        
        # SQL query
        createTable: str = '''CREATE TABLE Pet (
        petID INTEGER NOT NULL
            CHECK(petID >= 1),
        name VARCHAR(30) NOT NULL,
        species TEXT NOT NULL,
        dob DATE CHECK(dob LIKE "____-__-__"),
        PRIMARY KEY(petID)
        );'''

        # Create the new table
        cursor.execute(createTable)


    def insertData():
        
        line: str = ''
        data: list[str] = ['' for _ in range(4)]
        values: str = ''
        petID: str = ''
        name: str = ''
        species : str = ''
        dob: str = ''
        price: str = ''
        
        file = open('../CSV/Pet.csv', 'r', encoding='utf-8')
        
        # Read header
        line = file.readline()
        
        # Read first line
        line = file.readline()
        
        # Loop for each record
        while line != '':
            
            # Split data
            data = line.split(',')
            
            petID = data[0].strip()
            name = data[1].strip()
            species = data[2].strip()
            dob = data[3].strip()
            
            # Create data
            values = f'({petID},"{name}","{species}","{dob}")'
            
            # SQL to insert data
            newData = f'INSERT INTO Pet VALUES {values};'
            
            # Insert new data
            cursor.execute(newData)

            # Commit the new data
            conn.commit()
            
            # Read next line
            line = file.readline()
            
        # Close connection to file
        file.close()
    
    
    dropTable()
    createTable()
    insertData()


def vaccinationTable():
    
    def dropTable():
        
        # SQL query
        dropTable = '''
        DROP TABLE IF EXISTS Vaccination;
        '''

        # Drop the table
        cursor.execute(dropTable)


    def createTable():
        
        # SQL query
        createTable = '''CREATE TABLE Vaccination (
        vaxID INTEGER NOT NULL,
        petID INTEGER NOT NULL,
        vaxDate DATE NOT NULL
            CHECK (vaxDate LIKE "____-__-__"),
        name VARCHAR(30) NOT NULL,
        reaction BOOL DEFAULT FALSE
            CHECK (reaction IN (TRUE, FALSE)),
        price FLOAT NOT NULL
            CHECK (price >= 0.0),
        PRIMARY KEY(vaxID),
        FOREIGN KEY(petID) REFERENCES Pet(petID)
        );'''

        # Create the new table
        cursor.execute(createTable)


    def insertData():
        
        line: str = ''
        data: list[str] = ['' for _ in range(6)]
        values: str = ''
        vaxID: str = ''
        petID: str = ''
        vaxDate: str = ''
        vaxType: str = ''
        reaction: str = ''
        price: str = ''
        
        file = open('../CSV/Vaccination.csv', 'r', encoding='utf-8')
        
        # Read header
        line = file.readline()
        
        # Read first line
        line = file.readline()
        
        # Loop for each record
        while line != '':
            
            # Split data
            data = line.split(',')
            
            vaxID = data[0].strip()
            petID = data[1].strip()
            vaxDate = data[2].strip()
            vaxType = data[3].strip()
            reaction = data[4].strip()
            price = data[5].strip()
            
            # Create data
            values = f'({vaxID},{petID},"{vaxDate}","{vaxType}",{reaction},{price})'
                 
            # SQL to insert data
            newData = f'INSERT INTO Vaccination VALUES {values};'
            
            # Insert new data
            cursor.execute(newData)

            # Commit the new data
            conn.commit()
            
            # Read next line
            line = file.readline()
    
    
    dropTable()
    createTable()
    insertData()


#
# Main program
#

# Create a connection to a database
# Creates a new database file, if it doesn’t exist
conn = sqlite3.connect('../N5-CS-Database.db')

# Create a database cursor
cursor = conn.cursor()


# Pet table
print("1. Pet table")
petTable()

# Vaccination table
print("2. Vaccination table")
vaccinationTable()


# Close the connection to the database
conn.close()
