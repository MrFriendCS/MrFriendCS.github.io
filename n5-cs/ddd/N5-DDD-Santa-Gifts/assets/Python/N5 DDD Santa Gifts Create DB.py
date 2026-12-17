# Title: N5 DDD Santa Gifts Create DB
# Author: Mr Friend
# Date: 17 Dec 2027

# Get extra code
import sqlite3


def childTable():
    
    # Create a connection to a database
    # Creates a new database file, if it doesn’t exist
    conn = sqlite3.connect('../Santa.db')

    # Create a database cursor
    cursor = conn.cursor()


    def dropTable():
        
        # SQL query
        dropTable = '''
        DROP TABLE IF EXISTS Child;
        '''

        # Drop the table
        cursor.execute(dropTable)


    def createTable():
    
        # Create a connection to a database
        # Creates a new database file, if it doesn’t exist
        conn = sqlite3.connect('../Santa.db')

        # Create a database cursor
        cursor = conn.cursor()
        
        # SQL query
        createTable = '''CREATE TABLE Child (
        childID INTEGER NOT NULL,
        firstName VARCHAR(20) NOT NULL,
        lastName VARCHAR(30) NOT NULL,
        nice BOOLEAN NOT NULL,
        PRIMARY KEY (childID)
        );'''

        # Create the new table
        cursor.execute(createTable)


    def insertData():
    
        # Create a connection to a database
        # Creates a new database file, if it doesn’t exist
        conn = sqlite3.connect('../Santa.db')

        # Create a database cursor
        cursor = conn.cursor()
        
        line = ''
        data = []
        values = ''
        
        file = open('../CSV/Child.csv', 'r', encoding='utf-8')
        
        # Read header
        line = file.readline()
        
        # Read first line
        line = file.readline()
        
        # Loop for each record
        while line != '':
            
            # Split data
            data = line.split(',')
            
            # Extract values
            childID = data[0].strip()
            first = data[1].strip()
            last = data[2].strip()
            nice = data[3].strip()
            
            # Check for Boolean values
            nice = f'{"TRUE" if nice.lower()=="true" else "FALSE"}'
            
            # Create data
            values = f'("{childID}","{first}","{last}",{nice})'
            
            # SQL to insert data
            newData = f'INSERT INTO Child VALUES {values};'
            
            # Insert new data
            cursor.execute(newData)

            # Commit the new data
            conn.commit()
            
            # Read next line
            line = file.readline()
    
    
    dropTable()
    createTable()
    insertData()
    
    # Close the connection to the database
    conn.close()


def toyTable():
    
    # Create a connection to a database
    # Creates a new database file, if it doesn’t exist
    conn = sqlite3.connect('../Santa.db')

    # Create a database cursor
    cursor = conn.cursor()
    

    def dropTable():
        
        # SQL query
        dropTable = '''
        DROP TABLE IF EXISTS Toy;
        '''

        # Drop the table
        cursor.execute(dropTable)

    def createTable():
        
        # SQL query
        createTable = '''CREATE TABLE Toy (
        toyID INTEGER NOT NULL,
        name VARCHAR(60) NOT NULL,
        cost FLOAT NOT NULL
            CHECK (cost >= 0),
        PRIMARY KEY (toyID)
        );'''

        # Create the new table
        cursor.execute(createTable)


    def insertData():
        
        line = ''
        data = []
        values = ''
        
        file = open('../CSV/Toy.csv', 'r', encoding='utf-8')
        
        # Read header
        line = file.readline()
        
        # Read first line
        line = file.readline()
        
        # Loop for each record
        while line != '':
            
            # Split data
            data = line.split(',')
            
            # Extract values
            toyID = data[0].strip()
            name = data[1].strip()
            cost = data[2].strip()
            
            # Create data
            values = f'({toyID},"{name}",{cost})'
            
            # SQL to insert data
            newData = f'INSERT INTO Toy VALUES {values};'
            
            # Insert new data
            cursor.execute(newData)

            # Commit the new data
            conn.commit()
            
            # Read next line
            line = file.readline()
    
    
    dropTable()
    createTable()
    insertData()
    
    # Close the connection to the database
    conn.close()


