# N5 CS 2026 Task 2 Part C


File: [AdventureWorld.db](assets/Diagrams/AdventureWorld.db "Download file")


## Introduction

Adventure World is a play centre for children under 12.
They offer soft play, adventure and toddler areas for children to explore.
Customers can book 45-minute, 90-minute or birthday party sessions.

Adventure World wants to create a database to manage their booking system more efficiently.
The database will store each customer’s ID, name, email, telephone number, annual membership status and membership expiry date.

For each booking, the database will store a booking ID, date, the number of children and adults attending, session type, and play area required.
A minimum of one child and one adult is required for each booking.

The database will be used to manage bookings, identify frequent customers and notify members about their membership expiry.
It will also allow the company to analyse area usage.


**2d**

An entity relationship diagram of the database is shown below.

![ER Diagram](assets/erd.svg)


**(i)**  Adventure World offers a discount for large birthday parties.

Implement an SQL statement that will show the name, email address and telephone number of customers who have booked a birthday party for 20 or more children.
Sort the results showing the highest number of children first.

Print evidence of your SQL statement and the output from the query after it has been implemented.

(***3 marks***)


**(ii)**  Grace Hopper (CUST007) makes a new booking for a 45-minute session in the soft play area on 15 March 2026.
Ten children will attend with four adults.
The bookingID will be 404.

Implement an SQL statement that will add this booking to the database.

Print evidence of your SQL statement and evidence clearly showing that the booking has been added.

(***1 mark***)


**(iii)**  Adventure World changed the food menu for birthday party sessions in January 2026 and wants to contact members to get their feedback.

Implement an SQL statement to produce a list showing the name and email address of all members who booked a birthday party that took place in January 2026.

Print evidence of your SQL statement and the output from the query after it has been implemented.

(***4 marks***)



**2e**  Adventure World wants to generate a list of bookings for the adventure and soft play areas.
The database should display the bookingID, sessionType, area and customerID for bookings made in these areas.

The results should be sorted by the most recent booking first.

The following incorrect SQL statement is written:

``` sql
SELECT bookingID, sessionType, area, Customer.customerID
FROM Booking, Customer
WHERE (area = 'adventure' AND area = 'soft')
ORDER BY bookingDate ASC;
```

Test this SQL statement.

State two reasons why this SQL statement does not produce the expected output.

(***2 marks***) 
