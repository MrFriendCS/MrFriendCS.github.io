-- Written examples only. Do not run this file in SQLite.
-- Task 5. Separate server commands for a disposable practice database.
CREATE DATABASE SleighPractice;
-- Only when finished with the disposable database and disconnected from it:
DROP DATABASE SleighPractice;

-- Task 13. In a server database containing Toy, before changes.
SELECT toyID,
       name,
       cost
    FROM Toy
    WHERE cost > ANY
          (SELECT cost
               FROM Toy
               WHERE name LIKE 'LEGO%')
    ORDER BY toyID ASC;