def giftTable():
    
    # Create a connection to a database
    # Creates a new database file, if it doesn’t exist
    conn = sqlite3.connect('../Santa.db')

    # Create a database cursor
    cursor = conn.cursor()
    

    def dropTable():
        
        # SQL query
        dropTable = '''
        DROP TABLE IF EXISTS Gift;
        '''

        # Drop the table
        cursor.execute(dropTable)

    def createTable():
        
        # SQL query
        createTable = '''CREATE TABLE Gift (
        giftID INTEGER NOT NULL,
        childID INTEGER NOT NULL,
        toyID INTEGER NOT NULL,
        PRIMARY KEY (giftID),
        FOREIGN KEY (childID)
            REFERENCES Child(childID),
        FOREIGN KEY (toyID)
            REFERENCES Toy(toyID)
        );'''

        # Create the new table
        cursor.execute(createTable)


    def insertData():
        
        line = ''
        data = []
        values = ''
        
        file = open('../CSV/Gift.csv', 'r', encoding='utf-8')
        
        # Read header
        line = file.readline()
         
        # Read first line
        line = file.readline()
        
        # Loop for each record
        while line != '':
            
            # Split data
            data = line.split(',')
            
            # Extract values
            giftID = data[0].strip()
            childID = data[1].strip()
            toyID = data[2].strip()
            
            # Create data
            values = f'({giftID},{childID},{toyID})'
            
            # SQL to insert data
            newData = f'INSERT INTO Gift VALUES {values};'
            
            # Insert new data
            cursor.execute(newData)

            # Commit the new data
            conn.commit()
            
            # Read next line
            line = file.readline()
    
    
    dropTable()
    createTable()
    insertData()
    
    # Close the connection to the database
    conn.close()


def errorCheck():
    
    # Create a connection to a database
    # Creates a new database file, if it doesn’t exist
    conn = sqlite3.connect('../Santa.db')

    # Create a database cursor
    cursor = conn.cursor()
    
    """Check that only one of each 'naughty' pupil exists."""
           
    selectNames = '''SELECT firstName, lastName, COUNT(*) AS Pupils
    FROM Child
    WHERE nice = FALSE
    GROUP BY firstName, lastName
    HAVING Pupils > 1;'''
    
    # Run query and store result
    result = cursor.execute(selectNames)
    
    rows = 0
    
    # Dislay all rows
    for row in result:

        # Display row
        print("\t", row)
        
        # Increment number of 
        rows += 1
    
    if rows == 0:
        print("\tNo duplicate names found.")
    
    # Close the connection to the database
    conn.close()


def inspectionTable():
    
    # Create a connection to a database
    # Creates a new database file, if it doesn’t exist
    conn = sqlite3.connect('../Santa.db')

    # Create a database cursor
    cursor = conn.cursor()
    

    def dropTable():
        
        # SQL query
        dropTable = '''
        DROP TABLE IF EXISTS Inspection;
        '''

        # Drop the table
        cursor.execute(dropTable)

    def createTable():
        
        # SQL query
        createTable = """CREATE TABLE Inspection (
            checkID INTEGER NOT NULL,
            giftID INTEGER NOT NULL,
            checkDate DATE NOT NULL,
            checkTIME TIME NOT NULL,
            result VARCHAR(4) NOT NULL
                CHECK (result IN ("Pass", "Fail")),
            PRIMARY KEY(checkID AUTOINCREMENT),
            FOREIGN KEY (giftID)
                REFERENCES gift (giftID)
        );"""

        # Create the new table
        cursor.execute(createTable)


    def insertData():
        
        line = ''
        data = []
        values = ''
        
        file = open('../CSV/Inspection.csv', 'r', encoding='utf-8')
        
        # Read header
        line = file.readline()
         
        # Read first line
        line = file.readline()
        
        # Loop for each record
        while line != '':
            
            # Split data
            data = line.split(',')
            
            # Extract values
            giftID = data[0].strip()
            checkDate = data[1].strip()
            checkTime = data[2].strip()
            result = data[3].strip()
            
            # Create data
            values = f'({giftID},"{checkDate}","{checkTime}","{result}")'
            
            # SQL to insert data
            newData = 'INSERT INTO ' \
                      + 'Inspection (giftID, checkDate, checkTime, result) ' \
                      + f'VALUES {values};'
            
            # Insert new data
            cursor.execute(newData)

            # Commit the new data
            conn.commit()
            
            # Read next line
            line = file.readline()
    
    
    dropTable()
    createTable()
    insertData()
    
    # Close the connection to the database
    conn.close()


#
# Main program
#

def main() -> None:

    # Child table
    print("1. Child table")
    childTable()

    # Toy table
    print("2. Toy table")
    toyTable()

    # Gift table
    print("3. Gift table")
    giftTable()

    # Check for errors
    print("4. Check for errors")
    errorCheck()

    # Inpection table
    print("5. Inspection table")
    inspectionTable()


# Call main()
if __name__ == "__main__":
    
    main()